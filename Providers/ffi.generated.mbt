// Generated FFI declarations by scripts/gen-effect.mjs for Providers. Do not edit.

///|
#module("effect/Redacted")
extern "js" fn ffi_redacted_is_redacted(u : @ffi.Js) -> Bool = "isRedacted"

///|
#module("effect/Redacted")
extern "js" fn ffi_redacted_wipe_unsafe(self_ : @ffi.Js) -> Bool = "wipeUnsafe"

///|
#module("effect/Redacted")
extern "js" fn ffi_redacted_make_equivalence(
  is_equivalent : Equivalence,
) -> Equivalence = "makeEquivalence"

///|
#module("effect/Stdio")
extern "js" fn ffi_stdio_make(options : StdioOptionsHandle) -> Stdio = "make"

///|
#module("effect/Terminal")
extern "js" fn ffi_terminal_is_quit_error(u : @ffi.Js) -> Bool = "isQuitError"

///|
extern "js" fn ffi_opts_terminal_impl_(
  columns : @ffi.Js,
  rows : @ffi.Js,
  size : @ffi.Js,
  read_input : @ffi.Js,
  read_line : @ffi.Js,
  display : (@ffi.Js) -> @ffi.Js,
) -> @ffi.Js =
  #| (columns, rows, size, readInput, readLine, display) => {
  #|   const _o = {};
  #|   if (columns !== undefined) _o["columns"] = columns;
  #|   if (rows !== undefined) _o["rows"] = rows;
  #|   if (size !== undefined) _o["size"] = size;
  #|   if (readInput !== undefined) _o["readInput"] = readInput;
  #|   if (readLine !== undefined) _o["readLine"] = readLine;
  #|   if (display !== undefined) _o["display"] = display;
  #|   return _o;
  #| }

///|
#module("effect/Terminal")
extern "js" fn ffi_terminal_make(impl_ : @ffi.Js) -> Terminal = "make"
