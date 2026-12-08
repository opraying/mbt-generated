///|
/// Builder for `BoundingBoxRatio`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/DimensionBuilders.BoundingBoxRatio.Builder>
/// java: androidx.wear.protolayout.DimensionBuilders$BoundingBoxRatio$Builder
pub struct DimensionBuilders_BoundingBoxRatio_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DimensionBuilders_BoundingBoxRatio_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DimensionBuilders_BoundingBoxRatio_Builder with fn from_jobject(
  obj,
) {
  DimensionBuilders_BoundingBoxRatio_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for DimensionBuilders_BoundingBoxRatio_Builder with fn static_class_name() {
  Some(b"androidx/wear/protolayout/DimensionBuilders$BoundingBoxRatio$Builder")
}

///|
pub impl Eq for DimensionBuilders_BoundingBoxRatio_Builder with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for DimensionBuilders_BoundingBoxRatio_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DimensionBuilders_BoundingBoxRatio_Builder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DimensionBuilders_BoundingBoxRatio_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DimensionBuilders_BoundingBoxRatio_Builder with Eq::{
  equal,
  not_equal,
}

///|
pub extend DimensionBuilders_BoundingBoxRatio_Builder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend DimensionBuilders_BoundingBoxRatio_Builder with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for DimensionBuilders_BoundingBoxRatio_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "DimensionBuilders_BoundingBoxRatio_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DimensionBuilders_BoundingBoxRatio_Builder with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsDimensionBuilders_BoundingBoxRatio_Builder {
  fn as_dimension_builders_bounding_box_ratio_builder(Self) -> DimensionBuilders_BoundingBoxRatio_Builder
}

///|
pub impl IsDimensionBuilders_BoundingBoxRatio_Builder for DimensionBuilders_BoundingBoxRatio_Builder with fn as_dimension_builders_bounding_box_ratio_builder(
  self,
) {
  self
}

///|
pub extend DimensionBuilders_BoundingBoxRatio_Builder with IsDimensionBuilders_BoundingBoxRatio_Builder::{
  as_dimension_builders_bounding_box_ratio_builder,
}

///|
pub impl IsDimensionBuilders_PivotDimension_Builder for DimensionBuilders_BoundingBoxRatio_Builder with fn as_dimension_builders_pivot_dimension_builder(
  self,
) {
  DimensionBuilders_PivotDimension_Builder::from_jobject(self.0)
}

///|
pub extend DimensionBuilders_BoundingBoxRatio_Builder with IsDimensionBuilders_PivotDimension_Builder::{
  as_dimension_builders_pivot_dimension_builder,
}

///|
pub impl @JavaLang.IsObject for DimensionBuilders_BoundingBoxRatio_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DimensionBuilders_BoundingBoxRatio_Builder with @JavaLang.IsObject::{
  as_object,
}

///|
let m_dimension_builders_bounding_box_ratio_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/DimensionBuilders$BoundingBoxRatio$Builder", b"build",
  b"()Landroidx/wear/protolayout/DimensionBuilders$BoundingBoxRatio;", false,
)

///|
/// Builds an instance from accumulated values.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/DimensionBuilders.BoundingBoxRatio.Builder#build()>
pub fn DimensionBuilders_BoundingBoxRatio_Builder::build(
  self : DimensionBuilders_BoundingBoxRatio_Builder,
) -> DimensionBuilders_BoundingBoxRatio {
  let value = m_dimension_builders_bounding_box_ratio_builder__build.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      DimensionBuilders_BoundingBoxRatio::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => DimensionBuilders_BoundingBoxRatio::from_jobject(obj)
  }
}

///|
let m_dimension_builders_bounding_box_ratio_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/DimensionBuilders$BoundingBoxRatio$Builder", b"<init>",
  b"(Landroidx/wear/protolayout/TypeBuilders$FloatProp;)V", false,
)

///|
/// Creates an instance of `Builder`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/DimensionBuilders.BoundingBoxRatio.Builder#Builder(androidx.wear.protolayout.TypeBuilders.FloatProp)>
pub fn[T : IsTypeBuilders_FloatProp] DimensionBuilders_BoundingBoxRatio_Builder::new(
  ratio : T,
) -> DimensionBuilders_BoundingBoxRatio_Builder {
  let made = m_dimension_builders_bounding_box_ratio_builder__new.invoke_new_obj(
    ratio.as_type_builders_float_prop().as_jobject(),
  )
  match made {
    Some(obj) => DimensionBuilders_BoundingBoxRatio_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      DimensionBuilders_BoundingBoxRatio_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] DimensionBuilders_BoundingBoxRatio_Builder::cast(
  obj : T,
) -> DimensionBuilders_BoundingBoxRatio_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
