///|
/// Builder for `Row`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.Row.Builder>
/// java: androidx.wear.protolayout.LayoutElementBuilders$Row$Builder
pub struct LayoutElementBuilders_Row_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_Row_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_Row_Builder with fn from_jobject(
  obj,
) {
  LayoutElementBuilders_Row_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_Row_Builder with fn static_class_name() {
  Some(b"androidx/wear/protolayout/LayoutElementBuilders$Row$Builder")
}

///|
pub impl Eq for LayoutElementBuilders_Row_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LayoutElementBuilders_Row_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LayoutElementBuilders_Row_Builder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LayoutElementBuilders_Row_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LayoutElementBuilders_Row_Builder with Eq::{equal, not_equal}

///|
pub extend LayoutElementBuilders_Row_Builder with Hash::{hash_combine, hash}

///|
pub extend LayoutElementBuilders_Row_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for LayoutElementBuilders_Row_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "LayoutElementBuilders_Row_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LayoutElementBuilders_Row_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsLayoutElementBuilders_Row_Builder {
  fn as_layout_element_builders_row_builder(Self) -> LayoutElementBuilders_Row_Builder
}

///|
pub impl IsLayoutElementBuilders_Row_Builder for LayoutElementBuilders_Row_Builder with fn as_layout_element_builders_row_builder(
  self,
) {
  self
}

///|
pub extend LayoutElementBuilders_Row_Builder with IsLayoutElementBuilders_Row_Builder::{
  as_layout_element_builders_row_builder,
}

///|
pub impl IsLayoutElementBuilders_LayoutElement_Builder for LayoutElementBuilders_Row_Builder with fn as_layout_element_builders_layout_element_builder(
  self,
) {
  LayoutElementBuilders_LayoutElement_Builder::from_jobject(self.0)
}

///|
pub extend LayoutElementBuilders_Row_Builder with IsLayoutElementBuilders_LayoutElement_Builder::{
  as_layout_element_builders_layout_element_builder,
}

///|
pub impl @JavaLang.IsObject for LayoutElementBuilders_Row_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LayoutElementBuilders_Row_Builder with @JavaLang.IsObject::{
  as_object,
}

///|
let m_layout_element_builders_row_builder__add_content : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$Row$Builder", b"addContent",
  b"(Landroidx/wear/protolayout/LayoutElementBuilders$LayoutElement;)Landroidx/wear/protolayout/LayoutElementBuilders$Row$Builder;",
  false,
)

///|
/// Adds one item to the list of child elements to place inside this `Row`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.Row.Builder#addContent(androidx.wear.protolayout.LayoutElementBuilders.LayoutElement)>
pub fn[T : IsLayoutElementBuilders_LayoutElement] LayoutElementBuilders_Row_Builder::add_content(
  self : LayoutElementBuilders_Row_Builder,
  content : T,
) -> LayoutElementBuilders_Row_Builder {
  let value = m_layout_element_builders_row_builder__add_content.invoke_obj_obj(
    self.0,
    content.as_layout_element_builders_layout_element().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_Row_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => LayoutElementBuilders_Row_Builder::from_jobject(obj)
  }
}

///|
let m_layout_element_builders_row_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$Row$Builder", b"build", b"()Landroidx/wear/protolayout/LayoutElementBuilders$Row;",
  false,
)

///|
/// Builds an instance from accumulated values.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.Row.Builder#build()>
pub fn LayoutElementBuilders_Row_Builder::build(
  self : LayoutElementBuilders_Row_Builder,
) -> LayoutElementBuilders_Row {
  let value = m_layout_element_builders_row_builder__build.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_Row::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => LayoutElementBuilders_Row::from_jobject(obj)
  }
}

///|
let m_layout_element_builders_row_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$Row$Builder", b"<init>", b"()V",
  false,
)

///|
/// Creates an instance of `Builder`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.Row.Builder#Builder()>
pub fn LayoutElementBuilders_Row_Builder::new() -> LayoutElementBuilders_Row_Builder {
  let made = m_layout_element_builders_row_builder__new.invoke_new_0()
  match made {
    Some(obj) => LayoutElementBuilders_Row_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_Row_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_layout_element_builders_row_builder__set_height : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$Row$Builder", b"setHeight", b"(Landroidx/wear/protolayout/DimensionBuilders$ContainerDimension;)Landroidx/wear/protolayout/LayoutElementBuilders$Row$Builder;",
  false,
)

///|
/// Sets the height of this row.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.Row.Builder#setHeight(androidx.wear.protolayout.DimensionBuilders.ContainerDimension)>
pub fn[T : IsDimensionBuilders_ContainerDimension] LayoutElementBuilders_Row_Builder::set_height(
  self : LayoutElementBuilders_Row_Builder,
  height : T,
) -> LayoutElementBuilders_Row_Builder {
  let value = m_layout_element_builders_row_builder__set_height.invoke_obj_obj(
    self.0,
    height.as_dimension_builders_container_dimension().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_Row_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => LayoutElementBuilders_Row_Builder::from_jobject(obj)
  }
}

///|
let m_layout_element_builders_row_builder__set_modifiers : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$Row$Builder", b"setModifiers",
  b"(Landroidx/wear/protolayout/ModifiersBuilders$Modifiers;)Landroidx/wear/protolayout/LayoutElementBuilders$Row$Builder;",
  false,
)

///|
/// Sets `androidx.wear.protolayout.ModifiersBuilders.Modifiers` for this element.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.Row.Builder#setModifiers(androidx.wear.protolayout.ModifiersBuilders.Modifiers)>
pub fn[T : IsModifiersBuilders_Modifiers] LayoutElementBuilders_Row_Builder::set_modifiers(
  self : LayoutElementBuilders_Row_Builder,
  modifiers : T,
) -> LayoutElementBuilders_Row_Builder {
  let value = m_layout_element_builders_row_builder__set_modifiers.invoke_obj_obj(
    self.0,
    modifiers.as_modifiers_builders_modifiers().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_Row_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => LayoutElementBuilders_Row_Builder::from_jobject(obj)
  }
}

///|
let m_layout_element_builders_row_builder__set_vertical_alignment : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$Row$Builder", b"setVerticalAlignment",
  b"(Landroidx/wear/protolayout/LayoutElementBuilders$VerticalAlignmentProp;)Landroidx/wear/protolayout/LayoutElementBuilders$Row$Builder;",
  false,
)

///|
/// Sets the vertical alignment of elements inside this row, if they are narrower than the resulting height of the row.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.Row.Builder#setVerticalAlignment(androidx.wear.protolayout.LayoutElementBuilders.VerticalAlignmentProp)>
pub fn[T : IsLayoutElementBuilders_VerticalAlignmentProp] LayoutElementBuilders_Row_Builder::set_vertical_alignment(
  self : LayoutElementBuilders_Row_Builder,
  vertical_alignment : T,
) -> LayoutElementBuilders_Row_Builder {
  let value = m_layout_element_builders_row_builder__set_vertical_alignment.invoke_obj_obj(
    self.0,
    vertical_alignment
    .as_layout_element_builders_vertical_alignment_prop()
    .as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_Row_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => LayoutElementBuilders_Row_Builder::from_jobject(obj)
  }
}

///|
let m_layout_element_builders_row_builder__set_vertical_alignment_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$Row$Builder", b"setVerticalAlignment",
  b"(I)Landroidx/wear/protolayout/LayoutElementBuilders$Row$Builder;", false,
)

///|
/// Sets the vertical alignment of elements inside this row, if they are narrower than the resulting height of the row.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.Row.Builder#setVerticalAlignment(int)>
pub fn LayoutElementBuilders_Row_Builder::set_vertical_alignment_int(
  self : LayoutElementBuilders_Row_Builder,
  vertical_alignment : Int32,
) -> LayoutElementBuilders_Row_Builder {
  let value = m_layout_element_builders_row_builder__set_vertical_alignment_int.invoke_obj_i32(
    self.0,
    vertical_alignment,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_Row_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => LayoutElementBuilders_Row_Builder::from_jobject(obj)
  }
}

///|
let m_layout_element_builders_row_builder__set_width : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$Row$Builder", b"setWidth", b"(Landroidx/wear/protolayout/DimensionBuilders$ContainerDimension;)Landroidx/wear/protolayout/LayoutElementBuilders$Row$Builder;",
  false,
)

///|
/// Sets the width of this row.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.Row.Builder#setWidth(androidx.wear.protolayout.DimensionBuilders.ContainerDimension)>
pub fn[T : IsDimensionBuilders_ContainerDimension] LayoutElementBuilders_Row_Builder::set_width(
  self : LayoutElementBuilders_Row_Builder,
  width : T,
) -> LayoutElementBuilders_Row_Builder {
  let value = m_layout_element_builders_row_builder__set_width.invoke_obj_obj(
    self.0,
    width.as_dimension_builders_container_dimension().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_Row_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => LayoutElementBuilders_Row_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] LayoutElementBuilders_Row_Builder::cast(
  obj : T,
) -> LayoutElementBuilders_Row_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
