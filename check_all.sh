#!/bin/sh
# Re-check every saved program on emulated x86 and write its .s file next to it.
cd "$(dirname "$0")"
for f in best/*.txt; do
  n=$(basename "$f" | sed -E 's/^(mem_)?sort([0-9]).*/\2/')
  echo "$f: $(.venv/bin/python verify.py "$n" "$f" | tail -2 | tr '\n' ' ')"
done
