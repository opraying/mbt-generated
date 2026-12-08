///|
/// Builder for `Spacer`.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/LayoutElementBuilders.Spacer.Builder>
/// java: androidx.wear.tiles.LayoutElementBuilders$Spacer$Builder
pub struct LayoutElementBuilders_Spacer_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_Spacer_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_Spacer_Builder with fn from_jobject(
  obj,
) {
  LayoutElementBuilders_Spacer_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_Spacer_Builder with fn static_class_name() {
  Some(b"androidx/wear/tiles/LayoutElementBuilders$Spacer$Builder")
}

///|
pub impl Eq for LayoutElementBuilders_Spacer_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LayoutElementBuilders_Spacer_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LayoutElementBuilders_Spacer_Builder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LayoutElementBuilders_Spacer_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LayoutElementBuilders_Spacer_Builder with Eq::{equal, not_equal}

///|
pub extend LayoutElementBuilders_Spacer_Builder with Hash::{hash_combine, hash}

///|
pub extend LayoutElementBuilders_Spacer_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for LayoutElementBuilders_Spacer_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "LayoutElementBuilders_Spacer_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LayoutElementBuilders_Spacer_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsLayoutElementBuilders_Spacer_Builder {
  fn as_layout_element_builders_spacer_builder(Self) -> LayoutElementBuilders_Spacer_Builder
}

///|
pub impl IsLayoutElementBuilders_Spacer_Builder for LayoutElementBuilders_Spacer_Builder with fn as_layout_element_builders_spacer_builder(
  self,
) {
  self
}

///|
pub extend LayoutElementBuilders_Spacer_Builder with IsLayoutElementBuilders_Spacer_Builder::{
  as_layout_element_builders_spacer_builder,
}

///|
pub impl IsLayoutElementBuilders_LayoutElement_Builder for LayoutElementBuilders_Spacer_Builder with fn as_layout_element_builders_layout_element_builder(
  self,
) {
  LayoutElementBuilders_LayoutElement_Builder::from_jobject(self.0)
}

///|
pub extend LayoutElementBuilders_Spacer_Builder with IsLayoutElementBuilders_LayoutElement_Builder::{
  as_layout_element_builders_layout_element_builder,
}

///|
pub impl @JavaLang.IsObject for LayoutElementBuilders_Spacer_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LayoutElementBuilders_Spacer_Builder with @JavaLang.IsObject::{
  as_object,
}

///|
let m_layout_element_builders_spacer_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/LayoutElementBuilders$Spacer$Builder", b"build", b"()Landroidx/wear/tiles/LayoutElementBuilders$Spacer;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/LayoutElementBuilders.Spacer.Builder#build()>
pub fn LayoutElementBuilders_Spacer_Builder::build(
  self : LayoutElementBuilders_Spacer_Builder,
) -> LayoutElementBuilders_Spacer {
  let value = m_layout_element_builders_spacer_builder__build.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_Spacer::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => LayoutElementBuilders_Spacer::from_jobject(obj)
  }
}

///|
let m_layout_element_builders_spacer_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/LayoutElementBuilders$Spacer$Builder", b"<init>", b"()V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/LayoutElementBuilders.Spacer.Builder#Builder()>
pub fn LayoutElementBuilders_Spacer_Builder::new() -> LayoutElementBuilders_Spacer_Builder {
  let made = m_layout_element_builders_spacer_builder__new.invoke_new_0()
  match made {
    Some(obj) => LayoutElementBuilders_Spacer_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_Spacer_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_layout_element_builders_spacer_builder__set_height : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/LayoutElementBuilders$Spacer$Builder", b"setHeight", b"(Landroidx/wear/tiles/DimensionBuilders$SpacerDimension;)Landroidx/wear/tiles/LayoutElementBuilders$Spacer$Builder;",
  false,
)

///|
/// Sets the height of this spacer.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/LayoutElementBuilders.Spacer.Builder#setHeight(androidx.wear.tiles.DimensionBuilders.SpacerDimension)>
pub fn[T : IsDimensionBuilders_SpacerDimension] LayoutElementBuilders_Spacer_Builder::set_height(
  self : LayoutElementBuilders_Spacer_Builder,
  height : T,
) -> LayoutElementBuilders_Spacer_Builder {
  let value = m_layout_element_builders_spacer_builder__set_height.invoke_obj_obj(
    self.0,
    height.as_dimension_builders_spacer_dimension().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_Spacer_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => LayoutElementBuilders_Spacer_Builder::from_jobject(obj)
  }
}

///|
let m_layout_element_builders_spacer_builder__set_modifiers : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/LayoutElementBuilders$Spacer$Builder", b"setModifiers", b"(Landroidx/wear/tiles/ModifiersBuilders$Modifiers;)Landroidx/wear/tiles/LayoutElementBuilders$Spacer$Builder;",
  false,
)

///|
/// Sets `androidx.wear.tiles.ModifiersBuilders.Modifiers` for this element.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/LayoutElementBuilders.Spacer.Builder#setModifiers(androidx.wear.tiles.ModifiersBuilders.Modifiers)>
pub fn[T : IsModifiersBuilders_Modifiers] LayoutElementBuilders_Spacer_Builder::set_modifiers(
  self : LayoutElementBuilders_Spacer_Builder,
  modifiers : T,
) -> LayoutElementBuilders_Spacer_Builder {
  let value = m_layout_element_builders_spacer_builder__set_modifiers.invoke_obj_obj(
    self.0,
    modifiers.as_modifiers_builders_modifiers().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_Spacer_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => LayoutElementBuilders_Spacer_Builder::from_jobject(obj)
  }
}

///|
let m_layout_element_builders_spacer_builder__set_width : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/LayoutElementBuilders$Spacer$Builder", b"setWidth", b"(Landroidx/wear/tiles/DimensionBuilders$SpacerDimension;)Landroidx/wear/tiles/LayoutElementBuilders$Spacer$Builder;",
  false,
)

///|
/// Sets the width of this `Spacer`.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/LayoutElementBuilders.Spacer.Builder#setWidth(androidx.wear.tiles.DimensionBuilders.SpacerDimension)>
pub fn[T : IsDimensionBuilders_SpacerDimension] LayoutElementBuilders_Spacer_Builder::set_width(
  self : LayoutElementBuilders_Spacer_Builder,
  width : T,
) -> LayoutElementBuilders_Spacer_Builder {
  let value = m_layout_element_builders_spacer_builder__set_width.invoke_obj_obj(
    self.0,
    width.as_dimension_builders_spacer_dimension().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_Spacer_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => LayoutElementBuilders_Spacer_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] LayoutElementBuilders_Spacer_Builder::cast(
  obj : T,
) -> LayoutElementBuilders_Spacer_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
