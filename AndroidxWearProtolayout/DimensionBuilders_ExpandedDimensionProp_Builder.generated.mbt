///|
/// Builder for `ExpandedDimensionProp`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/DimensionBuilders.ExpandedDimensionProp.Builder>
/// java: androidx.wear.protolayout.DimensionBuilders$ExpandedDimensionProp$Builder
pub struct DimensionBuilders_ExpandedDimensionProp_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DimensionBuilders_ExpandedDimensionProp_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DimensionBuilders_ExpandedDimensionProp_Builder with fn from_jobject(
  obj,
) {
  DimensionBuilders_ExpandedDimensionProp_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for DimensionBuilders_ExpandedDimensionProp_Builder with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/DimensionBuilders$ExpandedDimensionProp$Builder",
  )
}

///|
pub impl Eq for DimensionBuilders_ExpandedDimensionProp_Builder with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for DimensionBuilders_ExpandedDimensionProp_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DimensionBuilders_ExpandedDimensionProp_Builder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DimensionBuilders_ExpandedDimensionProp_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DimensionBuilders_ExpandedDimensionProp_Builder with Eq::{
  equal,
  not_equal,
}

///|
pub extend DimensionBuilders_ExpandedDimensionProp_Builder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend DimensionBuilders_ExpandedDimensionProp_Builder with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for DimensionBuilders_ExpandedDimensionProp_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "DimensionBuilders_ExpandedDimensionProp_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DimensionBuilders_ExpandedDimensionProp_Builder with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsDimensionBuilders_ExpandedDimensionProp_Builder {
  fn as_dimension_builders_expanded_dimension_prop_builder(Self) -> DimensionBuilders_ExpandedDimensionProp_Builder
}

///|
pub impl IsDimensionBuilders_ExpandedDimensionProp_Builder for DimensionBuilders_ExpandedDimensionProp_Builder with fn as_dimension_builders_expanded_dimension_prop_builder(
  self,
) {
  self
}

///|
pub extend DimensionBuilders_ExpandedDimensionProp_Builder with IsDimensionBuilders_ExpandedDimensionProp_Builder::{
  as_dimension_builders_expanded_dimension_prop_builder,
}

///|
pub impl IsDimensionBuilders_ContainerDimension_Builder for DimensionBuilders_ExpandedDimensionProp_Builder with fn as_dimension_builders_container_dimension_builder(
  self,
) {
  DimensionBuilders_ContainerDimension_Builder::from_jobject(self.0)
}

///|
pub extend DimensionBuilders_ExpandedDimensionProp_Builder with IsDimensionBuilders_ContainerDimension_Builder::{
  as_dimension_builders_container_dimension_builder,
}

///|
pub impl IsDimensionBuilders_ImageDimension_Builder for DimensionBuilders_ExpandedDimensionProp_Builder with fn as_dimension_builders_image_dimension_builder(
  self,
) {
  DimensionBuilders_ImageDimension_Builder::from_jobject(self.0)
}

///|
pub extend DimensionBuilders_ExpandedDimensionProp_Builder with IsDimensionBuilders_ImageDimension_Builder::{
  as_dimension_builders_image_dimension_builder,
}

///|
pub impl IsDimensionBuilders_SpacerDimension_Builder for DimensionBuilders_ExpandedDimensionProp_Builder with fn as_dimension_builders_spacer_dimension_builder(
  self,
) {
  DimensionBuilders_SpacerDimension_Builder::from_jobject(self.0)
}

///|
pub extend DimensionBuilders_ExpandedDimensionProp_Builder with IsDimensionBuilders_SpacerDimension_Builder::{
  as_dimension_builders_spacer_dimension_builder,
}

///|
pub impl @JavaLang.IsObject for DimensionBuilders_ExpandedDimensionProp_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DimensionBuilders_ExpandedDimensionProp_Builder with @JavaLang.IsObject::{
  as_object,
}

///|
let m_dimension_builders_expanded_dimension_prop_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/DimensionBuilders$ExpandedDimensionProp$Builder", b"build",
  b"()Landroidx/wear/protolayout/DimensionBuilders$ExpandedDimensionProp;", false,
)

///|
/// Builds an instance from accumulated values.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/DimensionBuilders.ExpandedDimensionProp.Builder#build()>
pub fn DimensionBuilders_ExpandedDimensionProp_Builder::build(
  self : DimensionBuilders_ExpandedDimensionProp_Builder,
) -> DimensionBuilders_ExpandedDimensionProp {
  let value = m_dimension_builders_expanded_dimension_prop_builder__build.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      DimensionBuilders_ExpandedDimensionProp::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => DimensionBuilders_ExpandedDimensionProp::from_jobject(obj)
  }
}

///|
let m_dimension_builders_expanded_dimension_prop_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/DimensionBuilders$ExpandedDimensionProp$Builder", b"<init>",
  b"()V", false,
)

///|
/// Creates an instance of `Builder`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/DimensionBuilders.ExpandedDimensionProp.Builder#Builder()>
pub fn DimensionBuilders_ExpandedDimensionProp_Builder::new() -> DimensionBuilders_ExpandedDimensionProp_Builder {
  let made = m_dimension_builders_expanded_dimension_prop_builder__new.invoke_new_0()
  match made {
    Some(obj) =>
      DimensionBuilders_ExpandedDimensionProp_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      DimensionBuilders_ExpandedDimensionProp_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_dimension_builders_expanded_dimension_prop_builder__set_layout_weight : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/DimensionBuilders$ExpandedDimensionProp$Builder", b"setLayoutWeight",
  b"(Landroidx/wear/protolayout/TypeBuilders$FloatProp;)Landroidx/wear/protolayout/DimensionBuilders$ExpandedDimensionProp$Builder;",
  false,
)

///|
/// Sets the layout weight (a dimensionless scalar value) for this element.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/DimensionBuilders.ExpandedDimensionProp.Builder#setLayoutWeight(androidx.wear.protolayout.TypeBuilders.FloatProp)>
pub fn[T : IsTypeBuilders_FloatProp] DimensionBuilders_ExpandedDimensionProp_Builder::set_layout_weight(
  self : DimensionBuilders_ExpandedDimensionProp_Builder,
  layout_weight : T,
) -> DimensionBuilders_ExpandedDimensionProp_Builder {
  let value = m_dimension_builders_expanded_dimension_prop_builder__set_layout_weight.invoke_obj_obj(
    self.0,
    layout_weight.as_type_builders_float_prop().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      DimensionBuilders_ExpandedDimensionProp_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      DimensionBuilders_ExpandedDimensionProp_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] DimensionBuilders_ExpandedDimensionProp_Builder::cast(
  obj : T,
) -> DimensionBuilders_ExpandedDimensionProp_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
