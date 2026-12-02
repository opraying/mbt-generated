// Generated auxiliary types and named string-union enums by scripts/gen-ui.mjs for UiOpenTui. Do not edit.

///|
/// - **Extension**: Generated opaque handle for `UiOpenTui`.
#external
pub type ClipboardService

///|
/// - **Extension**: Generated opaque handle for `UiOpenTui`.
#external
pub type CliRenderer

///|
/// - **Extension**: Generated opaque handle for `UiOpenTui`.
#external
pub type EventOptions

///|
/// Construct a `EventOptions` handle from a MoonBit `Json` object/value.
///
/// - **Extension**: Generated JSON constructor for plain-object opaque handle.
pub fn EventOptions::from_json(json : Json) -> EventOptions {
  @ffi.ffi_json_to_js(json).cast()
}

///|
/// - **Extension**: Generated opaque handle for `UiOpenTui`.
#external
pub type Found

///|
/// - **Extension**: Generated opaque handle for `UiOpenTui`.
#external
pub type Handler

///|
/// - **Extension**: Generated opaque handle for `UiOpenTui`.
#external
pub type Issued

///|
/// - **Extension**: Generated opaque handle for `UiOpenTui`.
#external
pub type LayerConfig

///|
/// Construct a `LayerConfig` handle from a MoonBit `Json` object/value.
///
/// - **Extension**: Generated JSON constructor for plain-object opaque handle.
pub fn LayerConfig::from_json(json : Json) -> LayerConfig {
  @ffi.ffi_json_to_js(json).cast()
}

///|
/// - **Extension**: Generated opaque handle for `UiOpenTui`.
#external
pub type Members

///|
/// - **Extension**: Generated opaque handle for `UiOpenTui`.
#external
pub type OpenTuiKeyboardShortcutsOut

///|
/// - **Extension**: Generated opaque handle for `UiOpenTui`.
#external
pub type OpenTuiRefOut

///|
/// - **Extension**: Generated opaque handle for `UiOpenTui`.
#external
pub type OpenTuiSubscriptionShortcutsOut

///|
/// - **Extension**: Generated opaque handle for `UiOpenTui`.
#external
pub type PropsInput

///|
/// - **Extension**: Generated opaque handle for `UiOpenTui`.
#external
pub type Rect

///|
/// Read the `x` field of `Rect`.
///
/// - **Upstream**: `@effect/ui-opentui/OpenTui.Rect.x`
/// - **TS Signature**: `x: number`
/// - **API Docs**: https://github.com/Effect-TS/ui/blob/main/packages/ui/opentui/src/OpenTui.ts#Rect
/// - **Source**: https://github.com/Effect-TS/ui/blob/main/packages/ui/opentui/src/OpenTui.ts#L27
pub fn Rect::x(self : Rect) -> Double {
  ffi_get_rect_x(self)
}

///|
/// Read the `y` field of `Rect`.
///
/// - **Upstream**: `@effect/ui-opentui/OpenTui.Rect.y`
/// - **TS Signature**: `y: number`
/// - **API Docs**: https://github.com/Effect-TS/ui/blob/main/packages/ui/opentui/src/OpenTui.ts#Rect
/// - **Source**: https://github.com/Effect-TS/ui/blob/main/packages/ui/opentui/src/OpenTui.ts#L28
pub fn Rect::y(self : Rect) -> Double {
  ffi_get_rect_y(self)
}

///|
/// Read the `width` field of `Rect`.
///
/// - **Upstream**: `@effect/ui-opentui/OpenTui.Rect.width`
/// - **TS Signature**: `width: number`
/// - **API Docs**: https://github.com/Effect-TS/ui/blob/main/packages/ui/opentui/src/OpenTui.ts#Rect
/// - **Source**: https://github.com/Effect-TS/ui/blob/main/packages/ui/opentui/src/OpenTui.ts#L29
pub fn Rect::width(self : Rect) -> Double {
  ffi_get_rect_width(self)
}

///|
/// Read the `height` field of `Rect`.
///
/// - **Upstream**: `@effect/ui-opentui/OpenTui.Rect.height`
/// - **TS Signature**: `height: number`
/// - **API Docs**: https://github.com/Effect-TS/ui/blob/main/packages/ui/opentui/src/OpenTui.ts#Rect
/// - **Source**: https://github.com/Effect-TS/ui/blob/main/packages/ui/opentui/src/OpenTui.ts#L30
pub fn Rect::height(self : Rect) -> Double {
  ffi_get_rect_height(self)
}

///|
/// - **Extension**: Generated opaque handle for `UiOpenTui`.
#external
pub type Renderable

///|
/// - **Extension**: Generated opaque handle for `UiOpenTui`.
#external
pub type Root

///|
/// - **Extension**: Generated opaque handle for `UiOpenTui`.
#external
pub type ScrollBoxRenderable

///|
/// - **Extension**: Generated opaque handle for `UiOpenTui`.
#external
pub type ScrollPosition
