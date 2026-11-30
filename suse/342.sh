#!/bin/bash

# /etc/cron.monthly must belong to root (group: root) with mode 0700 or
# stricter, so that only root can read, add or change the jobs in it. Without a
# cron daemon, or without the directory, there is nothing to protect: the
# control does not apply.
FILE=/etc/cron.monthly
MAX_MODE=0700
OWNER_GROUPS="root"

daemon=""
for f in /usr/sbin/crond /usr/sbin/cron /sbin/crond /sbin/cron; do
  [ -x "$f" ] && daemon=$f
done
if [ -z "$daemon" ]; then
  echo "NA: no cron daemon is installed"
  exit 0
fi

if [ ! -e "$FILE" ]; then
  echo "NA: $FILE does not exist"
  exit 0
fi

read -r mode owner group < <(stat -Lc '%a %U %G' "$FILE")
echo "INFO: $FILE: mode $mode, owner $owner:$group"

if [ "$owner" != root ]; then
  echo "FAIL: $FILE must belong to root, not $owner"
  exit 1
fi

case " $OWNER_GROUPS " in
  *" $group "*) ;;
  *)
    echo "FAIL: $FILE has group $group; it must be one of: $OWNER_GROUPS"
    exit 1
    ;;
esac

if [ $((8#$mode & ~8#$MAX_MODE & 8#7777)) -ne 0 ]; then
  echo "FAIL: $FILE has mode $mode; it must be $MAX_MODE or stricter"
  exit 1
fi

echo "PASS: $FILE is $mode $owner:$group ($MAX_MODE or stricter)"
exit 0
