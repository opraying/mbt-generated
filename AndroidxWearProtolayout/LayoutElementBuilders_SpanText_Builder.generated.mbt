///|
/// Builder for `SpanText`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.SpanText.Builder>
/// java: androidx.wear.protolayout.LayoutElementBuilders$SpanText$Builder
pub struct LayoutElementBuilders_SpanText_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_SpanText_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_SpanText_Builder with fn from_jobject(
  obj,
) {
  LayoutElementBuilders_SpanText_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_SpanText_Builder with fn static_class_name() {
  Some(b"androidx/wear/protolayout/LayoutElementBuilders$SpanText$Builder")
}

///|
pub impl Eq for LayoutElementBuilders_SpanText_Builder with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for LayoutElementBuilders_SpanText_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LayoutElementBuilders_SpanText_Builder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LayoutElementBuilders_SpanText_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LayoutElementBuilders_SpanText_Builder with Eq::{equal, not_equal}

///|
pub extend LayoutElementBuilders_SpanText_Builder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend LayoutElementBuilders_SpanText_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for LayoutElementBuilders_SpanText_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "LayoutElementBuilders_SpanText_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LayoutElementBuilders_SpanText_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsLayoutElementBuilders_SpanText_Builder {
  fn as_layout_element_builders_span_text_builder(Self) -> LayoutElementBuilders_SpanText_Builder
}

///|
pub impl IsLayoutElementBuilders_SpanText_Builder for LayoutElementBuilders_SpanText_Builder with fn as_layout_element_builders_span_text_builder(
  self,
) {
  self
}

///|
pub extend LayoutElementBuilders_SpanText_Builder with IsLayoutElementBuilders_SpanText_Builder::{
  as_layout_element_builders_span_text_builder,
}

///|
pub impl IsLayoutElementBuilders_Span_Builder for LayoutElementBuilders_SpanText_Builder with fn as_layout_element_builders_span_builder(
  self,
) {
  LayoutElementBuilders_Span_Builder::from_jobject(self.0)
}

///|
pub extend LayoutElementBuilders_SpanText_Builder with IsLayoutElementBuilders_Span_Builder::{
  as_layout_element_builders_span_builder,
}

///|
pub impl @JavaLang.IsObject for LayoutElementBuilders_SpanText_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LayoutElementBuilders_SpanText_Builder with @JavaLang.IsObject::{
  as_object,
}

///|
let m_layout_element_builders_span_text_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$SpanText$Builder", b"build",
  b"()Landroidx/wear/protolayout/LayoutElementBuilders$SpanText;", false,
)

///|
/// Builds an instance from accumulated values.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.SpanText.Builder#build()>
pub fn LayoutElementBuilders_SpanText_Builder::build(
  self : LayoutElementBuilders_SpanText_Builder,
) -> LayoutElementBuilders_SpanText {
  let value = m_layout_element_builders_span_text_builder__build.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_SpanText::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => LayoutElementBuilders_SpanText::from_jobject(obj)
  }
}

///|
let m_layout_element_builders_span_text_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$SpanText$Builder", b"<init>",
  b"()V", false,
)

///|
/// Creates an instance of `Builder`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.SpanText.Builder#Builder()>
pub fn LayoutElementBuilders_SpanText_Builder::new() -> LayoutElementBuilders_SpanText_Builder {
  let made = m_layout_element_builders_span_text_builder__new.invoke_new_0()
  match made {
    Some(obj) => LayoutElementBuilders_SpanText_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_SpanText_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_layout_element_builders_span_text_builder__set_font_style : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$SpanText$Builder", b"setFontStyle",
  b"(Landroidx/wear/protolayout/LayoutElementBuilders$FontStyle;)Landroidx/wear/protolayout/LayoutElementBuilders$SpanText$Builder;",
  false,
)

///|
/// Sets the style of font to use (size, bold etc).
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.SpanText.Builder#setFontStyle(androidx.wear.protolayout.LayoutElementBuilders.FontStyle)>
pub fn[T : IsLayoutElementBuilders_FontStyle] LayoutElementBuilders_SpanText_Builder::set_font_style(
  self : LayoutElementBuilders_SpanText_Builder,
  font_style : T,
) -> LayoutElementBuilders_SpanText_Builder {
  let value = m_layout_element_builders_span_text_builder__set_font_style.invoke_obj_obj(
    self.0,
    font_style.as_layout_element_builders_font_style().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_SpanText_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => LayoutElementBuilders_SpanText_Builder::from_jobject(obj)
  }
}

///|
let m_layout_element_builders_span_text_builder__set_modifiers : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$SpanText$Builder", b"setModifiers",
  b"(Landroidx/wear/protolayout/ModifiersBuilders$SpanModifiers;)Landroidx/wear/protolayout/LayoutElementBuilders$SpanText$Builder;",
  false,
)

///|
/// Sets `androidx.wear.protolayout.ModifiersBuilders.Modifiers` for this element.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.SpanText.Builder#setModifiers(androidx.wear.protolayout.ModifiersBuilders.SpanModifiers)>
pub fn[T : IsModifiersBuilders_SpanModifiers] LayoutElementBuilders_SpanText_Builder::set_modifiers(
  self : LayoutElementBuilders_SpanText_Builder,
  modifiers : T,
) -> LayoutElementBuilders_SpanText_Builder {
  let value = m_layout_element_builders_span_text_builder__set_modifiers.invoke_obj_obj(
    self.0,
    modifiers.as_modifiers_builders_span_modifiers().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_SpanText_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => LayoutElementBuilders_SpanText_Builder::from_jobject(obj)
  }
}

///|
let m_layout_element_builders_span_text_builder__set_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$SpanText$Builder", b"setText",
  b"(Landroidx/wear/protolayout/TypeBuilders$StringProp;)Landroidx/wear/protolayout/LayoutElementBuilders$SpanText$Builder;",
  false,
)

///|
/// Sets the text to render.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.SpanText.Builder#setText(androidx.wear.protolayout.TypeBuilders.StringProp)>
pub fn[T : IsTypeBuilders_StringProp] LayoutElementBuilders_SpanText_Builder::set_text(
  self : LayoutElementBuilders_SpanText_Builder,
  text : T,
) -> LayoutElementBuilders_SpanText_Builder {
  let value = m_layout_element_builders_span_text_builder__set_text.invoke_obj_obj(
    self.0,
    text.as_type_builders_string_prop().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_SpanText_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => LayoutElementBuilders_SpanText_Builder::from_jobject(obj)
  }
}

///|
let m_layout_element_builders_span_text_builder__set_text_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$SpanText$Builder", b"setText",
  b"(Ljava/lang/String;)Landroidx/wear/protolayout/LayoutElementBuilders$SpanText$Builder;",
  false,
)

///|
/// Sets the text to render.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.SpanText.Builder#setText(java.lang.String)>
pub fn LayoutElementBuilders_SpanText_Builder::set_text_string(
  self : LayoutElementBuilders_SpanText_Builder,
  text : String,
) -> LayoutElementBuilders_SpanText_Builder {
  let args = m_layout_element_builders_span_text_builder__set_text_string.borrow_args(
    1,
  )
  args.set_string(0, text)
  let value = m_layout_element_builders_span_text_builder__set_text_string.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_layout_element_builders_span_text_builder__set_text_string.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_SpanText_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => LayoutElementBuilders_SpanText_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] LayoutElementBuilders_SpanText_Builder::cast(
  obj : T,
) -> LayoutElementBuilders_SpanText_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
