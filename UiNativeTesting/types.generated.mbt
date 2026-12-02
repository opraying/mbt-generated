// Generated auxiliary types and named string-union enums by scripts/gen-ui.mjs for UiNativeTesting. Do not edit.

///|
/// - **Extension**: Generated opaque handle for `UiNativeTesting`.
#external
pub type Entry

///|
/// - **Extension**: Generated opaque handle for `UiNativeTesting`.
#external
pub type Rect

///|
/// - **Extension**: Generated opaque handle for `UiNativeTesting`.
#external
pub type Size

///|
/// Construct a `Size` handle from a MoonBit `Json` object/value.
///
/// - **Extension**: Generated JSON constructor for plain-object opaque handle.
pub fn Size::from_json(json : Json) -> Size {
  @ffi.ffi_json_to_js(json).cast()
}

///|
/// - **Extension**: Generated opaque handle for `UiNativeTesting`.
#external
pub type TestDeviceButton

///|
/// - **Extension**: Generated opaque handle for `UiNativeTesting`.
#external
pub type TestDeviceFetch

///|
/// - **Extension**: Generated opaque handle for `UiNativeTesting`.
#external
pub type TestDeviceMakeOut

///|
/// - **Extension**: Generated opaque handle for `UiNativeTesting`.
#external
pub type TestNode
