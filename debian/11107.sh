#!/bin/bash

# The LoginGraceTime that sshd uses (120 seconds when it is not set) must be
# between 1 and 60 seconds; 0 means no limit.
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

# seconds VALUE prints an sshd time value (60, 1m, 1m30s, 2h) in seconds, or
# nothing when it is not one.
seconds() {
  echo "$1" | awk '{
    v = tolower($0); total = 0
    if (v == "") exit
    while (v != "") {
      if (match(v, /^[0-9]+/) == 0) exit
      n = substr(v, 1, RLENGTH) + 0; v = substr(v, RLENGTH + 1)
      m = 1; u = substr(v, 1, 1)
      if (u == "s") m = 1; else if (u == "m") m = 60; else if (u == "h") m = 3600
      else if (u == "d") m = 86400; else if (u == "w") m = 604800; else u = ""
      if (u != "") v = substr(v, 2)
      total += n * m
    }
    print total
  }'
}
value=$(sshd_option LoginGraceTime)
value=${value:-120}
secs=$(seconds "$value")
echo "INFO: LoginGraceTime $value (${secs:-unreadable} seconds)"

if [ -n "$secs" ] && [ "$secs" -ge 1 ] && [ "$secs" -le 60 ]; then
  echo "PASS: LoginGraceTime is $secs seconds"
  exit 0
fi

echo "FAIL: LoginGraceTime is $value; it must be between 1 and 60 seconds"
exit 1
