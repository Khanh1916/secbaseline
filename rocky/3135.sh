#!/bin/bash

# sudo must run commands in a pseudo-terminal, so that a command cannot keep
# running in the background after sudo ends: an active "Defaults use_pty" and
# no "Defaults !use_pty".
# sudoers_lines prints the active lines of /etc/sudoers and of the files in
# /etc/sudoers.d that sudo reads (no dot, no trailing ~), without comments.
sudoers_lines() {
  local f
  for f in /etc/sudoers /etc/sudoers.d/*; do
    [ -f "$f" ] || continue
    case "${f##*/}" in
      *.* | *~) [ "$f" = /etc/sudoers ] || continue ;;
    esac
    sed -e 's/#.*//' "$f"
  done
}
if ! command -v sudo >/dev/null 2>&1 && [ ! -f /etc/sudoers ]; then
  echo "FAIL: sudo is not installed"
  exit 1
fi

defaults=$(sudoers_lines | grep -E '^[[:space:]]*Defaults([[:space:]]|$)' || true)
echo "$defaults" | grep -E 'use_pty' | sed 's/^[[:space:]]*/INFO: /'

if echo "$defaults" | grep -Eq '(^|[[:space:],])!use_pty([[:space:],]|$)'; then
  echo "FAIL: sudoers disables use_pty (Defaults !use_pty)"
  exit 1
fi

if echo "$defaults" | grep -Eq '(^|[[:space:],])use_pty([[:space:],]|$)'; then
  echo "PASS: sudo runs commands in a pseudo-terminal (Defaults use_pty)"
  exit 0
fi

echo "FAIL: sudoers has no Defaults use_pty"
exit 1
