///|
/// A portion of text which can be added to a `Span`.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/LayoutElementBuilders.SpanText>
/// java: androidx.wear.tiles.LayoutElementBuilders$SpanText
pub struct LayoutElementBuilders_SpanText(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_SpanText with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_SpanText with fn from_jobject(
  obj,
) {
  LayoutElementBuilders_SpanText(obj)
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_SpanText with fn static_class_name() {
  Some(b"androidx/wear/tiles/LayoutElementBuilders$SpanText")
}

///|
pub impl Eq for LayoutElementBuilders_SpanText with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LayoutElementBuilders_SpanText with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LayoutElementBuilders_SpanText with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LayoutElementBuilders_SpanText with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LayoutElementBuilders_SpanText with Eq::{equal, not_equal}

///|
pub extend LayoutElementBuilders_SpanText with Hash::{hash_combine, hash}

///|
pub extend LayoutElementBuilders_SpanText with Show::{output, to_string}

///|
pub impl @debug.Debug for LayoutElementBuilders_SpanText with fn to_repr(self) {
  @debug.Repr::opaque_(
    "LayoutElementBuilders_SpanText",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LayoutElementBuilders_SpanText with @debug.Debug::{to_repr}

///|
pub(open) trait IsLayoutElementBuilders_SpanText {
  fn as_layout_element_builders_span_text(Self) -> LayoutElementBuilders_SpanText
}

///|
pub impl IsLayoutElementBuilders_SpanText for LayoutElementBuilders_SpanText with fn as_layout_element_builders_span_text(
  self,
) {
  self
}

///|
pub extend LayoutElementBuilders_SpanText with IsLayoutElementBuilders_SpanText::{
  as_layout_element_builders_span_text,
}

///|
pub impl IsLayoutElementBuilders_Span for LayoutElementBuilders_SpanText with fn as_layout_element_builders_span(
  self,
) {
  LayoutElementBuilders_Span::from_jobject(self.0)
}

///|
pub extend LayoutElementBuilders_SpanText with IsLayoutElementBuilders_Span::{
  as_layout_element_builders_span,
}

///|
pub impl @JavaLang.IsObject for LayoutElementBuilders_SpanText with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LayoutElementBuilders_SpanText with @JavaLang.IsObject::{as_object}

///|
let m_layout_element_builders_span_text__fingerprint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/LayoutElementBuilders$SpanText", b"getFingerprint", b"()Landroidx/wear/protolayout/expression/Fingerprint;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/LayoutElementBuilders.SpanText#getFingerprint()>
pub fn LayoutElementBuilders_SpanText::fingerprint(
  self : LayoutElementBuilders_SpanText,
) -> @AndroidxWearProtolayoutExpression.Fingerprint? {
  let value = m_layout_element_builders_span_text__fingerprint.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) =>
      Some(@AndroidxWearProtolayoutExpression.Fingerprint::from_jobject(obj))
  }
}

///|
let m_layout_element_builders_span_text__font_style : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/LayoutElementBuilders$SpanText", b"getFontStyle", b"()Landroidx/wear/tiles/LayoutElementBuilders$FontStyle;",
  false,
)

///|
/// Gets the style of font to use (size, bold etc).
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/LayoutElementBuilders.SpanText#getFontStyle()>
pub fn LayoutElementBuilders_SpanText::font_style(
  self : LayoutElementBuilders_SpanText,
) -> LayoutElementBuilders_FontStyle? {
  let value = m_layout_element_builders_span_text__font_style.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(LayoutElementBuilders_FontStyle::from_jobject(obj))
  }
}

///|
let m_layout_element_builders_span_text__modifiers : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/LayoutElementBuilders$SpanText", b"getModifiers", b"()Landroidx/wear/tiles/ModifiersBuilders$SpanModifiers;",
  false,
)

///|
/// Gets `androidx.wear.tiles.ModifiersBuilders.Modifiers` for this element.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/LayoutElementBuilders.SpanText#getModifiers()>
pub fn LayoutElementBuilders_SpanText::modifiers(
  self : LayoutElementBuilders_SpanText,
) -> ModifiersBuilders_SpanModifiers? {
  let value = m_layout_element_builders_span_text__modifiers.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(ModifiersBuilders_SpanModifiers::from_jobject(obj))
  }
}

///|
let m_layout_element_builders_span_text__text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/LayoutElementBuilders$SpanText", b"getText", b"()Landroidx/wear/tiles/TypeBuilders$StringProp;",
  false,
)

///|
/// Gets the text to render.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/LayoutElementBuilders.SpanText#getText()>
pub fn LayoutElementBuilders_SpanText::text(
  self : LayoutElementBuilders_SpanText,
) -> TypeBuilders_StringProp? {
  let value = m_layout_element_builders_span_text__text.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(TypeBuilders_StringProp::from_jobject(obj))
  }
}

///|
let m_layout_element_builders_span_text__to_span_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/LayoutElementBuilders$SpanText", b"toSpanProto", b"()Landroidx/wear/protolayout/proto/LayoutElementProto$Span;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/LayoutElementBuilders.SpanText#toSpanProto()>
pub fn LayoutElementBuilders_SpanText::to_span_proto(
  self : LayoutElementBuilders_SpanText,
) -> @AndroidxWearProtolayoutProto.LayoutElementProto_Span {
  let value = m_layout_element_builders_span_text__to_span_proto.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxWearProtolayoutProto.LayoutElementProto_Span::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @AndroidxWearProtolayoutProto.LayoutElementProto_Span::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] LayoutElementBuilders_SpanText::cast(
  obj : T,
) -> LayoutElementBuilders_SpanText? {
  @JniRuntime.cast(obj.as_jobject())
}
