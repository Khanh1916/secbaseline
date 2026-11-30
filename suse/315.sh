#!/bin/bash

# SSH host private keys must belong to root and be readable by root only (0600),
# or also by the group that sshd's key helper uses (0640 with group ssh_keys on
# the Red Hat family, _ssh on Debian and Ubuntu).
KEYS=/etc/ssh/ssh_host_*_key
KEY_GROUPS="ssh_keys _ssh"

found=0
bad=""
for key in $KEYS; do
  [ -f "$key" ] || continue
  found=1
  read -r mode owner group < <(stat -Lc '%a %U %G' "$key")
  echo "INFO: $key: mode $mode, owner $owner:$group"
  max=0600
  case " $KEY_GROUPS " in
    *" $group "*) max=0640 ;;
  esac
  if [ "$owner" != root ] || { [ "$group" != root ] && [ "$max" = 0600 ]; } ||
    [ $((8#$mode & ~8#$max & 8#7777)) -ne 0 ]; then
    bad="$bad $key"
  fi
done

if [ "$found" -eq 0 ]; then
  echo "NA: there are no SSH host private keys (/etc/ssh/ssh_host_*_key), so sshd is not set up"
  exit 0
fi

if [ -n "$bad" ]; then
  echo "FAIL: host private keys readable beyond root (or its key group), or not owned by root:$bad"
  exit 1
fi

echo "PASS: every SSH host private key is owned by root and is 0600 (0640 for a key group) or stricter"
exit 0
