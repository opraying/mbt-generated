// Generated auxiliary types and named string-union enums by scripts/gen-ui.mjs for UiOpenTuiTesting. Do not edit.

///|
/// - **Extension**: Generated opaque handle for `UiOpenTuiTesting`.
#external
pub type ClipboardService

///|
/// - **Extension**: Generated opaque handle for `UiOpenTuiTesting`.
#external
pub type Members

///|
/// - **Extension**: Generated opaque handle for `UiOpenTuiTesting`.
#external
pub type MountedApp

///|
/// - **Extension**: Generated opaque handle for `UiOpenTuiTesting`.
#external
pub type PropsInput

///|
/// - **Extension**: Generated opaque handle for `UiOpenTuiTesting`.
#external
pub type Rect

///|
/// Construct a `Rect` option/configuration handle.
///
/// - **Extension**: Generated typed constructor for opaque handle `Rect`.
pub fn Rect::make(
  x~ : Double,
  y~ : Double,
  width~ : Double,
  height~ : Double,
) -> Rect {
  ffi_opts_test_open_tui_host_rect(
    @ffi.js(x),
    @ffi.js(y),
    @ffi.js(width),
    @ffi.js(height),
  ).cast()
}

///|
/// Construct a `Rect` handle from a MoonBit `Json` object/value.
///
/// - **Extension**: Generated JSON constructor for plain-object opaque handle.
pub fn Rect::from_json(json : Json) -> Rect {
  @ffi.ffi_json_to_js(json).cast()
}

///|
/// - **Extension**: Generated opaque handle for `UiOpenTuiTesting`.
#external
pub type TestOpenTuiEventsMakeHostRecorderOut

///|
/// - **Extension**: Generated opaque handle for `UiOpenTuiTesting`.
#external
pub type TestOpenTuiEventsMakeOut

///|
/// - **Extension**: Generated opaque handle for `UiOpenTuiTesting`.
#external
pub type TestOpenTuiEventsPayload

///|
/// - **Extension**: Generated opaque handle for `UiOpenTuiTesting`.
#external
pub type TestOptions

///|
/// Construct a `TestOptions` handle from a MoonBit `Json` object/value.
///
/// - **Extension**: Generated JSON constructor for plain-object opaque handle.
pub fn TestOptions::from_json(json : Json) -> TestOptions {
  @ffi.ffi_json_to_js(json).cast()
}

///|
/// - **Extension**: Generated opaque handle for `UiOpenTuiTesting`.
#external
pub type UiOpenTuiTestingMap
