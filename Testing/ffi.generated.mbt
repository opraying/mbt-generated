// Generated FFI declarations by scripts/gen-effect.mjs for Testing. Do not edit.

///|
#module("effect/Arbitrary")
extern "js" fn ffi_arbitrary_is_arbitrary(u : @ffi.Js) -> Bool = "isArbitrary"

///|
extern "js" fn ffi_opts_arbitrary_options(
  check : @ffi.Js,
  sample : @ffi.Js,
) -> @ffi.Js =
  #| (check, sample) => {
  #|   const _o = {};
  #|   if (check !== undefined) _o["check"] = check;
  #|   if (sample !== undefined) _o["sample"] = sample;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/Arbitrary")
extern "js" fn ffi_arbitrary_configure_global(options : @ffi.Js) -> Unit = "configureGlobal"

///|
#module("effect/Arbitrary")
extern "js" fn ffi_arbitrary_all(input : @ffi.Js) -> TestingArbitrary = "all"

///|
#module("effect/Console")
extern "js" fn ffi_console_with(f : (@ffi.Js) -> @ffi.Js) -> @ffi.Js = "consoleWith"

///|
#module("effect/Console")
extern "js" fn ffi_console_count(label : @ffi.Js) -> @ffi.Js = "count"

///|
#module("effect/Console")
extern "js" fn ffi_console_count_reset(label : @ffi.Js) -> @ffi.Js = "countReset"

///|
#module("effect/Console")
extern "js" fn ffi_console_dir(item : @ffi.Js, options : @ffi.Js) -> @ffi.Js = "dir"

///|
extern "js" fn ffi_opts_console_options(
  label : @ffi.Js,
  collapsed : @ffi.Js,
) -> @ffi.Js =
  #| (label, collapsed) => {
  #|   const _o = {};
  #|   if (label !== undefined) _o["label"] = label;
  #|   if (collapsed !== undefined) _o["collapsed"] = collapsed;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/Console")
extern "js" fn ffi_console_group(options : @ffi.Js) -> @ffi.Js = "group"

///|
#module("effect/Console")
extern "js" fn ffi_console_table(
  tabular_data : @ffi.Js,
  properties : @ffi.Js,
) -> @ffi.Js = "table"

///|
#module("effect/Console")
extern "js" fn ffi_console_time(label : @ffi.Js) -> @ffi.Js = "time"

///|
#module("effect/Console")
extern "js" fn ffi_console_with_group(
  self_ : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "withGroup"

///|
#module("effect/Console")
extern "js" fn ffi_console_with_time(
  self_ : @ffi.Js,
  label : @ffi.Js,
) -> @ffi.Js = "withTime"

///|
extern "js" fn ffi_opts_test_clock_options(warning_delay : @ffi.Js) -> @ffi.Js =
  #| (warningDelay) => {
  #|   const _o = {};
  #|   if (warningDelay !== undefined) _o["warningDelay"] = warningDelay;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/testing/TestClock")
extern "js" fn ffi_test_clock_make(options : @ffi.Js) -> @ffi.Js = "make"

///|
#module("effect/testing/TestClock")
extern "js" fn ffi_test_clock_with(f : (@ffi.Js) -> @ffi.Js) -> @ffi.Js = "testClockWith"

///|
extern "js" fn ffi_opts_test_terminal_options(
  columns : @ffi.Js,
  rows : @ffi.Js,
  open_ : @ffi.Js,
) -> @ffi.Js =
  #| (columns, rows, opt_open) => {
  #|   const _o = {};
  #|   if (columns !== undefined) _o["columns"] = columns;
  #|   if (rows !== undefined) _o["rows"] = rows;
  #|   if (opt_open !== undefined) _o["open"] = opt_open;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/testing/TestTerminal")
extern "js" fn ffi_test_terminal_make(options : @ffi.Js) -> @ffi.Js = "make"

///|
#module("effect/testing/TestTerminal")
extern "js" fn ffi_test_terminal_layer(options : @ffi.Js) -> @ffi.Js = "layer"

///|
#module("effect/testing/TestTerminal")
extern "js" fn ffi_test_terminal_input_text(text : String) -> @ffi.Js = "inputText"

///|
extern "js" fn ffi_opts_test_terminal_modifiers(
  ctrl : @ffi.Js,
  meta : @ffi.Js,
  shift : @ffi.Js,
) -> @ffi.Js =
  #| (ctrl, meta, shift) => {
  #|   const _o = {};
  #|   if (ctrl !== undefined) _o["ctrl"] = ctrl;
  #|   if (meta !== undefined) _o["meta"] = meta;
  #|   if (shift !== undefined) _o["shift"] = shift;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/testing/TestTerminal")
extern "js" fn ffi_test_terminal_input_key(
  name : String,
  modifiers : @ffi.Js,
) -> @ffi.Js = "inputKey"
