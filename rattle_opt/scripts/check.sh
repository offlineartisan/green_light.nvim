#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/../.." && pwd)"
cd "$ROOT/rattle_opt"

bazel test \
  --disk_cache="${RATTLE_BAZEL_DISK_CACHE:-$HOME/.cache/rattle-bazel-disk-cache}" \
  --local_resources=cpu=4 \
  --nocache_test_results \
  //base:green_light_base_test //opt:green_light_opt_test

bazel build \
  --disk_cache="${RATTLE_BAZEL_DISK_CACHE:-$HOME/.cache/rattle-bazel-disk-cache}" \
  --local_resources=cpu=4 \
  //:green_light_bridge //:libgreen_light_rattle.so

mkdir -p build
cp -f bazel-bin/libgreen_light_rattle.so build/

cd "$ROOT"
luajit rattle_opt/harness/verify_and_bench.lua rattle_opt/build/libgreen_light_rattle.so
echo "CHECK PASS: green_light.nvim"
