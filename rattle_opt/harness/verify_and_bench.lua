local ffi = require "ffi"

ffi.cdef [[
  uint32_t green_light_rattle_has_row_base(const uint32_t *rows_ptr, size_t rows_len, uint32_t row);
  uint32_t green_light_rattle_find_best_opt(
      const uint32_t *rows_ptr, size_t rows_len, uint32_t target, uint32_t *out_row_ptr, size_t out_row_len);
]]

local so_path = arg[1] or "rattle_opt/build/libgreen_light_rattle.so"
local lib = ffi.load(so_path)

local rows_lua = { 0, 14, 5, 22, 100 }
local rows = ffi.new("uint32_t[?]", #rows_lua, rows_lua)
local out = ffi.new("uint32_t[1]")

local function ref_backward_scan(target)
  for r = target, 0, -1 do
    if lib.green_light_rattle_has_row_base(rows, #rows_lua, r) == 1 then
      return true, r
    end
  end
  return false, 0
end

for target = 0, 120 do
  local ok_ref, r_ref = ref_backward_scan(target)
  local ok_opt = lib.green_light_rattle_find_best_opt(rows, #rows_lua, target, out, 1) == 1
  assert(ok_ref == ok_opt, "found mismatch at target=" .. target)
  if ok_ref then
    assert(r_ref == tonumber(out[0]), "row mismatch at target=" .. target)
  end
end

-- Test no-match case (no row at 0)
local rows2 = ffi.new("uint32_t[2]", { 10, 20 })
assert(lib.green_light_rattle_find_best_opt(rows2, 2, 5, out, 1) == 0)
print("FFI PARITY PASS: green_light backward scan == single-pass O(C) find_best_opt for targets 0..120")
