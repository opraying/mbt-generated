// Generated auxiliary types and named string-union enums by scripts/gen-ui.mjs for UiNativeKit. Do not edit.

///|
/// - **Extension**: Generated opaque handle for `UiNativeKit`.
#external
pub type AppStateMessage

///|
/// - **Extension**: Generated opaque handle for `UiNativeKit`.
#external
pub type BoxShadow

///|
/// Read the `offsetX` field of `BoxShadow`.
///
/// - **Upstream**: `@effect/ui-native/Native.BoxShadow.offsetX`
/// - **TS Signature**: `offsetX: number`
/// - **API Docs**: https://github.com/Effect-TS/ui/blob/main/packages/ui/native/src/Native.ts#BoxShadow
/// - **Source**: https://github.com/Effect-TS/ui/blob/main/packages/ui/native/src/Native.ts#L123
pub fn BoxShadow::offset_x(self : BoxShadow) -> Double {
  ffi_get_box_shadow_offset_x(self)
}

///|
/// Read the `offsetY` field of `BoxShadow`.
///
/// - **Upstream**: `@effect/ui-native/Native.BoxShadow.offsetY`
/// - **TS Signature**: `offsetY: number`
/// - **API Docs**: https://github.com/Effect-TS/ui/blob/main/packages/ui/native/src/Native.ts#BoxShadow
/// - **Source**: https://github.com/Effect-TS/ui/blob/main/packages/ui/native/src/Native.ts#L124
pub fn BoxShadow::offset_y(self : BoxShadow) -> Double {
  ffi_get_box_shadow_offset_y(self)
}

///|
/// Read the `blurRadius` field of `BoxShadow`.
///
/// - **Upstream**: `@effect/ui-native/Native.BoxShadow.blurRadius`
/// - **TS Signature**: `blurRadius?: number | undefined`
/// - **API Docs**: https://github.com/Effect-TS/ui/blob/main/packages/ui/native/src/Native.ts#BoxShadow
/// - **Source**: https://github.com/Effect-TS/ui/blob/main/packages/ui/native/src/Native.ts#L125
pub fn BoxShadow::blur_radius(self : BoxShadow) -> Double? {
  let _jo0 = ffi_get_box_shadow_blur_radius(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `spreadDistance` field of `BoxShadow`.
///
/// - **Upstream**: `@effect/ui-native/Native.BoxShadow.spreadDistance`
/// - **TS Signature**: `spreadDistance?: number | undefined`
/// - **API Docs**: https://github.com/Effect-TS/ui/blob/main/packages/ui/native/src/Native.ts#BoxShadow
/// - **Source**: https://github.com/Effect-TS/ui/blob/main/packages/ui/native/src/Native.ts#L126
pub fn BoxShadow::spread_distance(self : BoxShadow) -> Double? {
  let _jo0 = ffi_get_box_shadow_spread_distance(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `inset` field of `BoxShadow`.
///
/// - **Upstream**: `@effect/ui-native/Native.BoxShadow.inset`
/// - **TS Signature**: `inset?: boolean | undefined`
/// - **API Docs**: https://github.com/Effect-TS/ui/blob/main/packages/ui/native/src/Native.ts#BoxShadow
/// - **Source**: https://github.com/Effect-TS/ui/blob/main/packages/ui/native/src/Native.ts#L127
pub fn BoxShadow::inset(self : BoxShadow) -> Bool? {
  let _jb0 = ffi_get_box_shadow_inset(self)
  if @ffi.ffi_is_nullish(_jb0) {
    None
  } else {
    Some(@ffi.ffi_to_bool(_jb0))
  }
}

///|
/// Read the `color` field of `BoxShadow`.
///
/// - **Upstream**: `@effect/ui-native/Native.BoxShadow.color`
/// - **TS Signature**: `color?: ProcessedColor | undefined`
/// - **API Docs**: https://github.com/Effect-TS/ui/blob/main/packages/ui/native/src/Native.ts#BoxShadow
/// - **Source**: https://github.com/Effect-TS/ui/blob/main/packages/ui/native/src/Native.ts#L128
pub fn BoxShadow::color(self : BoxShadow) -> ProcessedColor? {
  let _jo0 = ffi_get_box_shadow_color(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// - **Extension**: Generated opaque handle for `UiNativeKit`.
#external
pub type Child

///|
/// - **Extension**: Generated opaque handle for `UiNativeKit`.
#external
pub type Color

///|
/// - **Extension**: Generated opaque handle for `UiNativeKit`.
#external
pub type CssBackgroundRepeatOutItem

///|
/// Read the `x` field of `CssBackgroundRepeatOutItem`.
///
/// - **Extension**: Generated data-record field getter for `@effect/ui-native/kit/Css.backgroundRepeat` (`x: BackgroundRepeat`).
pub fn CssBackgroundRepeatOutItem::x(
  self : CssBackgroundRepeatOutItem,
) -> String {
  ffi_get_css_background_repeat_out_item_x(self)
}

///|
/// Read the `y` field of `CssBackgroundRepeatOutItem`.
///
/// - **Extension**: Generated data-record field getter for `@effect/ui-native/kit/Css.backgroundRepeat` (`y: BackgroundRepeat`).
pub fn CssBackgroundRepeatOutItem::y(
  self : CssBackgroundRepeatOutItem,
) -> String {
  ffi_get_css_background_repeat_out_item_y(self)
}

///|
/// - **Extension**: Generated opaque handle for `UiNativeKit`.
#external
pub type CssBackgroundSizeOutItem

///|
/// - **Extension**: Generated opaque handle for `UiNativeKit`.
#external
pub type CssFilter

///|
/// - **Extension**: Generated opaque handle for `UiNativeKit`.
#external
pub type CssImage

///|
/// - **Extension**: Generated opaque handle for `UiNativeKit`.
#external
pub type CssShadow

///|
/// - **Extension**: Generated opaque handle for `UiNativeKit`.
#external
pub type CssTransformOriginOut

///|
/// - **Extension**: Generated opaque handle for `UiNativeKit`.
#external
pub type Dynamic

///|
/// - **Extension**: Generated opaque handle for `UiNativeKit`.
#external
pub type Element

///|
/// - **Extension**: Generated opaque handle for `UiNativeKit`.
#external
pub type Extra

///|
/// - **Extension**: Generated opaque handle for `UiNativeKit`.
#external
pub type Filter

///|
/// - **Extension**: Generated opaque handle for `UiNativeKit`.
#external
pub type Gradient

///|
/// - **Extension**: Generated opaque handle for `UiNativeKit`.
#external
pub type Handler

///|
/// - **Extension**: Generated opaque handle for `UiNativeKit`.
#external
pub type HelperBase

///|
/// - **Extension**: Generated opaque handle for `UiNativeKit`.
#external
pub type ImageBackgroundH

///|
/// - **Extension**: Generated opaque handle for `UiNativeKit`.
#external
pub type ImageBackgroundOptions

///|
/// Construct a `ImageBackgroundOptions` handle from a MoonBit `Json` object/value.
///
/// - **Extension**: Generated JSON constructor for plain-object opaque handle.
pub fn ImageBackgroundOptions::from_json(json : Json) -> ImageBackgroundOptions {
  @ffi.ffi_json_to_js(json).cast()
}

///|
/// - **Extension**: Generated opaque handle for `UiNativeKit`.
#external
pub type InputAccessoryElement

///|
/// - **Extension**: Generated opaque handle for `UiNativeKit`.
#external
pub type InputAccessoryH

///|
/// - **Extension**: Generated opaque handle for `UiNativeKit`.
#external
pub type KeyboardAvoidingViewOptionsHandle

///|
/// - **Extension**: Generated opaque handle for `UiNativeKit`.
#external
pub type LinkH

///|
/// Construct a `LinkH` option/configuration handle.
///
/// - **Extension**: Generated typed constructor for opaque handle `LinkH`.
pub fn LinkH::make(view_~ : ViewElement) -> LinkH {
  ffi_make_link_h(@ffi.js(view_)).cast()
}

///|
/// - **Extension**: Generated opaque handle for `UiNativeKit`.
#external
pub type NativeColor

///|
/// - **Extension**: Generated opaque handle for `UiNativeKit`.
#external
pub type NativeNode

///|
/// - **Extension**: Generated opaque handle for `UiNativeKit`.
#external
pub type PermissionsAndroidRequestMultipleResult

///|
/// - **Extension**: Generated opaque handle for `UiNativeKit`.
#external
pub type Position

///|
/// - **Extension**: Generated opaque handle for `UiNativeKit`.
#external
pub type Pressed

///|
/// - **Extension**: Generated opaque handle for `UiNativeKit`.
#external
pub type ProcessedColor

///|
/// - **Extension**: Generated opaque handle for `UiNativeKit`.
#external
pub type Prompted

///|
/// Read the `id` field of `Prompted`.
///
/// - **Upstream**: `@effect/ui-native/kit/Alert.Prompted.id`
/// - **TS Signature**: `id: Pressed<O>`
/// - **API Docs**: https://github.com/Effect-TS/ui/blob/main/packages/ui/native/src/kit/Alert.ts#Prompted
/// - **Source**: https://github.com/Effect-TS/ui/blob/main/packages/ui/native/src/kit/Alert.ts#L87
pub fn Prompted::id(self : Prompted) -> Pressed {
  ffi_get_prompted_id(self)
}

///|
/// Read the `text` field of `Prompted`.
///
/// - **Upstream**: `@effect/ui-native/kit/Alert.Prompted.text`
/// - **TS Signature**: `text: string`
/// - **API Docs**: https://github.com/Effect-TS/ui/blob/main/packages/ui/native/src/kit/Alert.ts#Prompted
/// - **Source**: https://github.com/Effect-TS/ui/blob/main/packages/ui/native/src/kit/Alert.ts#L88
pub fn Prompted::text(self : Prompted) -> String {
  ffi_get_prompted_text(self)
}

///|
/// Read the `login` field of `Prompted`.
///
/// - **Upstream**: `@effect/ui-native/kit/Alert.Prompted.login`
/// - **TS Signature**: `login?: string | undefined`
/// - **API Docs**: https://github.com/Effect-TS/ui/blob/main/packages/ui/native/src/kit/Alert.ts#Prompted
/// - **Source**: https://github.com/Effect-TS/ui/blob/main/packages/ui/native/src/kit/Alert.ts#L251
pub fn Prompted::login(self : Prompted) -> String? {
  let _jo0 = ffi_get_prompted_login(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// - **Extension**: Generated opaque handle for `UiNativeKit`.
#external
pub type Rationale

///|
/// Construct a `Rationale` option/configuration handle.
///
/// - **Extension**: Generated typed constructor for opaque handle `Rationale`.
pub fn Rationale::make(
  title~ : String,
  message~ : String,
  button_positive? : String,
  button_negative? : String,
  button_neutral? : String,
) -> Rationale {
  ffi_make_rationale(
    @ffi.js(title),
    @ffi.js(message),
    match button_positive {
      Some(_ov) => @ffi.js(_ov)
      None => @ffi.ffi_undefined()
    },
    match button_negative {
      Some(_ov) => @ffi.js(_ov)
      None => @ffi.ffi_undefined()
    },
    match button_neutral {
      Some(_ov) => @ffi.js(_ov)
      None => @ffi.ffi_undefined()
    },
  ).cast()
}

///|
/// Construct a `Rationale` handle from a MoonBit `Json` object/value.
///
/// - **Extension**: Generated JSON constructor for plain-object opaque handle.
pub fn Rationale::from_json(json : Json) -> Rationale {
  @ffi.ffi_json_to_js(json).cast()
}

///|
/// - **Extension**: Generated opaque handle for `UiNativeKit`.
#external
pub type Shared

///|
/// - **Extension**: Generated opaque handle for `UiNativeKit`.
#external
pub type ShareOptions

///|
/// Construct a `ShareOptions` handle from a MoonBit `Json` object/value.
///
/// - **Extension**: Generated JSON constructor for plain-object opaque handle.
pub fn ShareOptions::from_json(json : Json) -> ShareOptions {
  @ffi.ffi_json_to_js(json).cast()
}

///|
/// - **Extension**: Generated opaque handle for `UiNativeKit`.
#external
pub type StackTransition

///|
/// - **Extension**: Generated opaque handle for `UiNativeKit`.
#external
pub type StackTransitionOptionsHandle

///|
/// Construct a `StackTransitionOptionsHandle` option/configuration handle.
///
/// - **Extension**: Generated typed constructor for opaque handle `StackTransitionOptionsHandle`.
pub fn StackTransitionOptionsHandle::make(
  transition? : Transition,
  swipe_back? : SwipeBack,
) -> StackTransitionOptionsHandle {
  ffi_make_stack_transition_options_handle(
    match transition {
      Some(_ov) => @ffi.js(_ov)
      None => @ffi.ffi_undefined()
    },
    match swipe_back {
      Some(_ov) => @ffi.js(_ov)
      None => @ffi.ffi_undefined()
    },
  ).cast()
}

///|
/// - **Extension**: Generated opaque handle for `UiNativeKit`.
#external
pub type Style

///|
/// Construct a `Style` handle from a MoonBit `Json` object/value.
///
/// - **Extension**: Generated JSON constructor for plain-object opaque handle.
pub fn Style::from_json(json : Json) -> Style {
  @ffi.ffi_json_to_js(json).cast()
}

///|
/// - **Extension**: Generated opaque handle for `UiNativeKit`.
#external
pub type SwipeBack

///|
/// - **Extension**: Generated opaque handle for `UiNativeKit`.
#external
pub type TransformOperation

///|
/// - **Extension**: Generated opaque handle for `UiNativeKit`.
#external
pub type Transition

///|
/// - **Extension**: Generated opaque handle for `UiNativeKit`.
#external
pub type ViewElement

///|
/// - **Extension**: Generated opaque handle for `UiNativeKit`.
#external
pub type WithRequirements
