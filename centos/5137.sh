#!/bin/bash

# Only members of one group may use su, and that group must be empty, so that
# nobody can switch users with su: /etc/pam.d/su has an active
# "auth required pam_wheel.so use_uid group=<group>" line, and <group> exists
# with no members.
PAM=/etc/pam.d/su

line=$(grep -E '^[[:space:]]*auth[[:space:]]+(required|requisite)[[:space:]]+pam_wheel\.so([[:space:]]|$)' "$PAM" 2>/dev/null | grep -E '[[:space:]]use_uid([[:space:]]|$)' | head -n 1)

if [ -z "$line" ]; then
  echo "FAIL: $PAM has no active auth required pam_wheel.so use_uid line"
  exit 1
fi
echo "INFO: $PAM: $(echo "$line" | sed 's/^[[:space:]]*//')"

group=$(echo "$line" | tr ' \t' '\n\n' | sed -n 's/^group=//p' | head -n 1)
if [ -z "$group" ]; then
  echo "FAIL: pam_wheel.so names no group=; it then allows the members of wheel (or GID 0)"
  exit 1
fi

entry=$(awk -F: -v g="$group" '$1 == g' /etc/group)
if [ -z "$entry" ]; then
  echo "FAIL: group $group does not exist"
  exit 1
fi

gid=$(echo "$entry" | cut -d: -f3)
members=$(echo "$entry" | cut -d: -f4)
primary=$(awk -F: -v gid="$gid" '$4 == gid {print $1}' /etc/passwd | tr '\n' ' ')
echo "INFO: group $group (GID $gid): members ${members:-none}; primary group of ${primary:-nobody}"

if [ -n "$members" ] || [ -n "$primary" ]; then
  echo "FAIL: group $group must be empty, so that nobody can use su"
  exit 1
fi

echo "PASS: su is restricted to the empty group $group"
exit 0
