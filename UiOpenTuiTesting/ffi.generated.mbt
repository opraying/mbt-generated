// Generated FFI declarations by scripts/gen-ui.mjs for UiOpenTuiTesting. Do not edit.

///|
extern "js" fn ffi_open_tui_test_layer_load(options : @ffi.Js) -> @ffi.Js =
  #| (options) => import("@effect/ui-opentui/testing/OpenTuiTest").then((m) => m.layer(options))

///|
extern "js" fn ffi_open_tui_test_mount_run(
  component : @ffi.Js,
  props : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (component, props, options) => import("@effect/ui-opentui/testing/OpenTuiTest").then((m) => m.mount(component, props, options))

///|
extern "js" fn ffi_opts_test_open_tui_events_details(
  sequence : @ffi.Js,
  ctrl : @ffi.Js,
  shift : @ffi.Js,
  meta : @ffi.Js,
  option : @ffi.Js,
  repeat : @ffi.Js,
  event_type : @ffi.Js,
  editable : @ffi.Js,
) -> @ffi.Js =
  #| (sequence, ctrl, shift, meta, option, repeat, eventType, editable) => {
  #|   const _o = {};
  #|   if (sequence !== undefined) _o["sequence"] = sequence;
  #|   if (ctrl !== undefined) _o["ctrl"] = ctrl;
  #|   if (shift !== undefined) _o["shift"] = shift;
  #|   if (meta !== undefined) _o["meta"] = meta;
  #|   if (option !== undefined) _o["option"] = option;
  #|   if (repeat !== undefined) _o["repeat"] = repeat;
  #|   if (eventType !== undefined) _o["eventType"] = eventType;
  #|   if (editable !== undefined) _o["editable"] = editable;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
extern "js" fn ffi_svc_test_open_tui_events_press_key(
  self_ : TestOpenTuiEvents,
  key : String,
  details : @ffi.Js,
) -> @ffi.Js =
  #| (self_, key, details) => self_.pressKey(key, details)

///|
extern "js" fn ffi_svc_test_open_tui_events_release_key(
  self_ : TestOpenTuiEvents,
  key : String,
  details : @ffi.Js,
) -> @ffi.Js =
  #| (self_, key, details) => self_.releaseKey(key, details)

///|
extern "js" fn ffi_svc_test_open_tui_events_paste(
  self_ : TestOpenTuiEvents,
  text : String,
) -> @ffi.Js =
  #| (self_, text) => self_.paste(text)

///|
extern "js" fn ffi_svc_test_open_tui_events_resize(
  self_ : TestOpenTuiEvents,
  width : Double,
  height : Double,
) -> @ffi.Js =
  #| (self_, width, height) => self_.resize(width, height)

///|
extern "js" fn ffi_svc_test_open_tui_events_fire(
  self_ : TestOpenTuiEvents,
  event : @ffi.Js,
  payload : TestOpenTuiEventsPayload,
) -> @ffi.Js =
  #| (self_, event, payload) => self_.fire(event, payload)

///|
#module("@effect/ui-opentui/testing/TestOpenTuiEvents")
extern "js" fn ffi_test_open_tui_events_make() -> TestOpenTuiEventsMakeOut = "make"

///|
#module("@effect/ui-opentui/testing/TestOpenTuiEvents")
extern "js" fn ffi_test_open_tui_events_make_clipboard(
  contents : @ffi.Js,
) -> ClipboardService = "makeClipboard"

///|
extern "js" fn ffi_opts_test_open_tui_host_rect(
  x : @ffi.Js,
  y : @ffi.Js,
  width : @ffi.Js,
  height : @ffi.Js,
) -> @ffi.Js =
  #| (x, y, width, height) => {
  #|   const _o = {};
  #|   if (x !== undefined) _o["x"] = x;
  #|   if (y !== undefined) _o["y"] = y;
  #|   if (width !== undefined) _o["width"] = width;
  #|   if (height !== undefined) _o["height"] = height;
  #|   return _o;
  #| }

///|
extern "js" fn ffi_svc_test_open_tui_host_rect(
  self_ : TestOpenTuiHost,
  rect : @ffi.Js,
) -> @ffi.Js =
  #| (self_, rect) => self_.rect(rect)

///|
extern "js" fn ffi_svc_test_open_tui_host_clear(
  self_ : TestOpenTuiHost,
) -> @ffi.Js =
  #| (self_) => self_.clear()

///|
#module("@effect/ui-opentui/testing/TestOpenTuiEvents")
extern "js" fn ffi_test_open_tui_events_make_host_recorder(
  initial_rect : @ffi.Js,
) -> TestOpenTuiEventsMakeHostRecorderOut = "makeHostRecorder"

///|
extern "js" fn ffi_test_open_tui_events_layer() -> @ffi.Js =
  #| () => import("@effect/ui-opentui/testing/TestOpenTuiEvents").then((m) => m.layer)

///|
#module("@effect/ui-opentui/testing/TestOpenTuiEvents")
extern "js" fn ffi_test_open_tui_events_press_key(
  key : String,
  details : @ffi.Js,
) -> @ffi.Js = "pressKey"

///|
#module("@effect/ui-opentui/testing/TestOpenTuiEvents")
extern "js" fn ffi_test_open_tui_events_paste(text : String) -> @ffi.Js = "paste"

///|
#module("@effect/ui-opentui/testing/TestOpenTuiEvents")
extern "js" fn ffi_test_open_tui_events_resize(
  width : Double,
  height : Double,
) -> @ffi.Js = "resize"
