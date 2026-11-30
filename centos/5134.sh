#!/bin/bash

# sudo must be installed, so that administrators escalate with their own
# credentials and every command is logged.
sudo=$(command -v sudo || true)
for p in /usr/bin/sudo /bin/sudo; do
  [ -z "$sudo" ] && [ -x "$p" ] && sudo=$p
done

if [ -n "$sudo" ]; then
  echo "PASS: sudo is installed ($sudo)"
  exit 0
fi

echo "FAIL: sudo is not installed"
exit 1
