///|
/// Builder for `Text`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.Text.Builder>
/// java: androidx.wear.protolayout.LayoutElementBuilders$Text$Builder
pub struct LayoutElementBuilders_Text_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_Text_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_Text_Builder with fn from_jobject(
  obj,
) {
  LayoutElementBuilders_Text_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_Text_Builder with fn static_class_name() {
  Some(b"androidx/wear/protolayout/LayoutElementBuilders$Text$Builder")
}

///|
pub impl Eq for LayoutElementBuilders_Text_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LayoutElementBuilders_Text_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LayoutElementBuilders_Text_Builder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LayoutElementBuilders_Text_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LayoutElementBuilders_Text_Builder with Eq::{equal, not_equal}

///|
pub extend LayoutElementBuilders_Text_Builder with Hash::{hash_combine, hash}

///|
pub extend LayoutElementBuilders_Text_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for LayoutElementBuilders_Text_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "LayoutElementBuilders_Text_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LayoutElementBuilders_Text_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsLayoutElementBuilders_Text_Builder {
  fn as_layout_element_builders_text_builder(Self) -> LayoutElementBuilders_Text_Builder
}

///|
pub impl IsLayoutElementBuilders_Text_Builder for LayoutElementBuilders_Text_Builder with fn as_layout_element_builders_text_builder(
  self,
) {
  self
}

///|
pub extend LayoutElementBuilders_Text_Builder with IsLayoutElementBuilders_Text_Builder::{
  as_layout_element_builders_text_builder,
}

///|
pub impl IsLayoutElementBuilders_LayoutElement_Builder for LayoutElementBuilders_Text_Builder with fn as_layout_element_builders_layout_element_builder(
  self,
) {
  LayoutElementBuilders_LayoutElement_Builder::from_jobject(self.0)
}

///|
pub extend LayoutElementBuilders_Text_Builder with IsLayoutElementBuilders_LayoutElement_Builder::{
  as_layout_element_builders_layout_element_builder,
}

///|
pub impl @JavaLang.IsObject for LayoutElementBuilders_Text_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LayoutElementBuilders_Text_Builder with @JavaLang.IsObject::{
  as_object,
}

///|
let m_layout_element_builders_text_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$Text$Builder", b"build", b"()Landroidx/wear/protolayout/LayoutElementBuilders$Text;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.Text.Builder#build()>
pub fn LayoutElementBuilders_Text_Builder::build(
  self : LayoutElementBuilders_Text_Builder,
) -> LayoutElementBuilders_Text {
  let value = m_layout_element_builders_text_builder__build.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_Text::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => LayoutElementBuilders_Text::from_jobject(obj)
  }
}

///|
let m_layout_element_builders_text_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$Text$Builder", b"<init>", b"()V",
  false,
)

///|
/// Creates an instance of `Builder`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.Text.Builder#Builder()>
pub fn LayoutElementBuilders_Text_Builder::new() -> LayoutElementBuilders_Text_Builder {
  let made = m_layout_element_builders_text_builder__new.invoke_new_0()
  match made {
    Some(obj) => LayoutElementBuilders_Text_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_Text_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_layout_element_builders_text_builder__set_font_style : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$Text$Builder", b"setFontStyle",
  b"(Landroidx/wear/protolayout/LayoutElementBuilders$FontStyle;)Landroidx/wear/protolayout/LayoutElementBuilders$Text$Builder;",
  false,
)

///|
/// Sets the style of font to use (size, bold etc).
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.Text.Builder#setFontStyle(androidx.wear.protolayout.LayoutElementBuilders.FontStyle)>
pub fn[T : IsLayoutElementBuilders_FontStyle] LayoutElementBuilders_Text_Builder::set_font_style(
  self : LayoutElementBuilders_Text_Builder,
  font_style : T,
) -> LayoutElementBuilders_Text_Builder {
  let value = m_layout_element_builders_text_builder__set_font_style.invoke_obj_obj(
    self.0,
    font_style.as_layout_element_builders_font_style().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_Text_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => LayoutElementBuilders_Text_Builder::from_jobject(obj)
  }
}

///|
let m_layout_element_builders_text_builder__set_layout_constraints_for_dynamic_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$Text$Builder", b"setLayoutConstraintsForDynamicText",
  b"(Landroidx/wear/protolayout/TypeBuilders$StringLayoutConstraint;)Landroidx/wear/protolayout/LayoutElementBuilders$Text$Builder;",
  false,
)

///|
/// Sets the bounding constraints for the layout affected by the dynamic value from `#setText(StringProp)`}.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.Text.Builder#setLayoutConstraintsForDynamicText(androidx.wear.protolayout.TypeBuilders.StringLayoutConstraint)>
pub fn[T : IsTypeBuilders_StringLayoutConstraint] LayoutElementBuilders_Text_Builder::set_layout_constraints_for_dynamic_text(
  self : LayoutElementBuilders_Text_Builder,
  string_layout_constraint : T,
) -> LayoutElementBuilders_Text_Builder {
  let value = m_layout_element_builders_text_builder__set_layout_constraints_for_dynamic_text.invoke_obj_obj(
    self.0,
    string_layout_constraint
    .as_type_builders_string_layout_constraint()
    .as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_Text_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => LayoutElementBuilders_Text_Builder::from_jobject(obj)
  }
}

///|
let m_layout_element_builders_text_builder__set_line_height : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$Text$Builder", b"setLineHeight",
  b"(Landroidx/wear/protolayout/DimensionBuilders$SpProp;)Landroidx/wear/protolayout/LayoutElementBuilders$Text$Builder;",
  false,
)

///|
/// Sets the explicit height between lines of text.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.Text.Builder#setLineHeight(androidx.wear.protolayout.DimensionBuilders.SpProp)>
pub fn[T : IsDimensionBuilders_SpProp] LayoutElementBuilders_Text_Builder::set_line_height(
  self : LayoutElementBuilders_Text_Builder,
  line_height : T,
) -> LayoutElementBuilders_Text_Builder {
  let value = m_layout_element_builders_text_builder__set_line_height.invoke_obj_obj(
    self.0,
    line_height.as_dimension_builders_sp_prop().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_Text_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => LayoutElementBuilders_Text_Builder::from_jobject(obj)
  }
}

///|
let m_layout_element_builders_text_builder__set_marquee_iterations : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$Text$Builder", b"setMarqueeIterations",
  b"(I)Landroidx/wear/protolayout/LayoutElementBuilders$Text$Builder;", false,
)

///|
/// Sets the number of times to repeat the Marquee animation.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.Text.Builder#setMarqueeIterations(int)>
pub fn LayoutElementBuilders_Text_Builder::set_marquee_iterations(
  self : LayoutElementBuilders_Text_Builder,
  marquee_iterations : Int32,
) -> LayoutElementBuilders_Text_Builder {
  let value = m_layout_element_builders_text_builder__set_marquee_iterations.invoke_obj_i32(
    self.0,
    marquee_iterations,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_Text_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => LayoutElementBuilders_Text_Builder::from_jobject(obj)
  }
}

///|
let m_layout_element_builders_text_builder__set_max_lines : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$Text$Builder", b"setMaxLines",
  b"(Landroidx/wear/protolayout/TypeBuilders$Int32Prop;)Landroidx/wear/protolayout/LayoutElementBuilders$Text$Builder;",
  false,
)

///|
/// Sets the maximum number of lines that can be represented by the `Text` element.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.Text.Builder#setMaxLines(androidx.wear.protolayout.TypeBuilders.Int32Prop)>
pub fn[T : IsTypeBuilders_Int32Prop] LayoutElementBuilders_Text_Builder::set_max_lines(
  self : LayoutElementBuilders_Text_Builder,
  max_lines : T,
) -> LayoutElementBuilders_Text_Builder {
  let value = m_layout_element_builders_text_builder__set_max_lines.invoke_obj_obj(
    self.0,
    max_lines.as_type_builders_int32prop().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_Text_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => LayoutElementBuilders_Text_Builder::from_jobject(obj)
  }
}

///|
let m_layout_element_builders_text_builder__set_max_lines_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$Text$Builder", b"setMaxLines",
  b"(I)Landroidx/wear/protolayout/LayoutElementBuilders$Text$Builder;", false,
)

///|
/// Sets the maximum number of lines that can be represented by the `Text` element.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.Text.Builder#setMaxLines(int)>
pub fn LayoutElementBuilders_Text_Builder::set_max_lines_int(
  self : LayoutElementBuilders_Text_Builder,
  max_lines : Int32,
) -> LayoutElementBuilders_Text_Builder {
  let value = m_layout_element_builders_text_builder__set_max_lines_int.invoke_obj_i32(
    self.0,
    max_lines,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_Text_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => LayoutElementBuilders_Text_Builder::from_jobject(obj)
  }
}

///|
let m_layout_element_builders_text_builder__set_modifiers : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$Text$Builder", b"setModifiers",
  b"(Landroidx/wear/protolayout/ModifiersBuilders$Modifiers;)Landroidx/wear/protolayout/LayoutElementBuilders$Text$Builder;",
  false,
)

///|
/// Sets `androidx.wear.protolayout.ModifiersBuilders.Modifiers` for this element.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.Text.Builder#setModifiers(androidx.wear.protolayout.ModifiersBuilders.Modifiers)>
pub fn[T : IsModifiersBuilders_Modifiers] LayoutElementBuilders_Text_Builder::set_modifiers(
  self : LayoutElementBuilders_Text_Builder,
  modifiers : T,
) -> LayoutElementBuilders_Text_Builder {
  let value = m_layout_element_builders_text_builder__set_modifiers.invoke_obj_obj(
    self.0,
    modifiers.as_modifiers_builders_modifiers().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_Text_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => LayoutElementBuilders_Text_Builder::from_jobject(obj)
  }
}

///|
let m_layout_element_builders_text_builder__set_multiline_alignment : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$Text$Builder", b"setMultilineAlignment",
  b"(Landroidx/wear/protolayout/LayoutElementBuilders$TextAlignmentProp;)Landroidx/wear/protolayout/LayoutElementBuilders$Text$Builder;",
  false,
)

///|
/// Sets alignment of the text within its bounds.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.Text.Builder#setMultilineAlignment(androidx.wear.protolayout.LayoutElementBuilders.TextAlignmentProp)>
pub fn[T : IsLayoutElementBuilders_TextAlignmentProp] LayoutElementBuilders_Text_Builder::set_multiline_alignment(
  self : LayoutElementBuilders_Text_Builder,
  multiline_alignment : T,
) -> LayoutElementBuilders_Text_Builder {
  let value = m_layout_element_builders_text_builder__set_multiline_alignment.invoke_obj_obj(
    self.0,
    multiline_alignment
    .as_layout_element_builders_text_alignment_prop()
    .as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_Text_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => LayoutElementBuilders_Text_Builder::from_jobject(obj)
  }
}

///|
let m_layout_element_builders_text_builder__set_multiline_alignment_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$Text$Builder", b"setMultilineAlignment",
  b"(I)Landroidx/wear/protolayout/LayoutElementBuilders$Text$Builder;", false,
)

///|
/// Sets alignment of the text within its bounds.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.Text.Builder#setMultilineAlignment(int)>
pub fn LayoutElementBuilders_Text_Builder::set_multiline_alignment_int(
  self : LayoutElementBuilders_Text_Builder,
  multiline_alignment : Int32,
) -> LayoutElementBuilders_Text_Builder {
  let value = m_layout_element_builders_text_builder__set_multiline_alignment_int.invoke_obj_i32(
    self.0,
    multiline_alignment,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_Text_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => LayoutElementBuilders_Text_Builder::from_jobject(obj)
  }
}

///|
let m_layout_element_builders_text_builder__set_overflow : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$Text$Builder", b"setOverflow",
  b"(Landroidx/wear/protolayout/LayoutElementBuilders$TextOverflowProp;)Landroidx/wear/protolayout/LayoutElementBuilders$Text$Builder;",
  false,
)

///|
/// Sets how to handle text which overflows the bound of the `Text` element.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.Text.Builder#setOverflow(androidx.wear.protolayout.LayoutElementBuilders.TextOverflowProp)>
pub fn[T : IsLayoutElementBuilders_TextOverflowProp] LayoutElementBuilders_Text_Builder::set_overflow(
  self : LayoutElementBuilders_Text_Builder,
  overflow : T,
) -> LayoutElementBuilders_Text_Builder {
  let value = m_layout_element_builders_text_builder__set_overflow.invoke_obj_obj(
    self.0,
    overflow.as_layout_element_builders_text_overflow_prop().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_Text_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => LayoutElementBuilders_Text_Builder::from_jobject(obj)
  }
}

///|
let m_layout_element_builders_text_builder__set_overflow_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$Text$Builder", b"setOverflow",
  b"(I)Landroidx/wear/protolayout/LayoutElementBuilders$Text$Builder;", false,
)

///|
/// Sets how to handle text which overflows the bound of the `Text` element.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.Text.Builder#setOverflow(int)>
pub fn LayoutElementBuilders_Text_Builder::set_overflow_int(
  self : LayoutElementBuilders_Text_Builder,
  overflow : Int32,
) -> LayoutElementBuilders_Text_Builder {
  let value = m_layout_element_builders_text_builder__set_overflow_int.invoke_obj_i32(
    self.0,
    overflow,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_Text_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => LayoutElementBuilders_Text_Builder::from_jobject(obj)
  }
}

///|
let m_layout_element_builders_text_builder__set_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$Text$Builder", b"setText", b"(Landroidx/wear/protolayout/TypeBuilders$StringProp;)Landroidx/wear/protolayout/LayoutElementBuilders$Text$Builder;",
  false,
)

///|
/// Sets the text to render.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.Text.Builder#setText(androidx.wear.protolayout.TypeBuilders.StringProp)>
pub fn[T : IsTypeBuilders_StringProp] LayoutElementBuilders_Text_Builder::set_text(
  self : LayoutElementBuilders_Text_Builder,
  text : T,
) -> LayoutElementBuilders_Text_Builder {
  let value = m_layout_element_builders_text_builder__set_text.invoke_obj_obj(
    self.0,
    text.as_type_builders_string_prop().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_Text_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => LayoutElementBuilders_Text_Builder::from_jobject(obj)
  }
}

///|
let m_layout_element_builders_text_builder__set_text_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$Text$Builder", b"setText", b"(Ljava/lang/String;)Landroidx/wear/protolayout/LayoutElementBuilders$Text$Builder;",
  false,
)

///|
/// Sets the static text to render.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.Text.Builder#setText(java.lang.String)>
pub fn LayoutElementBuilders_Text_Builder::set_text_string(
  self : LayoutElementBuilders_Text_Builder,
  text : String,
) -> LayoutElementBuilders_Text_Builder {
  let args = m_layout_element_builders_text_builder__set_text_string.borrow_args(
    1,
  )
  args.set_string(0, text)
  let value = m_layout_element_builders_text_builder__set_text_string.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_layout_element_builders_text_builder__set_text_string.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_Text_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => LayoutElementBuilders_Text_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] LayoutElementBuilders_Text_Builder::cast(
  obj : T,
) -> LayoutElementBuilders_Text_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
