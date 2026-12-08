///|
/// Builder to create `PivotDimension` objects.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/DimensionBuilders.PivotDimension.Builder>
/// java: androidx.wear.protolayout.DimensionBuilders$PivotDimension$Builder
pub struct DimensionBuilders_PivotDimension_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DimensionBuilders_PivotDimension_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DimensionBuilders_PivotDimension_Builder with fn from_jobject(
  obj,
) {
  DimensionBuilders_PivotDimension_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for DimensionBuilders_PivotDimension_Builder with fn static_class_name() {
  Some(b"androidx/wear/protolayout/DimensionBuilders$PivotDimension$Builder")
}

///|
pub impl Eq for DimensionBuilders_PivotDimension_Builder with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for DimensionBuilders_PivotDimension_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DimensionBuilders_PivotDimension_Builder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DimensionBuilders_PivotDimension_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DimensionBuilders_PivotDimension_Builder with Eq::{equal, not_equal}

///|
pub extend DimensionBuilders_PivotDimension_Builder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend DimensionBuilders_PivotDimension_Builder with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for DimensionBuilders_PivotDimension_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "DimensionBuilders_PivotDimension_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DimensionBuilders_PivotDimension_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsDimensionBuilders_PivotDimension_Builder {
  fn as_dimension_builders_pivot_dimension_builder(Self) -> DimensionBuilders_PivotDimension_Builder
}

///|
pub impl IsDimensionBuilders_PivotDimension_Builder for DimensionBuilders_PivotDimension_Builder with fn as_dimension_builders_pivot_dimension_builder(
  self,
) {
  self
}

///|
pub extend DimensionBuilders_PivotDimension_Builder with IsDimensionBuilders_PivotDimension_Builder::{
  as_dimension_builders_pivot_dimension_builder,
}

///|
pub impl @JavaLang.IsObject for DimensionBuilders_PivotDimension_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DimensionBuilders_PivotDimension_Builder with @JavaLang.IsObject::{
  as_object,
}

///|
let m_dimension_builders_pivot_dimension_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/DimensionBuilders$PivotDimension$Builder", b"build",
  b"()Landroidx/wear/protolayout/DimensionBuilders$PivotDimension;", false,
)

///|
/// Builds an instance with values accumulated in this Builder.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/DimensionBuilders.PivotDimension.Builder#build()>
pub fn DimensionBuilders_PivotDimension_Builder::build(
  self : DimensionBuilders_PivotDimension_Builder,
) -> DimensionBuilders_PivotDimension {
  let value = m_dimension_builders_pivot_dimension_builder__build.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      DimensionBuilders_PivotDimension::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DimensionBuilders_PivotDimension::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] DimensionBuilders_PivotDimension_Builder::cast(
  obj : T,
) -> DimensionBuilders_PivotDimension_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.wear.protolayout.DimensionBuilders$PivotDimension$Builder.build`.
pub fn DimensionBuilders_PivotDimension_Builder::implement(
  build : () -> DimensionBuilders_PivotDimension raise?,
) -> DimensionBuilders_PivotDimension_Builder raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/wear/protolayout/DimensionBuilders$PivotDimension$Builder"],
    (__sig, _args) => {
      if __sig ==
        "build()Landroidx/wear/protolayout/DimensionBuilders$PivotDimension;" {
        Some(build().as_jobject())
      } else {
        None
      }
    },
  )
  DimensionBuilders_PivotDimension_Builder::from_jobject(__proxy)
}
