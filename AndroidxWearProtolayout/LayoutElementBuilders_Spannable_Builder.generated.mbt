///|
/// Builder for `Spannable`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.Spannable.Builder>
/// java: androidx.wear.protolayout.LayoutElementBuilders$Spannable$Builder
pub struct LayoutElementBuilders_Spannable_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_Spannable_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_Spannable_Builder with fn from_jobject(
  obj,
) {
  LayoutElementBuilders_Spannable_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_Spannable_Builder with fn static_class_name() {
  Some(b"androidx/wear/protolayout/LayoutElementBuilders$Spannable$Builder")
}

///|
pub impl Eq for LayoutElementBuilders_Spannable_Builder with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for LayoutElementBuilders_Spannable_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LayoutElementBuilders_Spannable_Builder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LayoutElementBuilders_Spannable_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LayoutElementBuilders_Spannable_Builder with Eq::{equal, not_equal}

///|
pub extend LayoutElementBuilders_Spannable_Builder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend LayoutElementBuilders_Spannable_Builder with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for LayoutElementBuilders_Spannable_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "LayoutElementBuilders_Spannable_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LayoutElementBuilders_Spannable_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsLayoutElementBuilders_Spannable_Builder {
  fn as_layout_element_builders_spannable_builder(Self) -> LayoutElementBuilders_Spannable_Builder
}

///|
pub impl IsLayoutElementBuilders_Spannable_Builder for LayoutElementBuilders_Spannable_Builder with fn as_layout_element_builders_spannable_builder(
  self,
) {
  self
}

///|
pub extend LayoutElementBuilders_Spannable_Builder with IsLayoutElementBuilders_Spannable_Builder::{
  as_layout_element_builders_spannable_builder,
}

///|
pub impl IsLayoutElementBuilders_LayoutElement_Builder for LayoutElementBuilders_Spannable_Builder with fn as_layout_element_builders_layout_element_builder(
  self,
) {
  LayoutElementBuilders_LayoutElement_Builder::from_jobject(self.0)
}

///|
pub extend LayoutElementBuilders_Spannable_Builder with IsLayoutElementBuilders_LayoutElement_Builder::{
  as_layout_element_builders_layout_element_builder,
}

///|
pub impl @JavaLang.IsObject for LayoutElementBuilders_Spannable_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LayoutElementBuilders_Spannable_Builder with @JavaLang.IsObject::{
  as_object,
}

///|
let m_layout_element_builders_spannable_builder__add_span : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$Spannable$Builder", b"addSpan",
  b"(Landroidx/wear/protolayout/LayoutElementBuilders$Span;)Landroidx/wear/protolayout/LayoutElementBuilders$Spannable$Builder;",
  false,
)

///|
/// Adds one item to the `Span` elements that form this `Spannable`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.Spannable.Builder#addSpan(androidx.wear.protolayout.LayoutElementBuilders.Span)>
pub fn[T : IsLayoutElementBuilders_Span] LayoutElementBuilders_Spannable_Builder::add_span(
  self : LayoutElementBuilders_Spannable_Builder,
  span : T,
) -> LayoutElementBuilders_Spannable_Builder {
  let value = m_layout_element_builders_spannable_builder__add_span.invoke_obj_obj(
    self.0,
    span.as_layout_element_builders_span().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_Spannable_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => LayoutElementBuilders_Spannable_Builder::from_jobject(obj)
  }
}

///|
let m_layout_element_builders_spannable_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$Spannable$Builder", b"build",
  b"()Landroidx/wear/protolayout/LayoutElementBuilders$Spannable;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.Spannable.Builder#build()>
pub fn LayoutElementBuilders_Spannable_Builder::build(
  self : LayoutElementBuilders_Spannable_Builder,
) -> LayoutElementBuilders_Spannable {
  let value = m_layout_element_builders_spannable_builder__build.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_Spannable::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => LayoutElementBuilders_Spannable::from_jobject(obj)
  }
}

///|
let m_layout_element_builders_spannable_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$Spannable$Builder", b"<init>",
  b"()V", false,
)

///|
/// Creates an instance of `Builder`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.Spannable.Builder#Builder()>
pub fn LayoutElementBuilders_Spannable_Builder::new() -> LayoutElementBuilders_Spannable_Builder {
  let made = m_layout_element_builders_spannable_builder__new.invoke_new_0()
  match made {
    Some(obj) => LayoutElementBuilders_Spannable_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_Spannable_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_layout_element_builders_spannable_builder__set_line_height : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$Spannable$Builder", b"setLineHeight",
  b"(Landroidx/wear/protolayout/DimensionBuilders$SpProp;)Landroidx/wear/protolayout/LayoutElementBuilders$Spannable$Builder;",
  false,
)

///|
/// Sets the explicit height between lines of text.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.Spannable.Builder#setLineHeight(androidx.wear.protolayout.DimensionBuilders.SpProp)>
pub fn[T : IsDimensionBuilders_SpProp] LayoutElementBuilders_Spannable_Builder::set_line_height(
  self : LayoutElementBuilders_Spannable_Builder,
  line_height : T,
) -> LayoutElementBuilders_Spannable_Builder {
  let value = m_layout_element_builders_spannable_builder__set_line_height.invoke_obj_obj(
    self.0,
    line_height.as_dimension_builders_sp_prop().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_Spannable_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => LayoutElementBuilders_Spannable_Builder::from_jobject(obj)
  }
}

///|
let m_layout_element_builders_spannable_builder__set_marquee_iterations : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$Spannable$Builder", b"setMarqueeIterations",
  b"(I)Landroidx/wear/protolayout/LayoutElementBuilders$Spannable$Builder;", false,
)

///|
/// Sets the number of times to repeat the Marquee animation.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.Spannable.Builder#setMarqueeIterations(int)>
pub fn LayoutElementBuilders_Spannable_Builder::set_marquee_iterations(
  self : LayoutElementBuilders_Spannable_Builder,
  marquee_iterations : Int32,
) -> LayoutElementBuilders_Spannable_Builder {
  let value = m_layout_element_builders_spannable_builder__set_marquee_iterations.invoke_obj_i32(
    self.0,
    marquee_iterations,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_Spannable_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => LayoutElementBuilders_Spannable_Builder::from_jobject(obj)
  }
}

///|
let m_layout_element_builders_spannable_builder__set_max_lines : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$Spannable$Builder", b"setMaxLines",
  b"(Landroidx/wear/protolayout/TypeBuilders$Int32Prop;)Landroidx/wear/protolayout/LayoutElementBuilders$Spannable$Builder;",
  false,
)

///|
/// Sets the maximum number of lines that can be represented by the `Spannable` element.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.Spannable.Builder#setMaxLines(androidx.wear.protolayout.TypeBuilders.Int32Prop)>
pub fn[T : IsTypeBuilders_Int32Prop] LayoutElementBuilders_Spannable_Builder::set_max_lines(
  self : LayoutElementBuilders_Spannable_Builder,
  max_lines : T,
) -> LayoutElementBuilders_Spannable_Builder {
  let value = m_layout_element_builders_spannable_builder__set_max_lines.invoke_obj_obj(
    self.0,
    max_lines.as_type_builders_int32prop().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_Spannable_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => LayoutElementBuilders_Spannable_Builder::from_jobject(obj)
  }
}

///|
let m_layout_element_builders_spannable_builder__set_max_lines_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$Spannable$Builder", b"setMaxLines",
  b"(I)Landroidx/wear/protolayout/LayoutElementBuilders$Spannable$Builder;", false,
)

///|
/// Sets the maximum number of lines that can be represented by the `Spannable` element.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.Spannable.Builder#setMaxLines(int)>
pub fn LayoutElementBuilders_Spannable_Builder::set_max_lines_int(
  self : LayoutElementBuilders_Spannable_Builder,
  max_lines : Int32,
) -> LayoutElementBuilders_Spannable_Builder {
  let value = m_layout_element_builders_spannable_builder__set_max_lines_int.invoke_obj_i32(
    self.0,
    max_lines,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_Spannable_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => LayoutElementBuilders_Spannable_Builder::from_jobject(obj)
  }
}

///|
let m_layout_element_builders_spannable_builder__set_modifiers : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$Spannable$Builder", b"setModifiers",
  b"(Landroidx/wear/protolayout/ModifiersBuilders$Modifiers;)Landroidx/wear/protolayout/LayoutElementBuilders$Spannable$Builder;",
  false,
)

///|
/// Sets `androidx.wear.protolayout.ModifiersBuilders.Modifiers` for this element.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.Spannable.Builder#setModifiers(androidx.wear.protolayout.ModifiersBuilders.Modifiers)>
pub fn[T : IsModifiersBuilders_Modifiers] LayoutElementBuilders_Spannable_Builder::set_modifiers(
  self : LayoutElementBuilders_Spannable_Builder,
  modifiers : T,
) -> LayoutElementBuilders_Spannable_Builder {
  let value = m_layout_element_builders_spannable_builder__set_modifiers.invoke_obj_obj(
    self.0,
    modifiers.as_modifiers_builders_modifiers().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_Spannable_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => LayoutElementBuilders_Spannable_Builder::from_jobject(obj)
  }
}

///|
let m_layout_element_builders_spannable_builder__set_multiline_alignment : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$Spannable$Builder", b"setMultilineAlignment",
  b"(Landroidx/wear/protolayout/LayoutElementBuilders$HorizontalAlignmentProp;)Landroidx/wear/protolayout/LayoutElementBuilders$Spannable$Builder;",
  false,
)

///|
/// Sets alignment of the `Spannable` content within its bounds.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.Spannable.Builder#setMultilineAlignment(androidx.wear.protolayout.LayoutElementBuilders.HorizontalAlignmentProp)>
pub fn[T : IsLayoutElementBuilders_HorizontalAlignmentProp] LayoutElementBuilders_Spannable_Builder::set_multiline_alignment(
  self : LayoutElementBuilders_Spannable_Builder,
  multiline_alignment : T,
) -> LayoutElementBuilders_Spannable_Builder {
  let value = m_layout_element_builders_spannable_builder__set_multiline_alignment.invoke_obj_obj(
    self.0,
    multiline_alignment
    .as_layout_element_builders_horizontal_alignment_prop()
    .as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_Spannable_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => LayoutElementBuilders_Spannable_Builder::from_jobject(obj)
  }
}

///|
let m_layout_element_builders_spannable_builder__set_multiline_alignment_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$Spannable$Builder", b"setMultilineAlignment",
  b"(I)Landroidx/wear/protolayout/LayoutElementBuilders$Spannable$Builder;", false,
)

///|
/// Sets alignment of the `Spannable` content within its bounds.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.Spannable.Builder#setMultilineAlignment(int)>
pub fn LayoutElementBuilders_Spannable_Builder::set_multiline_alignment_int(
  self : LayoutElementBuilders_Spannable_Builder,
  multiline_alignment : Int32,
) -> LayoutElementBuilders_Spannable_Builder {
  let value = m_layout_element_builders_spannable_builder__set_multiline_alignment_int.invoke_obj_i32(
    self.0,
    multiline_alignment,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_Spannable_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => LayoutElementBuilders_Spannable_Builder::from_jobject(obj)
  }
}

///|
let m_layout_element_builders_spannable_builder__set_overflow : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$Spannable$Builder", b"setOverflow",
  b"(Landroidx/wear/protolayout/LayoutElementBuilders$TextOverflowProp;)Landroidx/wear/protolayout/LayoutElementBuilders$Spannable$Builder;",
  false,
)

///|
/// Sets how to handle content which overflows the bound of the `Spannable` element.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.Spannable.Builder#setOverflow(androidx.wear.protolayout.LayoutElementBuilders.TextOverflowProp)>
pub fn[T : IsLayoutElementBuilders_TextOverflowProp] LayoutElementBuilders_Spannable_Builder::set_overflow(
  self : LayoutElementBuilders_Spannable_Builder,
  overflow : T,
) -> LayoutElementBuilders_Spannable_Builder {
  let value = m_layout_element_builders_spannable_builder__set_overflow.invoke_obj_obj(
    self.0,
    overflow.as_layout_element_builders_text_overflow_prop().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_Spannable_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => LayoutElementBuilders_Spannable_Builder::from_jobject(obj)
  }
}

///|
let m_layout_element_builders_spannable_builder__set_overflow_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$Spannable$Builder", b"setOverflow",
  b"(I)Landroidx/wear/protolayout/LayoutElementBuilders$Spannable$Builder;", false,
)

///|
/// Sets how to handle content which overflows the bound of the `Spannable` element.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.Spannable.Builder#setOverflow(int)>
pub fn LayoutElementBuilders_Spannable_Builder::set_overflow_int(
  self : LayoutElementBuilders_Spannable_Builder,
  overflow : Int32,
) -> LayoutElementBuilders_Spannable_Builder {
  let value = m_layout_element_builders_spannable_builder__set_overflow_int.invoke_obj_i32(
    self.0,
    overflow,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_Spannable_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => LayoutElementBuilders_Spannable_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] LayoutElementBuilders_Spannable_Builder::cast(
  obj : T,
) -> LayoutElementBuilders_Spannable_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
