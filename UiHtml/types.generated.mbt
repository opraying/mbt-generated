// Generated auxiliary types and named string-union enums by scripts/gen-ui.mjs for UiHtml. Do not edit.

///|
/// - **Extension**: Generated opaque handle for `UiHtml`.
#external
pub type BodyClass

///|
/// Read the `_tag` field of `BodyClass`.
///
/// - **Upstream**: `effect/ui/html/HtmlHead.BodyClass._tag`
/// - **TS Signature**: `_tag: "BodyClass"`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ui/html/HtmlHead#BodyClass
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ui/html/HtmlHead.ts#L89
pub fn BodyClass::tag(self : BodyClass) -> String {
  ffi_get_body_class_tag(self)
}

///|
/// Read the `tokens` field of `BodyClass`.
///
/// - **Upstream**: `effect/ui/html/HtmlHead.BodyClass.tokens`
/// - **TS Signature**: `tokens: readonly string[]`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ui/html/HtmlHead#BodyClass
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ui/html/HtmlHead.ts#L186
pub fn BodyClass::tokens(self : BodyClass) -> Array[String] {
  let _ja0 : FixedArray[String] = ffi_get_body_class_tokens(self).cast()
  Array::from_fixed_array(_ja0)
}

///|
/// - **Extension**: Generated opaque handle for `UiHtml`.
#external
pub type BodyData

///|
/// Read the `_tag` field of `BodyData`.
///
/// - **Upstream**: `effect/ui/html/HtmlHead.BodyData._tag`
/// - **TS Signature**: `_tag: "BodyData"`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ui/html/HtmlHead#BodyData
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ui/html/HtmlHead.ts#L89
pub fn BodyData::tag(self : BodyData) -> String {
  ffi_get_body_data_tag(self)
}

///|
/// Read the `value` field of `BodyData`.
///
/// - **Upstream**: `effect/ui/html/HtmlHead.BodyData.value`
/// - **TS Signature**: `value: string`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ui/html/HtmlHead#BodyData
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ui/html/HtmlHead.ts#L172
pub fn BodyData::value(self : BodyData) -> String {
  ffi_get_body_data_value(self)
}

///|
/// - **Extension**: Generated opaque handle for `UiHtml`.
#external
pub type BrowserHostInstancesAtOutItem

///|
/// - **Extension**: Generated opaque handle for `UiHtml`.
#external
pub type BrowserHostMakeHostOut

///|
/// - **Extension**: Generated opaque handle for `UiHtml`.
#external
pub type BrowserRouterOptionsHandle

///|
/// - **Extension**: Generated opaque handle for `UiHtml`.
#external
pub type CanvasElement

///|
/// - **Extension**: Generated opaque handle for `UiHtml`.
#external
pub type CanvasFields

///|
/// Construct a `CanvasFields` handle from a MoonBit `Json` object/value.
///
/// - **Extension**: Generated JSON constructor for plain-object opaque handle.
pub fn CanvasFields::from_json(json : Json) -> CanvasFields {
  @ffi.ffi_json_to_js(json).cast()
}

///|
/// - **Extension**: Generated opaque handle for `UiHtml`.
#external
pub type CanvasH

///|
/// Construct a `CanvasH` option/configuration handle.
///
/// - **Extension**: Generated typed constructor for opaque handle `CanvasH`.
pub fn CanvasH::make(canvas~ : CanvasElement) -> CanvasH {
  ffi_make_canvas_h(@ffi.js(canvas)).cast()
}

///|
/// - **Extension**: Generated opaque handle for `UiHtml`.
#external
pub type CanvasImages

///|
/// - **Extension**: Generated opaque handle for `UiHtml`.
#external
pub type CanvasScene

///|
/// Construct a `CanvasScene` handle from a MoonBit `Json` object/value.
///
/// - **Extension**: Generated JSON constructor for plain-object opaque handle.
pub fn CanvasScene::from_json(json : Json) -> CanvasScene {
  @ffi.ffi_json_to_js(json).cast()
}

///|
/// - **Extension**: Generated opaque handle for `UiHtml`.
#external
pub type Circle

///|
/// Read the `_tag` field of `Circle`.
///
/// - **Upstream**: `effect/ui/html/Canvas.Circle._tag`
/// - **TS Signature**: `_tag: "Circle"`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ui/html/Canvas#Circle
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ui/html/Canvas.ts#L396
pub fn Circle::tag(self : Circle) -> String {
  ffi_get_circle_tag(self)
}

///|
/// Read the `x` field of `Circle`.
///
/// - **Upstream**: `effect/ui/html/Canvas.Circle.x`
/// - **TS Signature**: `x: number`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ui/html/Canvas#Circle
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ui/html/Canvas.ts
pub fn Circle::x(self : Circle) -> Double {
  ffi_get_circle_x(self)
}

///|
/// Read the `y` field of `Circle`.
///
/// - **Upstream**: `effect/ui/html/Canvas.Circle.y`
/// - **TS Signature**: `y: number`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ui/html/Canvas#Circle
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ui/html/Canvas.ts
pub fn Circle::y(self : Circle) -> Double {
  ffi_get_circle_y(self)
}

///|
/// Read the `radius` field of `Circle`.
///
/// - **Upstream**: `effect/ui/html/Canvas.Circle.radius`
/// - **TS Signature**: `radius: number`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ui/html/Canvas#Circle
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ui/html/Canvas.ts
pub fn Circle::radius(self : Circle) -> Double {
  ffi_get_circle_radius(self)
}

///|
/// Read the `fill` field of `Circle`.
///
/// - **Upstream**: `effect/ui/html/Canvas.Circle.fill`
/// - **TS Signature**: `fill?: string | undefined`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ui/html/Canvas#Circle
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ui/html/Canvas.ts
pub fn Circle::fill(self : Circle) -> String? {
  let _jo0 = ffi_get_circle_fill(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `stroke` field of `Circle`.
///
/// - **Upstream**: `effect/ui/html/Canvas.Circle.stroke`
/// - **TS Signature**: `stroke?: string | undefined`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ui/html/Canvas#Circle
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ui/html/Canvas.ts
pub fn Circle::stroke(self : Circle) -> String? {
  let _jo0 = ffi_get_circle_stroke(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `lineWidth` field of `Circle`.
///
/// - **Upstream**: `effect/ui/html/Canvas.Circle.lineWidth`
/// - **TS Signature**: `lineWidth?: number | undefined`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ui/html/Canvas#Circle
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ui/html/Canvas.ts
pub fn Circle::line_width(self : Circle) -> Double? {
  let _jo0 = ffi_get_circle_line_width(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// - **Extension**: Generated opaque handle for `UiHtml`.
#external
pub type Content

///|
/// - **Extension**: Generated opaque handle for `UiHtml`.
#external
pub type Context2D

///|
/// - **Extension**: Generated opaque handle for `UiHtml`.
#external
pub type Controllable

///|
/// - **Extension**: Generated opaque handle for `UiHtml`.
#external
pub type ControlledInstance

///|
/// - **Extension**: Generated opaque handle for `UiHtml`.
#external
pub type Definitions

///|
/// - **Extension**: Generated opaque handle for `UiHtml`.
#external
pub type Dir

///|
/// Read the `_tag` field of `Dir`.
///
/// - **Upstream**: `effect/ui/html/HtmlHead.Dir._tag`
/// - **TS Signature**: `_tag: "Dir"`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ui/html/HtmlHead#Dir
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ui/html/HtmlHead.ts#L89
pub fn Dir::tag(self : Dir) -> String {
  ffi_get_dir_tag(self)
}

///|
/// Read the `dir` field of `Dir`.
///
/// - **Upstream**: `effect/ui/html/HtmlHead.Dir.dir`
/// - **TS Signature**: `dir: "ltr" | "rtl"`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ui/html/HtmlHead#Dir
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ui/html/HtmlHead.ts#L154
pub fn Dir::dir(self : Dir) -> String {
  ffi_get_dir_dir(self)
}

///|
/// - **Extension**: Generated opaque handle for `UiHtml`.
#external
pub type Element

///|
/// - **Extension**: Generated opaque handle for `UiHtml`.
#external
pub type Found

///|
/// - **Extension**: Generated opaque handle for `UiHtml`.
#external
pub type Group

///|
/// Read the `_tag` field of `Group`.
///
/// - **Upstream**: `effect/ui/html/Canvas.Group._tag`
/// - **TS Signature**: `_tag: "Group"`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ui/html/Canvas#Group
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ui/html/Canvas.ts#L396
pub fn Group::tag(self : Group) -> String {
  ffi_get_group_tag(self)
}

///|
/// Read the `rotate` field of `Group`.
///
/// - **Upstream**: `effect/ui/html/Canvas.Group.rotate`
/// - **TS Signature**: `rotate?: number | undefined`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ui/html/Canvas#Group
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ui/html/Canvas.ts#L399
pub fn Group::rotate(self : Group) -> Double? {
  let _jo0 = ffi_get_group_rotate(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `opacity` field of `Group`.
///
/// - **Upstream**: `effect/ui/html/Canvas.Group.opacity`
/// - **TS Signature**: `opacity?: number | undefined`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ui/html/Canvas#Group
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ui/html/Canvas.ts#L401
pub fn Group::opacity(self : Group) -> Double? {
  let _jo0 = ffi_get_group_opacity(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// - **Extension**: Generated opaque handle for `UiHtml`.
#external
pub type Handler

///|
/// - **Extension**: Generated opaque handle for `UiHtml`.
#external
pub type HtmlClass

///|
/// Read the `_tag` field of `HtmlClass`.
///
/// - **Upstream**: `effect/ui/html/HtmlHead.HtmlClass._tag`
/// - **TS Signature**: `_tag: "HtmlClass"`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ui/html/HtmlHead#HtmlClass
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ui/html/HtmlHead.ts#L89
pub fn HtmlClass::tag(self : HtmlClass) -> String {
  ffi_get_html_class_tag(self)
}

///|
/// Read the `tokens` field of `HtmlClass`.
///
/// - **Upstream**: `effect/ui/html/HtmlHead.HtmlClass.tokens`
/// - **TS Signature**: `tokens: readonly string[]`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ui/html/HtmlHead#HtmlClass
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ui/html/HtmlHead.ts#L186
pub fn HtmlClass::tokens(self : HtmlClass) -> Array[String] {
  let _ja0 : FixedArray[String] = ffi_get_html_class_tokens(self).cast()
  Array::from_fixed_array(_ja0)
}

///|
/// - **Extension**: Generated opaque handle for `UiHtml`.
#external
pub type HtmlData

///|
/// Read the `_tag` field of `HtmlData`.
///
/// - **Upstream**: `effect/ui/html/HtmlHead.HtmlData._tag`
/// - **TS Signature**: `_tag: "HtmlData"`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ui/html/HtmlHead#HtmlData
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ui/html/HtmlHead.ts#L89
pub fn HtmlData::tag(self : HtmlData) -> String {
  ffi_get_html_data_tag(self)
}

///|
/// Read the `value` field of `HtmlData`.
///
/// - **Upstream**: `effect/ui/html/HtmlHead.HtmlData.value`
/// - **TS Signature**: `value: string`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ui/html/HtmlHead#HtmlData
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ui/html/HtmlHead.ts#L172
pub fn HtmlData::value(self : HtmlData) -> String {
  ffi_get_html_data_value(self)
}

///|
/// - **Extension**: Generated opaque handle for `UiHtml`.
#external
pub type HtmlHead

///|
/// Read the `title` field of `HtmlHead`.
///
/// - **Upstream**: `effect/ui/html/HtmlHead.HtmlHead.title`
/// - **TS Signature**: `title?: string | undefined`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ui/html/HtmlHead#HtmlHead
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ui/html/HtmlHead.ts#L546
pub fn HtmlHead::title(self : HtmlHead) -> String? {
  let _jo0 = ffi_get_html_head_title(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `meta` field of `HtmlHead`.
///
/// - **Upstream**: `effect/ui/html/HtmlHead.HtmlHead.meta`
/// - **TS Signature**: `meta: readonly Meta[]`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ui/html/HtmlHead#HtmlHead
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ui/html/HtmlHead.ts#L547
pub fn HtmlHead::meta(self : HtmlHead) -> Array[Meta] {
  let _ja0 : FixedArray[Meta] = ffi_get_html_head_meta(self).cast()
  Array::from_fixed_array(_ja0)
}

///|
/// Read the `links` field of `HtmlHead`.
///
/// - **Upstream**: `effect/ui/html/HtmlHead.HtmlHead.links`
/// - **TS Signature**: `links: readonly Link[]`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ui/html/HtmlHead#HtmlHead
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ui/html/HtmlHead.ts#L548
pub fn HtmlHead::links(self : HtmlHead) -> Array[Link] {
  let _ja0 : FixedArray[Link] = ffi_get_html_head_links(self).cast()
  Array::from_fixed_array(_ja0)
}

///|
/// Read the `jsonLd` field of `HtmlHead`.
///
/// - **Upstream**: `effect/ui/html/HtmlHead.HtmlHead.jsonLd`
/// - **TS Signature**: `jsonLd: readonly JsonLd[]`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ui/html/HtmlHead#HtmlHead
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ui/html/HtmlHead.ts#L549
pub fn HtmlHead::json_ld(self : HtmlHead) -> Array[JsonLd] {
  let _ja0 : FixedArray[JsonLd] = ffi_get_html_head_json_ld(self).cast()
  Array::from_fixed_array(_ja0)
}

///|
/// - **Extension**: Generated opaque handle for `UiHtml`.
#external
pub type HtmlHeadEntry

///|
/// - **Extension**: Generated opaque handle for `UiHtml`.
#external
pub type HtmlHeadOptions

///|
/// Construct a `HtmlHeadOptions` handle from a MoonBit `Json` object/value.
///
/// - **Extension**: Generated JSON constructor for plain-object opaque handle.
pub fn HtmlHeadOptions::from_json(json : Json) -> HtmlHeadOptions {
  @ffi.ffi_json_to_js(json).cast()
}

///|
/// - **Extension**: Generated opaque handle for `UiHtml`.
#external
pub type HtmlHydrateComponent

///|
/// - **Extension**: Generated opaque handle for `UiHtml`.
#external
pub type HtmlKeyboardShortcutsOut

///|
/// - **Extension**: Generated opaque handle for `UiHtml`.
#external
pub type HtmlRefOut

///|
/// - **Extension**: Generated opaque handle for `UiHtml`.
#external
pub type HtmlSubscriptionHoldModalOut

///|
/// - **Extension**: Generated opaque handle for `UiHtml`.
#external
pub type HtmlSubscriptionKeySequencesOut

///|
/// - **Extension**: Generated opaque handle for `UiHtml`.
#external
pub type HtmlSubscriptionShortcutsOut

///|
/// - **Extension**: Generated opaque handle for `UiHtml`.
#external
pub type Image

///|
/// Read the `_tag` field of `Image`.
///
/// - **Upstream**: `effect/ui/html/Canvas.Image._tag`
/// - **TS Signature**: `_tag: "Image"`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ui/html/Canvas#Image
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ui/html/Canvas.ts#L396
pub fn Image::tag(self : Image) -> String {
  ffi_get_image_tag(self)
}

///|
/// Read the `src` field of `Image`.
///
/// - **Upstream**: `effect/ui/html/Canvas.Image.src`
/// - **TS Signature**: `src: string`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ui/html/Canvas#Image
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ui/html/Canvas.ts
pub fn Image::src(self : Image) -> String {
  ffi_get_image_src(self)
}

///|
/// Read the `x` field of `Image`.
///
/// - **Upstream**: `effect/ui/html/Canvas.Image.x`
/// - **TS Signature**: `x: number`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ui/html/Canvas#Image
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ui/html/Canvas.ts
pub fn Image::x(self : Image) -> Double {
  ffi_get_image_x(self)
}

///|
/// Read the `y` field of `Image`.
///
/// - **Upstream**: `effect/ui/html/Canvas.Image.y`
/// - **TS Signature**: `y: number`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ui/html/Canvas#Image
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ui/html/Canvas.ts
pub fn Image::y(self : Image) -> Double {
  ffi_get_image_y(self)
}

///|
/// Read the `width` field of `Image`.
///
/// - **Upstream**: `effect/ui/html/Canvas.Image.width`
/// - **TS Signature**: `width?: number | undefined`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ui/html/Canvas#Image
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ui/html/Canvas.ts#L903
pub fn Image::width(self : Image) -> Double? {
  let _jo0 = ffi_get_image_width(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `height` field of `Image`.
///
/// - **Upstream**: `effect/ui/html/Canvas.Image.height`
/// - **TS Signature**: `height?: number | undefined`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ui/html/Canvas#Image
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ui/html/Canvas.ts#L904
pub fn Image::height(self : Image) -> Double? {
  let _jo0 = ffi_get_image_height(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `smoothing` field of `Image`.
///
/// - **Upstream**: `effect/ui/html/Canvas.Image.smoothing`
/// - **TS Signature**: `smoothing?: boolean | undefined`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ui/html/Canvas#Image
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ui/html/Canvas.ts
pub fn Image::smoothing(self : Image) -> Bool? {
  let _jb0 = ffi_get_image_smoothing(self)
  if @ffi.ffi_is_nullish(_jb0) {
    None
  } else {
    Some(@ffi.ffi_to_bool(_jb0))
  }
}

///|
/// - **Extension**: Generated opaque handle for `UiHtml`.
#external
pub type Issued

///|
/// - **Extension**: Generated opaque handle for `UiHtml`.
#external
pub type JsonLd

///|
/// Read the `_tag` field of `JsonLd`.
///
/// - **Upstream**: `effect/ui/html/HtmlHead.JsonLd._tag`
/// - **TS Signature**: `_tag: "JsonLd"`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ui/html/HtmlHead#JsonLd
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ui/html/HtmlHead.ts#L89
pub fn JsonLd::tag(self : JsonLd) -> String {
  ffi_get_json_ld_tag(self)
}

///|
/// Read the `value` field of `JsonLd`.
///
/// - **Upstream**: `effect/ui/html/HtmlHead.JsonLd.value`
/// - **TS Signature**: `value: object`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ui/html/HtmlHead#JsonLd
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ui/html/HtmlHead.ts#L172
pub fn JsonLd::value(self : JsonLd) -> UiHtmlObject {
  ffi_get_json_ld_value(self)
}

///|
/// Read the `json` field of `JsonLd`.
///
/// - **Upstream**: `effect/ui/html/HtmlHead.JsonLd.json`
/// - **TS Signature**: `json: string`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ui/html/HtmlHead#JsonLd
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ui/html/HtmlHead.ts#L173
pub fn JsonLd::json(self : JsonLd) -> String {
  ffi_get_json_ld_json(self)
}

///|
/// Read the `key` field of `JsonLd`.
///
/// - **Upstream**: `effect/ui/html/HtmlHead.JsonLd.key`
/// - **TS Signature**: `key?: string | undefined`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ui/html/HtmlHead#JsonLd
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ui/html/HtmlHead.ts#L93
pub fn JsonLd::key(self : JsonLd) -> String? {
  let _jo0 = ffi_get_json_ld_key(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// - **Extension**: Generated opaque handle for `UiHtml`.
#external
pub type JsonLdValue

///|
/// - **Extension**: Generated opaque handle for `UiHtml`.
#external
pub type Lang

///|
/// Read the `_tag` field of `Lang`.
///
/// - **Upstream**: `effect/ui/html/HtmlHead.Lang._tag`
/// - **TS Signature**: `_tag: "Lang"`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ui/html/HtmlHead#Lang
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ui/html/HtmlHead.ts#L89
pub fn Lang::tag(self : Lang) -> String {
  ffi_get_lang_tag(self)
}

///|
/// Read the `code` field of `Lang`.
///
/// - **Upstream**: `effect/ui/html/HtmlHead.Lang.code`
/// - **TS Signature**: `code: string`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ui/html/HtmlHead#Lang
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ui/html/HtmlHead.ts#L142
pub fn Lang::code(self : Lang) -> String {
  ffi_get_lang_code(self)
}

///|
/// - **Extension**: Generated opaque handle for `UiHtml`.
#external
pub type LenientParsed

///|
/// Read the `document` field of `LenientParsed`.
///
/// - **Upstream**: `effect/ui/html/MarkdownParser.LenientParsed.document`
/// - **TS Signature**: `document: Document`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ui/html/MarkdownParser#LenientParsed
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ui/html/MarkdownParser.ts#L96
pub fn LenientParsed::document(self : LenientParsed) -> DomDocument {
  ffi_get_lenient_parsed_document(self)
}

///|
/// - **Extension**: Generated opaque handle for `UiHtml`.
#external
pub type Link

///|
/// Read the `_tag` field of `Link`.
///
/// - **Upstream**: `effect/ui/html/HtmlHead.Link._tag`
/// - **TS Signature**: `_tag: "Link"`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ui/html/HtmlHead#Link
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ui/html/HtmlHead.ts#L89
pub fn Link::tag(self : Link) -> String {
  ffi_get_link_tag(self)
}

///|
/// Read the `key` field of `Link`.
///
/// - **Upstream**: `effect/ui/html/HtmlHead.Link.key`
/// - **TS Signature**: `key?: string | undefined`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ui/html/HtmlHead#Link
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ui/html/HtmlHead.ts#L93
pub fn Link::key(self : Link) -> String? {
  let _jo0 = ffi_get_link_key(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// - **Extension**: Generated opaque handle for `UiHtml`.
#external
pub type MarkdownEncodeDocumentOut

///|
/// - **Extension**: Generated opaque handle for `UiHtml`.
#external
pub type MarkdownH

///|
/// - **Extension**: Generated opaque handle for `UiHtml`.
#external
pub type MarkdownIslandsForOut

///|
/// - **Extension**: Generated opaque handle for `UiHtml`.
#external
pub type MarkdownParserOptionsHandle

///|
/// - **Extension**: Generated opaque handle for `UiHtml`.
#external
pub type Members

///|
/// - **Extension**: Generated opaque handle for `UiHtml`.
#external
pub type MergeOptions

///|
/// - **Extension**: Generated opaque handle for `UiHtml`.
#external
pub type Meta

///|
/// Read the `_tag` field of `Meta`.
///
/// - **Upstream**: `effect/ui/html/HtmlHead.Meta._tag`
/// - **TS Signature**: `_tag: "Meta"`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ui/html/HtmlHead#Meta
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ui/html/HtmlHead.ts#L89
pub fn Meta::tag(self : Meta) -> String {
  ffi_get_meta_tag(self)
}

///|
/// Read the `name` field of `Meta`.
///
/// - **Upstream**: `effect/ui/html/HtmlHead.Meta.name`
/// - **TS Signature**: `name?: string | undefined`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ui/html/HtmlHead#Meta
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ui/html/HtmlHead.ts#L90
pub fn Meta::name(self : Meta) -> String? {
  let _jo0 = ffi_get_meta_name(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `property` field of `Meta`.
///
/// - **Upstream**: `effect/ui/html/HtmlHead.Meta.property`
/// - **TS Signature**: `property?: string | undefined`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ui/html/HtmlHead#Meta
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ui/html/HtmlHead.ts#L91
pub fn Meta::property(self : Meta) -> String? {
  let _jo0 = ffi_get_meta_property(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `content` field of `Meta`.
///
/// - **Upstream**: `effect/ui/html/HtmlHead.Meta.content`
/// - **TS Signature**: `content: string`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ui/html/HtmlHead#Meta
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ui/html/HtmlHead.ts#L92
pub fn Meta::content(self : Meta) -> String {
  ffi_get_meta_content(self)
}

///|
/// Read the `key` field of `Meta`.
///
/// - **Upstream**: `effect/ui/html/HtmlHead.Meta.key`
/// - **TS Signature**: `key?: string | undefined`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ui/html/HtmlHead#Meta
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ui/html/HtmlHead.ts#L93
pub fn Meta::key(self : Meta) -> String? {
  let _jo0 = ffi_get_meta_key(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// - **Extension**: Generated opaque handle for `UiHtml`.
#external
pub type Node

///|
/// - **Extension**: Generated opaque handle for `UiHtml`.
#external
pub type Opened

///|
/// - **Extension**: Generated opaque handle for `UiHtml`.
#external
pub type Parsed

///|
/// Read the `document` field of `Parsed`.
///
/// - **Upstream**: `effect/ui/html/MarkdownParser.Parsed.document`
/// - **TS Signature**: `document: Document`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ui/html/MarkdownParser#Parsed
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ui/html/MarkdownParser.ts#L96
pub fn Parsed::document(self : Parsed) -> DomDocument {
  ffi_get_parsed_document(self)
}

///|
/// - **Extension**: Generated opaque handle for `UiHtml`.
#external
pub type Picked

///|
/// - **Extension**: Generated opaque handle for `UiHtml`.
#external
pub type PropsInput

///|
/// - **Extension**: Generated opaque handle for `UiHtml`.
#external
pub type Rect

///|
/// Read the `x` field of `Rect`.
///
/// - **Extension**: Generated shared data-record field getter for multi-owner handle `Rect` (`effect/ui/html/Canvas.Rect, effect/ui/html/Html.Rect`; `x: number`).
pub fn Rect::x(self : Rect) -> Double {
  ffi_get_rect_x(self)
}

///|
/// Read the `y` field of `Rect`.
///
/// - **Extension**: Generated shared data-record field getter for multi-owner handle `Rect` (`effect/ui/html/Canvas.Rect, effect/ui/html/Html.Rect`; `y: number`).
pub fn Rect::y(self : Rect) -> Double {
  ffi_get_rect_y(self)
}

///|
/// Read the `width` field of `Rect`.
///
/// - **Extension**: Generated shared data-record field getter for multi-owner handle `Rect` (`effect/ui/html/Canvas.Rect, effect/ui/html/Html.Rect`; `width: number`).
pub fn Rect::width(self : Rect) -> Double {
  ffi_get_rect_width(self)
}

///|
/// Read the `height` field of `Rect`.
///
/// - **Extension**: Generated shared data-record field getter for multi-owner handle `Rect` (`effect/ui/html/Canvas.Rect, effect/ui/html/Html.Rect`; `height: number`).
pub fn Rect::height(self : Rect) -> Double {
  ffi_get_rect_height(self)
}

///|
/// - **Extension**: Generated opaque handle for `UiHtml`.
#external
pub type Reduce

///|
/// - **Extension**: Generated opaque handle for `UiHtml`.
#external
pub type Rendered

///|
/// Read the `html` field of `Rendered`.
///
/// - **Upstream**: `effect/ui/html/HtmlServer.Rendered.html`
/// - **TS Signature**: `html: string`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ui/html/HtmlServer#Rendered
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ui/html/HtmlServer.ts#L99
pub fn Rendered::html(self : Rendered) -> String {
  ffi_get_rendered_html(self)
}

///|
/// Read the `state` field of `Rendered`.
///
/// - **Upstream**: `effect/ui/html/HtmlServer.Rendered.state`
/// - **TS Signature**: `state: State`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ui/html/HtmlServer#Rendered
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ui/html/HtmlServer.ts#L100
pub fn Rendered::state(self : Rendered) -> UiHtmlState {
  ffi_get_rendered_state(self)
}

///|
/// Read the `head` field of `Rendered`.
///
/// - **Upstream**: `effect/ui/html/HtmlServer.Rendered.head`
/// - **TS Signature**: `head: string`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ui/html/HtmlServer#Rendered
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ui/html/HtmlServer.ts#L103
pub fn Rendered::head(self : Rendered) -> String {
  ffi_get_rendered_head(self)
}

///|
/// Read the `htmlAttributes` field of `Rendered`.
///
/// - **Upstream**: `effect/ui/html/HtmlServer.Rendered.htmlAttributes`
/// - **TS Signature**: `htmlAttributes: string`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ui/html/HtmlServer#Rendered
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ui/html/HtmlServer.ts#L104
pub fn Rendered::html_attributes(self : Rendered) -> String {
  ffi_get_rendered_html_attributes(self)
}

///|
/// Read the `bodyAttributes` field of `Rendered`.
///
/// - **Upstream**: `effect/ui/html/HtmlServer.Rendered.bodyAttributes`
/// - **TS Signature**: `bodyAttributes: string`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ui/html/HtmlServer#Rendered
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ui/html/HtmlServer.ts#L105
pub fn Rendered::body_attributes(self : Rendered) -> String {
  ffi_get_rendered_body_attributes(self)
}

///|
/// - **Extension**: Generated opaque handle for `UiHtml`.
#external
pub type Root

///|
/// - **Extension**: Generated opaque handle for `UiHtml`.
#external
pub type Scheduler

///|
/// - **Extension**: Generated opaque handle for `UiHtml`.
#external
pub type SelectOptions

///|
/// Construct a `SelectOptions` handle from a MoonBit `Json` object/value.
///
/// - **Extension**: Generated JSON constructor for plain-object opaque handle.
pub fn SelectOptions::from_json(json : Json) -> SelectOptions {
  @ffi.ffi_json_to_js(json).cast()
}

///|
/// - **Extension**: Generated opaque handle for `UiHtml`.
#external
pub type Submitted

///|
/// - **Extension**: Generated opaque handle for `UiHtml`.
#external
pub type Text

///|
/// Read the `_tag` field of `Text`.
///
/// - **Upstream**: `effect/ui/html/Canvas.Text._tag`
/// - **TS Signature**: `_tag: "Text"`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ui/html/Canvas#Text
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ui/html/Canvas.ts#L396
pub fn Text::tag(self : Text) -> String {
  ffi_get_text_tag(self)
}

///|
/// Read the `x` field of `Text`.
///
/// - **Upstream**: `effect/ui/html/Canvas.Text.x`
/// - **TS Signature**: `x: number`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ui/html/Canvas#Text
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ui/html/Canvas.ts
pub fn Text::x(self : Text) -> Double {
  ffi_get_text_x(self)
}

///|
/// Read the `y` field of `Text`.
///
/// - **Upstream**: `effect/ui/html/Canvas.Text.y`
/// - **TS Signature**: `y: number`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ui/html/Canvas#Text
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ui/html/Canvas.ts
pub fn Text::y(self : Text) -> Double {
  ffi_get_text_y(self)
}

///|
/// Read the `content` field of `Text`.
///
/// - **Upstream**: `effect/ui/html/Canvas.Text.content`
/// - **TS Signature**: `content: string`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ui/html/Canvas#Text
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ui/html/Canvas.ts
pub fn Text::content(self : Text) -> String {
  ffi_get_text_content(self)
}

///|
/// Read the `font` field of `Text`.
///
/// - **Upstream**: `effect/ui/html/Canvas.Text.font`
/// - **TS Signature**: `font?: string | undefined`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ui/html/Canvas#Text
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ui/html/Canvas.ts
pub fn Text::font(self : Text) -> String? {
  let _jo0 = ffi_get_text_font(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `fill` field of `Text`.
///
/// - **Upstream**: `effect/ui/html/Canvas.Text.fill`
/// - **TS Signature**: `fill?: string | undefined`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ui/html/Canvas#Text
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ui/html/Canvas.ts
pub fn Text::fill(self : Text) -> String? {
  let _jo0 = ffi_get_text_fill(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `stroke` field of `Text`.
///
/// - **Upstream**: `effect/ui/html/Canvas.Text.stroke`
/// - **TS Signature**: `stroke?: string | undefined`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ui/html/Canvas#Text
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ui/html/Canvas.ts
pub fn Text::stroke(self : Text) -> String? {
  let _jo0 = ffi_get_text_stroke(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `lineWidth` field of `Text`.
///
/// - **Upstream**: `effect/ui/html/Canvas.Text.lineWidth`
/// - **TS Signature**: `lineWidth?: number | undefined`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ui/html/Canvas#Text
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ui/html/Canvas.ts
pub fn Text::line_width(self : Text) -> Double? {
  let _jo0 = ffi_get_text_line_width(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `align` field of `Text`.
///
/// - **Upstream**: `effect/ui/html/Canvas.Text.align`
/// - **TS Signature**: `align?: "center" | "end" | "left" | "right" | "start" | undefined`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ui/html/Canvas#Text
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ui/html/Canvas.ts
pub fn Text::align(self : Text) -> String? {
  let _jo0 = ffi_get_text_align(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `baseline` field of `Text`.
///
/// - **Upstream**: `effect/ui/html/Canvas.Text.baseline`
/// - **TS Signature**: `baseline?: "alphabetic" | "bottom" | "hanging" | "ideographic" | "middle" | "top" | undefined`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ui/html/Canvas#Text
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ui/html/Canvas.ts
pub fn Text::baseline(self : Text) -> String? {
  let _jo0 = ffi_get_text_baseline(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// - **Extension**: Generated opaque handle for `UiHtml`.
#external
pub type Tree

///|
/// - **Extension**: Generated opaque handle for `UiHtml`.
#external
pub type UiHtmlObject

///|
/// - **Extension**: Generated opaque handle for `UiHtml`.
#external
pub type UiHtmlPath

///|
/// Read the `_tag` field of `UiHtmlPath`.
///
/// - **Upstream**: `effect/ui/html/Canvas.Path._tag`
/// - **TS Signature**: `_tag: "Path"`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ui/html/Canvas#Path
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ui/html/Canvas.ts#L396
pub fn UiHtmlPath::tag(self : UiHtmlPath) -> String {
  ffi_get_ui_html_path_tag(self)
}

///|
/// Read the `fill` field of `UiHtmlPath`.
///
/// - **Upstream**: `effect/ui/html/Canvas.Path.fill`
/// - **TS Signature**: `fill?: string | undefined`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ui/html/Canvas#Path
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ui/html/Canvas.ts
pub fn UiHtmlPath::fill(self : UiHtmlPath) -> String? {
  let _jo0 = ffi_get_ui_html_path_fill(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `stroke` field of `UiHtmlPath`.
///
/// - **Upstream**: `effect/ui/html/Canvas.Path.stroke`
/// - **TS Signature**: `stroke?: string | undefined`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ui/html/Canvas#Path
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ui/html/Canvas.ts
pub fn UiHtmlPath::stroke(self : UiHtmlPath) -> String? {
  let _jo0 = ffi_get_ui_html_path_stroke(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `lineWidth` field of `UiHtmlPath`.
///
/// - **Upstream**: `effect/ui/html/Canvas.Path.lineWidth`
/// - **TS Signature**: `lineWidth?: number | undefined`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ui/html/Canvas#Path
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ui/html/Canvas.ts
pub fn UiHtmlPath::line_width(self : UiHtmlPath) -> Double? {
  let _jo0 = ffi_get_ui_html_path_line_width(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `lineCap` field of `UiHtmlPath`.
///
/// - **Upstream**: `effect/ui/html/Canvas.Path.lineCap`
/// - **TS Signature**: `lineCap?: "butt" | "round" | "square" | undefined`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ui/html/Canvas#Path
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ui/html/Canvas.ts
pub fn UiHtmlPath::line_cap(self : UiHtmlPath) -> String? {
  let _jo0 = ffi_get_ui_html_path_line_cap(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `lineJoin` field of `UiHtmlPath`.
///
/// - **Upstream**: `effect/ui/html/Canvas.Path.lineJoin`
/// - **TS Signature**: `lineJoin?: "bevel" | "miter" | "round" | undefined`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ui/html/Canvas#Path
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ui/html/Canvas.ts
pub fn UiHtmlPath::line_join(self : UiHtmlPath) -> String? {
  let _jo0 = ffi_get_ui_html_path_line_join(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// - **Extension**: Generated opaque handle for `UiHtml`.
#external
pub type UiHtmlState

///|
/// - **Extension**: Generated opaque handle for `UiHtml`.
#external
pub type ViewConfig

///|
/// - **Extension**: Generated opaque handle for `UiHtml`.
#external
pub type ViewOptions

///|
/// Construct a `ViewOptions` handle from a MoonBit `Json` object/value.
///
/// - **Extension**: Generated JSON constructor for plain-object opaque handle.
pub fn ViewOptions::from_json(json : Json) -> ViewOptions {
  @ffi.ffi_json_to_js(json).cast()
}

///|
/// - **Extension**: Generated opaque handle for `UiHtml`.
#external
pub type ViewsByName
