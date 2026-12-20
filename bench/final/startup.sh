#!/bin/bash
# Google Cloud startup script: build the finalists, run the benchmark 9 times, print it all to the console.
set -x
apt-get -qq update && apt-get -qq install -y gcc > /dev/null
M=http://metadata.google.internal/computeMetadata/v1/instance/attributes
mkdir -p /root/b && cd /root/b
for f in bench-c:bench.c sorts-s:sorts.s sorts-h:sorts.h lcc-s:libcxx_clang.s lcx-c:libcxx_sorts.c; do
  curl -sf -H "Metadata-Flavor: Google" "$M/${f%%:*}" -o "${f#*:}"
done
gcc -O2 -I. -o bench bench.c sorts.s libcxx_clang.s libcxx_sorts.c '-DLC(x)=lcg_##x'
set +x
grep -m1 "model name" /proc/cpuinfo
for i in 1 2 3 4 5 6 7 8 9; do echo "RUN $i"; taskset -c 1 ./bench; done
echo BENCH_DONE
