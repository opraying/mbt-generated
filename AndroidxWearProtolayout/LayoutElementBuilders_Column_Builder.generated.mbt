///|
/// Builder for `Column`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.Column.Builder>
/// java: androidx.wear.protolayout.LayoutElementBuilders$Column$Builder
pub struct LayoutElementBuilders_Column_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_Column_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_Column_Builder with fn from_jobject(
  obj,
) {
  LayoutElementBuilders_Column_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_Column_Builder with fn static_class_name() {
  Some(b"androidx/wear/protolayout/LayoutElementBuilders$Column$Builder")
}

///|
pub impl Eq for LayoutElementBuilders_Column_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LayoutElementBuilders_Column_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LayoutElementBuilders_Column_Builder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LayoutElementBuilders_Column_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LayoutElementBuilders_Column_Builder with Eq::{equal, not_equal}

///|
pub extend LayoutElementBuilders_Column_Builder with Hash::{hash_combine, hash}

///|
pub extend LayoutElementBuilders_Column_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for LayoutElementBuilders_Column_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "LayoutElementBuilders_Column_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LayoutElementBuilders_Column_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsLayoutElementBuilders_Column_Builder {
  fn as_layout_element_builders_column_builder(Self) -> LayoutElementBuilders_Column_Builder
}

///|
pub impl IsLayoutElementBuilders_Column_Builder for LayoutElementBuilders_Column_Builder with fn as_layout_element_builders_column_builder(
  self,
) {
  self
}

///|
pub extend LayoutElementBuilders_Column_Builder with IsLayoutElementBuilders_Column_Builder::{
  as_layout_element_builders_column_builder,
}

///|
pub impl IsLayoutElementBuilders_LayoutElement_Builder for LayoutElementBuilders_Column_Builder with fn as_layout_element_builders_layout_element_builder(
  self,
) {
  LayoutElementBuilders_LayoutElement_Builder::from_jobject(self.0)
}

///|
pub extend LayoutElementBuilders_Column_Builder with IsLayoutElementBuilders_LayoutElement_Builder::{
  as_layout_element_builders_layout_element_builder,
}

///|
pub impl @JavaLang.IsObject for LayoutElementBuilders_Column_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LayoutElementBuilders_Column_Builder with @JavaLang.IsObject::{
  as_object,
}

///|
let m_layout_element_builders_column_builder__add_content : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$Column$Builder", b"addContent",
  b"(Landroidx/wear/protolayout/LayoutElementBuilders$LayoutElement;)Landroidx/wear/protolayout/LayoutElementBuilders$Column$Builder;",
  false,
)

///|
/// Adds one item to the list of child elements to place inside this `Column`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.Column.Builder#addContent(androidx.wear.protolayout.LayoutElementBuilders.LayoutElement)>
pub fn[T : IsLayoutElementBuilders_LayoutElement] LayoutElementBuilders_Column_Builder::add_content(
  self : LayoutElementBuilders_Column_Builder,
  content : T,
) -> LayoutElementBuilders_Column_Builder {
  let value = m_layout_element_builders_column_builder__add_content.invoke_obj_obj(
    self.0,
    content.as_layout_element_builders_layout_element().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_Column_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => LayoutElementBuilders_Column_Builder::from_jobject(obj)
  }
}

///|
let m_layout_element_builders_column_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$Column$Builder", b"build", b"()Landroidx/wear/protolayout/LayoutElementBuilders$Column;",
  false,
)

///|
/// Builds an instance from accumulated values.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.Column.Builder#build()>
pub fn LayoutElementBuilders_Column_Builder::build(
  self : LayoutElementBuilders_Column_Builder,
) -> LayoutElementBuilders_Column {
  let value = m_layout_element_builders_column_builder__build.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_Column::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => LayoutElementBuilders_Column::from_jobject(obj)
  }
}

///|
let m_layout_element_builders_column_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$Column$Builder", b"<init>", b"()V",
  false,
)

///|
/// Creates an instance of `Builder`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.Column.Builder#Builder()>
pub fn LayoutElementBuilders_Column_Builder::new() -> LayoutElementBuilders_Column_Builder {
  let made = m_layout_element_builders_column_builder__new.invoke_new_0()
  match made {
    Some(obj) => LayoutElementBuilders_Column_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_Column_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_layout_element_builders_column_builder__set_height : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$Column$Builder", b"setHeight",
  b"(Landroidx/wear/protolayout/DimensionBuilders$ContainerDimension;)Landroidx/wear/protolayout/LayoutElementBuilders$Column$Builder;",
  false,
)

///|
/// Sets the height of this column.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.Column.Builder#setHeight(androidx.wear.protolayout.DimensionBuilders.ContainerDimension)>
pub fn[T : IsDimensionBuilders_ContainerDimension] LayoutElementBuilders_Column_Builder::set_height(
  self : LayoutElementBuilders_Column_Builder,
  height : T,
) -> LayoutElementBuilders_Column_Builder {
  let value = m_layout_element_builders_column_builder__set_height.invoke_obj_obj(
    self.0,
    height.as_dimension_builders_container_dimension().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_Column_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => LayoutElementBuilders_Column_Builder::from_jobject(obj)
  }
}

///|
let m_layout_element_builders_column_builder__set_horizontal_alignment : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$Column$Builder", b"setHorizontalAlignment",
  b"(Landroidx/wear/protolayout/LayoutElementBuilders$HorizontalAlignmentProp;)Landroidx/wear/protolayout/LayoutElementBuilders$Column$Builder;",
  false,
)

///|
/// Sets the horizontal alignment of elements inside this column, if they are narrower than the resulting width of the column.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.Column.Builder#setHorizontalAlignment(androidx.wear.protolayout.LayoutElementBuilders.HorizontalAlignmentProp)>
pub fn[T : IsLayoutElementBuilders_HorizontalAlignmentProp] LayoutElementBuilders_Column_Builder::set_horizontal_alignment(
  self : LayoutElementBuilders_Column_Builder,
  horizontal_alignment : T,
) -> LayoutElementBuilders_Column_Builder {
  let value = m_layout_element_builders_column_builder__set_horizontal_alignment.invoke_obj_obj(
    self.0,
    horizontal_alignment
    .as_layout_element_builders_horizontal_alignment_prop()
    .as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_Column_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => LayoutElementBuilders_Column_Builder::from_jobject(obj)
  }
}

///|
let m_layout_element_builders_column_builder__set_horizontal_alignment_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$Column$Builder", b"setHorizontalAlignment",
  b"(I)Landroidx/wear/protolayout/LayoutElementBuilders$Column$Builder;", false,
)

///|
/// Sets the horizontal alignment of elements inside this column, if they are narrower than the resulting width of the column.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.Column.Builder#setHorizontalAlignment(int)>
pub fn LayoutElementBuilders_Column_Builder::set_horizontal_alignment_int(
  self : LayoutElementBuilders_Column_Builder,
  horizontal_alignment : Int32,
) -> LayoutElementBuilders_Column_Builder {
  let value = m_layout_element_builders_column_builder__set_horizontal_alignment_int.invoke_obj_i32(
    self.0,
    horizontal_alignment,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_Column_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => LayoutElementBuilders_Column_Builder::from_jobject(obj)
  }
}

///|
let m_layout_element_builders_column_builder__set_modifiers : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$Column$Builder", b"setModifiers",
  b"(Landroidx/wear/protolayout/ModifiersBuilders$Modifiers;)Landroidx/wear/protolayout/LayoutElementBuilders$Column$Builder;",
  false,
)

///|
/// Sets `androidx.wear.protolayout.ModifiersBuilders.Modifiers` for this element.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.Column.Builder#setModifiers(androidx.wear.protolayout.ModifiersBuilders.Modifiers)>
pub fn[T : IsModifiersBuilders_Modifiers] LayoutElementBuilders_Column_Builder::set_modifiers(
  self : LayoutElementBuilders_Column_Builder,
  modifiers : T,
) -> LayoutElementBuilders_Column_Builder {
  let value = m_layout_element_builders_column_builder__set_modifiers.invoke_obj_obj(
    self.0,
    modifiers.as_modifiers_builders_modifiers().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_Column_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => LayoutElementBuilders_Column_Builder::from_jobject(obj)
  }
}

///|
let m_layout_element_builders_column_builder__set_width : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$Column$Builder", b"setWidth",
  b"(Landroidx/wear/protolayout/DimensionBuilders$ContainerDimension;)Landroidx/wear/protolayout/LayoutElementBuilders$Column$Builder;",
  false,
)

///|
/// Sets the width of this column.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.Column.Builder#setWidth(androidx.wear.protolayout.DimensionBuilders.ContainerDimension)>
pub fn[T : IsDimensionBuilders_ContainerDimension] LayoutElementBuilders_Column_Builder::set_width(
  self : LayoutElementBuilders_Column_Builder,
  width : T,
) -> LayoutElementBuilders_Column_Builder {
  let value = m_layout_element_builders_column_builder__set_width.invoke_obj_obj(
    self.0,
    width.as_dimension_builders_container_dimension().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_Column_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => LayoutElementBuilders_Column_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] LayoutElementBuilders_Column_Builder::cast(
  obj : T,
) -> LayoutElementBuilders_Column_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
