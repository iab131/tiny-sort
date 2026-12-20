#!/bin/bash
# Google Cloud startup script: build and run the benchmark, print everything to the serial console.
set -x
echo BENCH_START
apt-get -qq update && apt-get -qq install -y gcc > /dev/null
M=http://metadata.google.internal/computeMetadata/v1/instance/attributes
mkdir -p /root/b && cd /root/b
for f in bench-c:bench.c sorts-s:sorts.s sorts-h:sorts.h; do
  curl -sf -H "Metadata-Flavor: Google" "$M/${f%%:*}" -o "${f#*:}"
done
grep -m1 "model name" /proc/cpuinfo
gcc --version | head -1
gcc -O2 -o bench bench.c sorts.s && ./bench
echo BENCH_DONE
