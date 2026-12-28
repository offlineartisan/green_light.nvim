# Flow Ledger: `tjdevries/green_light.nvim`

## Upstream Audit (Step 1)
- Base commit: `upstream/master` (`add1529`)
- License: MIT (root `LICENSE`, all source files MIT; permissive only, `rattle-opt` publishable)
- AI policy: none declared
- Open PRs: none

## Proved Rattle Kernels (Steps 2-3)
- `//base:green_light_base` (`#![total]`, `proved = True`, 0 axioms): `has_row_base`, `count_in_range_base`.
- `//opt:green_light_opt` (`#![total]`, `proved = True`, 0 axioms): `find_best_row_opt`.
- Bridge: `//:green_light_bridge` -> `//:libgreen_light_rattle.so`.
- Planted-bug check (Rattle): changed `r <= target` to `r < target` in `opt/src/lib.rt` -> rejected by `bazel test //opt:green_light_opt_test`; restored and re-passed.

## Correctness Fix PR (`fix/find-test-case-bufnr-and-row0`)
- Unmodified upstream RED failures recorded:
  - `find_test_case` crashed at `lua/gl/test.lua:66: Invalid 'buf': Expected Lua number` (omitted `bufnr` argument to `test_case:get_start_row()`).
  - `find_test_case(1)` returned `nil` when header was on row 0 (`while row > 0 do`).
- Fix verified GREEN (`tests/test_run_spec.lua`, 2/2 pass) and 3/3 planted bugs caught.

## Optimization PR (`perf/codelens-sparse-display`)
- Pinned CPU-0 Neovim v0.12.6 (LuaJIT 2.1.1795877850) benchmarks (`taskset -c 0`, AMD Ryzen 9 7900X3D, Linux x86-64, 25-30 interleaved rounds after 5 warm-up rounds):
  - `1k_lines_10_tests`: `0.055 ms` -> `0.022 ms` (**2.43x**)
  - `10k_lines_20_tests`: `0.718 ms` -> `0.042 ms` (**16.99x**)
  - `50k_lines_20_tests`: `3.543 ms` -> `0.044 ms` (**79.99x**)
- Parity: 0 extmark differences across all workloads; 3/3 planted bugs caught.
- Series check: `fix/find-test-case-bufnr-and-row0` + `perf/codelens-sparse-display` merged cleanly onto `upstream/master` (`add1529`) with all specs passing.
