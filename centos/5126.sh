#!/bin/bash

# /etc/passwd- must belong to root (group: root) with mode 0644 or stricter.
# A missing backup file has nothing to protect: the control does not apply.
FILE=/etc/passwd-
MAX_MODE=0644
OWNER_GROUPS="root"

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
