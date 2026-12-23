#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
make cpu
mkdir -p results/cpu
out=$(mktemp -d results/cpu/triad-XXXXXXXX)
echo "Saving to $out"
export OMP_PLACES=cores OMP_PROC_BIND=spread OMP_DYNAMIC=false
{
  date -Is
  uname -a
  lscpu || head -30 /proc/cpuinfo || echo "CPU details unavailable"
  "${CXX:-g++}" --version
  env | grep '^OMP_'
  make -Bn cpu
} > "$out/system.txt"
for t in 1 2 4 8; do
  OMP_NUM_THREADS=$t ./build/triad_cpu 16777216 11 > "$out/cpu-$t.csv"
done
