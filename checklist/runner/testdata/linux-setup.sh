#!/bin/bash
# Helpers for the setup scripts of the Linux cases (<platform>/testdata/<id>/),
# sourced before each one; see linux_cases_test.go. Setups run as root with
# set -e in a new container. PLATFORM is the platform being tested.

# skip ends the case without a verdict, for a state the image cannot provide.
skip() {
  echo "SKIP: $*" >&2
  exit 77
}

pkg_available() {
  if command -v apt-get >/dev/null; then
    apt-cache policy "$1" 2>/dev/null | grep -q 'Candidate: [^(]'
  elif command -v dnf >/dev/null; then
    dnf -q info "$1" >/dev/null 2>&1
  else
    zypper -n -q search -x -t package "$1" >/dev/null 2>&1
  fi
}

# pkg_install installs packages from the image's repositories, or skips the
# case when one of them is not available there.
pkg_install() {
  local p
  for p in "$@"; do
    pkg_available "$p" || skip "package $p is not available"
  done
  if command -v apt-get >/dev/null; then
    DEBIAN_FRONTEND=noninteractive apt-get install -y -qq --no-install-recommends "$@" >/dev/null
  elif command -v dnf >/dev/null; then
    dnf -y -q install "$@" >/dev/null
  else
    zypper -n -q install --no-recommends "$@" >/dev/null
  fi
}

# pkg_remove removes those of the packages that are installed (some images
# ship rsyslog, for example); on Debian and Ubuntu their configuration files
# stay behind (dpkg state config-files), as with apt-get remove on a host.
pkg_remove() {
  local p found=()
  for p in "$@"; do
    if command -v dpkg-query >/dev/null; then
      [ "$(dpkg-query -W -f='${db:Status-Status}' "$p" 2>/dev/null)" = installed ] && found+=("$p")
    else
      rpm -q "$p" >/dev/null 2>&1 && found+=("$p")
    fi
  done
  [ ${#found[@]} -gt 0 ] || return 0
  if command -v apt-get >/dev/null; then
    DEBIAN_FRONTEND=noninteractive apt-get remove -y -qq "${found[@]}" >/dev/null
  elif command -v dnf >/dev/null; then
    dnf -y -q remove "${found[@]}" >/dev/null
  else
    zypper -n -q remove "${found[@]}" >/dev/null
  fi
}

# LIBWRAP lists where the TCP Wrappers checks look for libwrap.
LIBWRAP="/lib/libwrap.so.0 /lib64/libwrap.so.0 /usr/lib/libwrap.so.0 /usr/lib64/libwrap.so.0 /lib/*-linux-gnu/libwrap.so.0 /usr/lib/*-linux-gnu/libwrap.so.0"

libwrap_present() {
  local f
  for f in $LIBWRAP; do
    [ -e "$f" ] && return 0
  done
  return 1
}

# libwrap_ensure makes the TCP Wrappers checks apply: it installs libwrap from
# the image's repositories where the release still ships it, and otherwise
# (RHEL 8 and later) leaves a placeholder where the checks look for it, so that
# their rules about /etc/hosts.allow and /etc/hosts.deny are still exercised.
libwrap_ensure() {
  local p
  libwrap_present && return 0
  for p in libwrap0 libwrap0t64 tcp_wrappers-libs; do
    if pkg_available "$p"; then
      pkg_install "$p"
      libwrap_present && return 0
    fi
  done
  if [ -d /usr/lib64 ]; then
    : >/usr/lib64/libwrap.so.0
  else
    : >/usr/lib/libwrap.so.0
  fi
}

# libwrap_remove removes libwrap, and with it every service linked against it.
libwrap_remove() {
  local f
  pkg_remove tcpd tcp_wrappers libwrap0 libwrap0t64 tcp_wrappers-libs
  for f in $LIBWRAP; do
    rm -f "$f"
  done
}

# timesync_none disables every time synchronization daemon the time checks
# know, so that only the daemon a case enables afterwards is in use.
timesync_none() {
  local u
  for u in chrony.service chronyd.service ntpsec.service ntpd.service ntp.service systemd-timesyncd.service; do
    systemctl disable "$u" >/dev/null 2>&1 || true
  done
}

# cron_install installs the distribution's cron daemon (cron on Debian and
# Ubuntu, cronie elsewhere) and makes sure the system crontab and the cron
# directories exist, whichever package of the distribution ships them.
cron_install() {
  if command -v apt-get >/dev/null; then
    pkg_install cron
  else
    pkg_install cronie
  fi
  mkdir -p /etc/cron.hourly /etc/cron.daily /etc/cron.weekly /etc/cron.monthly /etc/cron.d
  [ -e /etc/crontab ] || : >/etc/crontab
}

# cron_unit prints the unit of the installed cron daemon: crond.service on
# Red Hat, cron.service on Debian, Ubuntu and SUSE.
cron_unit() {
  local u
  for u in crond.service cron.service; do
    if [ -e "/usr/lib/systemd/system/$u" ] || [ -e "/lib/systemd/system/$u" ]; then
      echo "$u"
      return 0
    fi
  done
  echo "no cron unit found" >&2
  return 1
}

# cron_remove removes every cron daemon the cron checks look for.
cron_remove() {
  pkg_remove cron cronie cronie-anacron
  rm -f /usr/sbin/crond /usr/sbin/cron /sbin/crond /sbin/cron
}

# at_remove removes at and its daemon.
at_remove() {
  pkg_remove at
  rm -f /usr/bin/at /usr/sbin/atd /bin/at /sbin/atd
}

# sshd_config_set replaces /etc/ssh/sshd_config with the given lines, keeping
# the distribution's Include of sshd_config.d where it has one.
sshd_config_set() {
  {
    grep -i '^Include' /etc/ssh/sshd_config 2>/dev/null || true
    printf '%s\n' "$@"
  } >/etc/ssh/sshd_config.new
  mv /etc/ssh/sshd_config.new /etc/ssh/sshd_config
  chmod 600 /etc/ssh/sshd_config
}

# sshd_first puts the given lines at the top of /etc/ssh/sshd_config, before
# its Include of sshd_config.d: sshd uses the first value of a keyword, so
# these win over the distribution's defaults and drop-ins.
sshd_first() {
  {
    printf '%s\n' "$@"
    cat /etc/ssh/sshd_config 2>/dev/null || true
  } >/etc/ssh/sshd_config.new
  mv /etc/ssh/sshd_config.new /etc/ssh/sshd_config
  chmod 600 /etc/ssh/sshd_config
}
