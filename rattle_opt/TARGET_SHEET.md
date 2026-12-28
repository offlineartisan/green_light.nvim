# Target Sheet: `tjdevries/green_light.nvim`

## 1. Repository & Upstream Policy

- **Upstream:** `https://github.com/tjdevries/green_light.nvim`
- **Fork:** `https://github.com/offlineartisan/green_light.nvim`
- **Base branch:** `master` (`add1529`)
- **License:** MIT (`LICENSE` at repo root, Copyright (c) 2021 TJ DeVries). All Lua files are MIT with no copyleft headers.
- **Open PRs:** None.
- **AI policy / CONTRIBUTING:** None in repository.

## 2. Execution Environments & Build Matrix

| Target | Hot-Path Backend | Runtime / Arch | Verification Method |
|---|---|---|---|
| Neovim (Linux x86-64) | LuaJIT 2.1 (`nvim v0.12.6`) | x86-64 Linux (AMD Ryzen 9 7900X3D) | Native run (`nvim --headless`) |
| Standalone LuaJIT | LuaJIT 2.1.1795877850 | x86-64 Linux | Native FFI parity |
| Neovim (macOS / ARM64 / Windows) | LuaJIT / Lua 5.1 | Not tested on this host | Not tested |

## 3. Configuration Options

`gl.codelens.display` checks `vim.bo[bufnr].filetype ~= "go"` and falls back to `GREENLIGHT_OLD_DISPLAY`. For Go buffers, it groups lenses by `lens.range.start.line` and sets virtual-line extmarks.

## 4. Shipped-Build Impact Truth Table

| File / Function | Callers | Reached in shipped builds? |
|---|---|---|
| `lua/gl/test.lua`: `TestRun:find_test_case`, `TestRun.toggle_display` | `<CR>` (`toggle_display`) and `gf` (`goto_file`) keymaps | Yes |
| `lua/gl/codelens.lua`: `M.display` | `vim.lsp.codelens.display` handler on Go buffers | Yes (every LSP codelens refresh) |

## 5. Exactness Contract

- **Regime A (Exact discrete equivalence):**
  - Bug fix (`fix/find-test-case-bufnr-and-row0`): fixes crash from omitted `bufnr` argument to `test_case:get_start_row()` and fixes skipped row 0 (`while row > 0` -> `while row >= 0`).
  - Optimization (`perf/codelens-sparse-display`): for every Go buffer and `lenses` list, `M.display` must place the exact same extmarks (`virt_lines`, `virt_lines_above`, `hl_mode`, row/col) as unmodified `master` (`add1529`).

## 6. Role of Rattle

- x86-64 Linux (`rattle-opt` branch): proves (`#![total]`, `0` axioms) `has_row_base`, `count_in_range_base`, and `find_best_row_opt` against their exact specifications.
- Upstream PR branches: clean pure-Lua patches with zero Rattle artifacts, kept strictly separate (bug fix PR on `lua/gl/test.lua`, optimization PR on `lua/gl/codelens.lua`).
