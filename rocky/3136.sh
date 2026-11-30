#!/bin/bash

# sudo must keep its own log file: an active Defaults logfile=<path>.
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

line=$(sudoers_lines | grep -E '^[[:space:]]*Defaults([[:space:]].*)?[[:space:],]logfile[[:space:]]*=' | tail -n 1)

if [ -n "$line" ]; then
  echo "INFO: $(echo "$line" | sed 's/^[[:space:]]*//')"
  echo "PASS: sudo writes a log file"
  exit 0
fi

echo "FAIL: sudoers sets no Defaults logfile"
exit 1
