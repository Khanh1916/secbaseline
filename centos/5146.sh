#!/bin/bash

# Only the users listed in /etc/at.allow may schedule jobs with at: the file
# must exist and belong to root (group: root or daemon) with mode 0640 or
# stricter. at ignores /etc/at.deny once at.allow exists; if it is there, it
# must be protected the same way. Without at the control does not apply.
ALLOW=/etc/at.allow
DENY=/etc/at.deny
MAX_MODE=0640
OWNER_GROUPS="root daemon"

installed=""
for f in /usr/bin/at /usr/sbin/atd /bin/at /sbin/atd; do
  [ -x "$f" ] && installed=$f
done
if [ -z "$installed" ]; then
  echo "NA: at is not installed"
  exit 0
fi

# check_file prints the mode and owner of a file and sets reason when they
# let others than root change it or anyone but root and its group read it.
check_file() {
  local file=$1 mode owner group
  read -r mode owner group < <(stat -Lc '%a %U %G' "$file")
  echo "INFO: $file: mode $mode, owner $owner:$group"
  reason=""
  if [ "$owner" != root ]; then
    reason="$file must belong to root, not $owner"
  elif [[ " $OWNER_GROUPS " != *" $group "* ]]; then
    reason="$file has group $group; it must be one of: $OWNER_GROUPS"
  elif [ $((8#$mode & ~8#$MAX_MODE & 8#7777)) -ne 0 ]; then
    reason="$file has mode $mode; it must be $MAX_MODE or stricter"
  fi
}

if [ ! -f "$ALLOW" ]; then
  echo "FAIL: $ALLOW does not exist, so every user not listed in $DENY may use at"
  exit 1
fi

for file in "$ALLOW" "$DENY"; do
  [ -e "$file" ] || continue
  check_file "$file"
  if [ -n "$reason" ]; then
    echo "FAIL: $reason"
    exit 1
  fi
done

echo "PASS: at is restricted to the users in $ALLOW"
exit 0
