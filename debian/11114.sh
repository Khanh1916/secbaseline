#!/bin/bash

# sshd must not offer key exchange methods that use SHA-1 (the list of the CIS
# RHEL 9 benchmark).
SSHD_CONFIG=/etc/ssh/sshd_config

# sshd_option KEYWORD prints the value sshd uses for KEYWORD outside Match
# blocks, as sshd reads it: the first value wins, Include files are read in
# place (in sorted order), keywords are case-insensitive, and everything after
# the first Match line applies only to some connections.
sshd_option() {
  sshd_option_in "$SSHD_CONFIG" "$(echo "$1" | tr 'A-Z' 'a-z')"
  [ $? -eq 0 ]
}

# sshd_option_in FILE KEYWORD returns 0 when found, 1 when not, 2 at a Match line.
sshd_option_in() {
  local file=$1 key=$2 kw val pattern inc rc
  [ -r "$file" ] || return 1
  while read -r kw val; do
    case "$kw" in
      match) return 2 ;;
      include)
        for pattern in $val; do
          case "$pattern" in
            /*) ;;
            *) pattern=/etc/ssh/$pattern ;;
          esac
          for inc in $pattern; do
            [ -f "$inc" ] || continue
            sshd_option_in "$inc" "$key"
            rc=$?
            [ $rc -ne 1 ] && return $rc
          done
        done
        ;;
      "$key")
        printf '%s\n' "$val"
        return 0
        ;;
    esac
  done < <(awk '{
      sub(/#.*/, ""); sub(/^[ \t]+/, ""); sub(/[ \t]+$/, "")
      if ($0 == "") next
      kw = $0; sub(/[ \t=].*/, "", kw)
      val = substr($0, length(kw) + 1); sub(/^[ \t]*=?[ \t]*/, "", val)
      print tolower(kw), val
    }' "$file")
  return 1
}
if [ ! -f "$SSHD_CONFIG" ]; then
  echo "FAIL: $SSHD_CONFIG does not exist"
  exit 1
fi

WEAK="diffie-hellman-group1-sha1 diffie-hellman-group14-sha1 diffie-hellman-group-exchange-sha1"

# The effective list comes from sshd -T, which resolves the defaults of this
# OpenSSH version, +/-/^ changes to them and the system crypto policy. Without
# it (sshd not installed, or not runnable here), only an explicit list in the
# configuration can be judged.
SSHD=$(command -v sshd || echo /usr/sbin/sshd)
list=$("$SSHD" -T 2>/dev/null | awk '$1 == "kexalgorithms" {print $2; exit}')
source="sshd -T"
if [ -z "$list" ]; then
  list=$(sshd_option KexAlgorithms)
  source=$SSHD_CONFIG
  case "$list" in
    "" | [-+^]*)
      echo "INFO: sshd -T gave no KexAlgorithms line; KexAlgorithms in $SSHD_CONFIG: ${list:-not set}"
      echo "FAIL: the key exchange algorithms sshd offers are unknown: sshd -T failed and the configuration has no explicit KexAlgorithms list"
      exit 1
      ;;
  esac
fi
echo "INFO: KexAlgorithms ($source): $list"

bad=""
for alg in $(echo "$list" | tr ',' ' '); do
  case " $WEAK " in
    *" $alg "*) bad="$bad $alg" ;;
  esac
done

if [ -n "$bad" ]; then
  echo "FAIL: sshd offers weak key exchange algorithms:$bad"
  exit 1
fi

echo "PASS: sshd offers no weak key exchange algorithms"
exit 0
