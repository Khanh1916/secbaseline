#!/bin/bash

# sshd must not offer weak ciphers: CBC modes, RC4 (arcfour), Blowfish and CAST.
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

WEAK="3des-cbc aes128-cbc aes192-cbc aes256-cbc blowfish-cbc cast128-cbc rijndael-cbc@lysator.liu.se arcfour arcfour128 arcfour256"

# The effective list comes from sshd -T, which resolves the defaults of this
# OpenSSH version, +/-/^ changes to them and the system crypto policy. Without
# it (sshd not installed, or not runnable here), only an explicit list in the
# configuration can be judged.
SSHD=$(command -v sshd || echo /usr/sbin/sshd)
list=$("$SSHD" -T 2>/dev/null | awk '$1 == "ciphers" {print $2; exit}')
source="sshd -T"
if [ -z "$list" ]; then
  list=$(sshd_option Ciphers)
  source=$SSHD_CONFIG
  case "$list" in
    "" | [-+^]*)
      echo "INFO: sshd -T gave no Ciphers line; Ciphers in $SSHD_CONFIG: ${list:-not set}"
      echo "FAIL: the ciphers sshd offers are unknown: sshd -T failed and the configuration has no explicit Ciphers list"
      exit 1
      ;;
  esac
fi
echo "INFO: Ciphers ($source): $list"

bad=""
for alg in $(echo "$list" | tr ',' ' '); do
  case " $WEAK " in
    *" $alg "*) bad="$bad $alg" ;;
  esac
done

if [ -n "$bad" ]; then
  echo "FAIL: sshd offers weak ciphers:$bad"
  exit 1
fi

echo "PASS: sshd offers no weak ciphers"
exit 0
