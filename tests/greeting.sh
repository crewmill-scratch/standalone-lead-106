#!/bin/sh
# Checks that GREETING.md at the repository root holds exactly the greeting line (issue #1).
set -eu
root=$(cd "$(dirname "$0")/.." && pwd)
expected='Hello from a standalone builder.'
if [ ! -f "$root/GREETING.md" ]; then
  echo "GREETING.md is missing at the repository root" >&2
  exit 1
fi
if [ "$(wc -l < "$root/GREETING.md" | tr -d ' ')" != 1 ] || [ "$(cat "$root/GREETING.md")" != "$expected" ]; then
  echo "GREETING.md must hold exactly one line: $expected" >&2
  exit 1
fi
echo "GREETING.md ok"
