#!/bin/bash

# MaxStartups (10:30:100 when it is not set) must be 10:30:60 or more
# restrictive: start at most 10, drop rate at least 30%, full at most 60. A
# single number N means N:100:N.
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

value=$(sshd_option MaxStartups)
value=${value:-10:30:100}
echo "INFO: MaxStartups $value"

if [[ "$value" =~ ^([0-9]+):([0-9]+):([0-9]+)$ ]]; then
  start=${BASH_REMATCH[1]} rate=${BASH_REMATCH[2]} full=${BASH_REMATCH[3]}
elif [[ "$value" =~ ^[0-9]+$ ]]; then
  start=$value rate=100 full=$value
else
  echo "FAIL: MaxStartups $value is not start:rate:full or a number"
  exit 1
fi

if [ "$start" -le 10 ] && [ "$rate" -ge 30 ] && [ "$full" -le 60 ]; then
  echo "PASS: MaxStartups is $value (10:30:60 or more restrictive)"
  exit 0
fi

echo "FAIL: MaxStartups is $value; it must be 10:30:60 or more restrictive"
exit 1
