#!/bin/bash

# sshd must not offer weak MACs: MD5, truncated 96-bit SHA-1 and 64-bit UMAC (the
# list of the CIS RHEL 9 benchmark). The upstream OpenSSH default includes umac-64.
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

WEAK="hmac-md5 hmac-md5-96 hmac-sha1-96 umac-64@openssh.com hmac-md5-etm@openssh.com hmac-md5-96-etm@openssh.com hmac-sha1-96-etm@openssh.com umac-64-etm@openssh.com"

# The effective list comes from sshd -T, which resolves the defaults of this
# OpenSSH version, +/-/^ changes to them and the system crypto policy. Without
# it (sshd not installed, or not runnable here), only an explicit list in the
# configuration can be judged.
SSHD=$(command -v sshd || echo /usr/sbin/sshd)
list=$("$SSHD" -T 2>/dev/null | awk '$1 == "macs" {print $2; exit}')
source="sshd -T"
if [ -z "$list" ]; then
  list=$(sshd_option MACs)
  source=$SSHD_CONFIG
  case "$list" in
    "" | [-+^]*)
      echo "INFO: sshd -T gave no MACs line; MACs in $SSHD_CONFIG: ${list:-not set}"
      echo "FAIL: the MACs sshd offers are unknown: sshd -T failed and the configuration has no explicit MACs list"
      exit 1
      ;;
  esac
fi
echo "INFO: MACs ($source): $list"

bad=""
for alg in $(echo "$list" | tr ',' ' '); do
  case " $WEAK " in
    *" $alg "*) bad="$bad $alg" ;;
  esac
done

if [ -n "$bad" ]; then
  echo "FAIL: sshd offers weak MACs:$bad"
  exit 1
fi

echo "PASS: sshd offers no weak MACs"
exit 0
