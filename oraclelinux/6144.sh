#!/bin/bash

# Only the users listed in /etc/cron.allow may use crontab: the file must
# exist and belong to root (group: root, or crontab on Debian and Ubuntu) with
# mode 0640 or stricter. cron ignores /etc/cron.deny once cron.allow exists; if
# it is there, it must be protected the same way. Without a cron daemon the
# control does not apply.
ALLOW=/etc/cron.allow
DENY=/etc/cron.deny
MAX_MODE=0640
OWNER_GROUPS="root crontab"

daemon=""
for f in /usr/sbin/crond /usr/sbin/cron /sbin/crond /sbin/cron; do
  [ -x "$f" ] && daemon=$f
done
if [ -z "$daemon" ]; then
  echo "NA: no cron daemon is installed"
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
  echo "FAIL: $ALLOW does not exist, so every user not listed in $DENY may use crontab"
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

echo "PASS: crontab is restricted to the users in $ALLOW"
exit 0
