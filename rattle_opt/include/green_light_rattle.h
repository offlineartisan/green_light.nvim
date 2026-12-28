#ifndef GREEN_LIGHT_RATTLE_H
#define GREEN_LIGHT_RATTLE_H

#include <stddef.h>
#include <stdint.h>

#ifdef __cplusplus
extern "C" {
#endif

/* Check whether any test case starts at `row`. Returns 1 if found, 0 otherwise. */
uint32_t green_light_rattle_has_row_base(const uint32_t *rows_ptr, size_t rows_len, uint32_t row);

/*
 * Single-pass O(C) lookup for the largest start row <= target.
 * Writes best row to out_row_ptr[0] (requires out_row_len >= 1) and returns 1 if found, 0 otherwise.
 */
uint32_t green_light_rattle_find_best_opt(
    const uint32_t *rows_ptr, size_t rows_len, uint32_t target, uint32_t *out_row_ptr, size_t out_row_len);

#ifdef __cplusplus
}
#endif

#endif /* GREEN_LIGHT_RATTLE_H */
