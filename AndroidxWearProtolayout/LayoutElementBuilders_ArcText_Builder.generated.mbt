///|
/// Builder for `ArcText`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.ArcText.Builder>
/// java: androidx.wear.protolayout.LayoutElementBuilders$ArcText$Builder
pub struct LayoutElementBuilders_ArcText_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_ArcText_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_ArcText_Builder with fn from_jobject(
  obj,
) {
  LayoutElementBuilders_ArcText_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_ArcText_Builder with fn static_class_name() {
  Some(b"androidx/wear/protolayout/LayoutElementBuilders$ArcText$Builder")
}

///|
pub impl Eq for LayoutElementBuilders_ArcText_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LayoutElementBuilders_ArcText_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LayoutElementBuilders_ArcText_Builder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LayoutElementBuilders_ArcText_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LayoutElementBuilders_ArcText_Builder with Eq::{equal, not_equal}

///|
pub extend LayoutElementBuilders_ArcText_Builder with Hash::{hash_combine, hash}

///|
pub extend LayoutElementBuilders_ArcText_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for LayoutElementBuilders_ArcText_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "LayoutElementBuilders_ArcText_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LayoutElementBuilders_ArcText_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsLayoutElementBuilders_ArcText_Builder {
  fn as_layout_element_builders_arc_text_builder(Self) -> LayoutElementBuilders_ArcText_Builder
}

///|
pub impl IsLayoutElementBuilders_ArcText_Builder for LayoutElementBuilders_ArcText_Builder with fn as_layout_element_builders_arc_text_builder(
  self,
) {
  self
}

///|
pub extend LayoutElementBuilders_ArcText_Builder with IsLayoutElementBuilders_ArcText_Builder::{
  as_layout_element_builders_arc_text_builder,
}

///|
pub impl IsLayoutElementBuilders_ArcLayoutElement_Builder for LayoutElementBuilders_ArcText_Builder with fn as_layout_element_builders_arc_layout_element_builder(
  self,
) {
  LayoutElementBuilders_ArcLayoutElement_Builder::from_jobject(self.0)
}

///|
pub extend LayoutElementBuilders_ArcText_Builder with IsLayoutElementBuilders_ArcLayoutElement_Builder::{
  as_layout_element_builders_arc_layout_element_builder,
}

///|
pub impl @JavaLang.IsObject for LayoutElementBuilders_ArcText_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LayoutElementBuilders_ArcText_Builder with @JavaLang.IsObject::{
  as_object,
}

///|
let m_layout_element_builders_arc_text_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$ArcText$Builder", b"build", b"()Landroidx/wear/protolayout/LayoutElementBuilders$ArcText;",
  false,
)

///|
/// Builds an instance from accumulated values.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.ArcText.Builder#build()>
pub fn LayoutElementBuilders_ArcText_Builder::build(
  self : LayoutElementBuilders_ArcText_Builder,
) -> LayoutElementBuilders_ArcText {
  let value = m_layout_element_builders_arc_text_builder__build.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_ArcText::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => LayoutElementBuilders_ArcText::from_jobject(obj)
  }
}

///|
let m_layout_element_builders_arc_text_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$ArcText$Builder", b"<init>",
  b"()V", false,
)

///|
/// Creates an instance of `Builder`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.ArcText.Builder#Builder()>
pub fn LayoutElementBuilders_ArcText_Builder::new() -> LayoutElementBuilders_ArcText_Builder {
  let made = m_layout_element_builders_arc_text_builder__new.invoke_new_0()
  match made {
    Some(obj) => LayoutElementBuilders_ArcText_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_ArcText_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_layout_element_builders_arc_text_builder__set_arc_direction : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$ArcText$Builder", b"setArcDirection",
  b"(Landroidx/wear/protolayout/LayoutElementBuilders$ArcDirectionProp;)Landroidx/wear/protolayout/LayoutElementBuilders$ArcText$Builder;",
  false,
)

///|
/// Sets the direction in which this text is drawn.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.ArcText.Builder#setArcDirection(androidx.wear.protolayout.LayoutElementBuilders.ArcDirectionProp)>
pub fn[T : IsLayoutElementBuilders_ArcDirectionProp] LayoutElementBuilders_ArcText_Builder::set_arc_direction(
  self : LayoutElementBuilders_ArcText_Builder,
  arc_direction : T,
) -> LayoutElementBuilders_ArcText_Builder {
  let value = m_layout_element_builders_arc_text_builder__set_arc_direction.invoke_obj_obj(
    self.0,
    arc_direction.as_layout_element_builders_arc_direction_prop().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_ArcText_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => LayoutElementBuilders_ArcText_Builder::from_jobject(obj)
  }
}

///|
let m_layout_element_builders_arc_text_builder__set_arc_direction_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$ArcText$Builder", b"setArcDirection",
  b"(I)Landroidx/wear/protolayout/LayoutElementBuilders$ArcText$Builder;", false,
)

///|
/// Sets the direction in which this text is drawn.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.ArcText.Builder#setArcDirection(int)>
pub fn LayoutElementBuilders_ArcText_Builder::set_arc_direction_int(
  self : LayoutElementBuilders_ArcText_Builder,
  arc_direction : Int32,
) -> LayoutElementBuilders_ArcText_Builder {
  let value = m_layout_element_builders_arc_text_builder__set_arc_direction_int.invoke_obj_i32(
    self.0,
    arc_direction,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_ArcText_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => LayoutElementBuilders_ArcText_Builder::from_jobject(obj)
  }
}

///|
let m_layout_element_builders_arc_text_builder__set_font_style : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$ArcText$Builder", b"setFontStyle",
  b"(Landroidx/wear/protolayout/LayoutElementBuilders$FontStyle;)Landroidx/wear/protolayout/LayoutElementBuilders$ArcText$Builder;",
  false,
)

///|
/// Sets the style of font to use (size, bold etc).
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.ArcText.Builder#setFontStyle(androidx.wear.protolayout.LayoutElementBuilders.FontStyle)>
pub fn[T : IsLayoutElementBuilders_FontStyle] LayoutElementBuilders_ArcText_Builder::set_font_style(
  self : LayoutElementBuilders_ArcText_Builder,
  font_style : T,
) -> LayoutElementBuilders_ArcText_Builder {
  let value = m_layout_element_builders_arc_text_builder__set_font_style.invoke_obj_obj(
    self.0,
    font_style.as_layout_element_builders_font_style().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_ArcText_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => LayoutElementBuilders_ArcText_Builder::from_jobject(obj)
  }
}

///|
let m_layout_element_builders_arc_text_builder__set_modifiers : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$ArcText$Builder", b"setModifiers",
  b"(Landroidx/wear/protolayout/ModifiersBuilders$ArcModifiers;)Landroidx/wear/protolayout/LayoutElementBuilders$ArcText$Builder;",
  false,
)

///|
/// Sets `androidx.wear.protolayout.ModifiersBuilders.Modifiers` for this element.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.ArcText.Builder#setModifiers(androidx.wear.protolayout.ModifiersBuilders.ArcModifiers)>
pub fn[T : IsModifiersBuilders_ArcModifiers] LayoutElementBuilders_ArcText_Builder::set_modifiers(
  self : LayoutElementBuilders_ArcText_Builder,
  modifiers : T,
) -> LayoutElementBuilders_ArcText_Builder {
  let value = m_layout_element_builders_arc_text_builder__set_modifiers.invoke_obj_obj(
    self.0,
    modifiers.as_modifiers_builders_arc_modifiers().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_ArcText_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => LayoutElementBuilders_ArcText_Builder::from_jobject(obj)
  }
}

///|
let m_layout_element_builders_arc_text_builder__set_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$ArcText$Builder", b"setText",
  b"(Landroidx/wear/protolayout/TypeBuilders$StringProp;)Landroidx/wear/protolayout/LayoutElementBuilders$ArcText$Builder;",
  false,
)

///|
/// Sets the text to render.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.ArcText.Builder#setText(androidx.wear.protolayout.TypeBuilders.StringProp)>
pub fn[T : IsTypeBuilders_StringProp] LayoutElementBuilders_ArcText_Builder::set_text(
  self : LayoutElementBuilders_ArcText_Builder,
  text : T,
) -> LayoutElementBuilders_ArcText_Builder {
  let value = m_layout_element_builders_arc_text_builder__set_text.invoke_obj_obj(
    self.0,
    text.as_type_builders_string_prop().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_ArcText_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => LayoutElementBuilders_ArcText_Builder::from_jobject(obj)
  }
}

///|
let m_layout_element_builders_arc_text_builder__set_text_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$ArcText$Builder", b"setText",
  b"(Ljava/lang/String;)Landroidx/wear/protolayout/LayoutElementBuilders$ArcText$Builder;",
  false,
)

///|
/// Sets the text to render.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.ArcText.Builder#setText(java.lang.String)>
pub fn LayoutElementBuilders_ArcText_Builder::set_text_string(
  self : LayoutElementBuilders_ArcText_Builder,
  text : String,
) -> LayoutElementBuilders_ArcText_Builder {
  let args = m_layout_element_builders_arc_text_builder__set_text_string.borrow_args(
    1,
  )
  args.set_string(0, text)
  let value = m_layout_element_builders_arc_text_builder__set_text_string.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_layout_element_builders_arc_text_builder__set_text_string.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_ArcText_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => LayoutElementBuilders_ArcText_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] LayoutElementBuilders_ArcText_Builder::cast(
  obj : T,
) -> LayoutElementBuilders_ArcText_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
