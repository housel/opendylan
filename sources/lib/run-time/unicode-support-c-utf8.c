#include "utf8_dfa64.h"	// 64-bit DFA needed for decode masks
#include "utf8_advance_forward.h"
#include "utf8_advance_forward_unsafe.h"
#include "utf8_decode_next.h"
#include "utf8_decode_next_unsafe.h"

#if defined OPEN_DYLAN_BACKEND_LLVM
  #include "llvm-runtime.h"
#elif defined OPEN_DYLAN_BACKEND_C
  #include "run-time.h"
#endif

struct primitive_skip_utf_8_return primitive_skip_utf_8(dylan_value x, DSINT offset, DSINT byte_offset, DSINT size, DSINT skip)
{
  const char *src = (const char *)((dylan_value *) x + offset) + byte_offset;
  struct primitive_skip_utf_8_return result;
  size_t advanced;
  result.v0 = utf8_advance_forward_ascii(src, size, skip, &advanced);
  result.v1 = advanced;
  return result;
}

struct primitive_skip_valid_utf_8_return primitive_skip_valid_utf_8(dylan_value x, DSINT offset, DSINT byte_offset, DSINT size, DSINT skip)
{
  const char *src = (const char *)((dylan_value *) x + offset) + byte_offset;
  struct primitive_skip_valid_utf_8_return result;
  size_t advanced;
  result.v0 = utf8_advance_forward_unsafe(src, size, skip, &advanced);
  result.v1 = advanced;
  return result;
}

struct primitive_decode_utf_8_return primitive_decode_utf_8(dylan_value x, DSINT offset, DSINT byte_offset, DSINT size)
{
  const char *src = (const char *)((dylan_value *) x + offset) + byte_offset;
  struct primitive_decode_utf_8_return result;
  result.v0 = utf8_decode_next_replace(src, size, &result.v1);
  return result;
}

struct primitive_decode_valid_utf_8_return primitive_decode_valid_utf_8(dylan_value x, DSINT offset, DSINT byte_offset, DSINT size)
{
  const char *src = (const char *)((dylan_value *) x + offset) + byte_offset;
  struct primitive_decode_valid_utf_8_return result;
  result.v0 = utf8_decode_next_unsafe(src, size, &result.v1);
  return result;
}
