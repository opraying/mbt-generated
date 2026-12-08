///|
/// Builder to create `ContainerDimension` objects.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/DimensionBuilders.ContainerDimension.Builder>
/// java: androidx.wear.protolayout.DimensionBuilders$ContainerDimension$Builder
pub struct DimensionBuilders_ContainerDimension_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DimensionBuilders_ContainerDimension_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DimensionBuilders_ContainerDimension_Builder with fn from_jobject(
  obj,
) {
  DimensionBuilders_ContainerDimension_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for DimensionBuilders_ContainerDimension_Builder with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/DimensionBuilders$ContainerDimension$Builder",
  )
}

///|
pub impl Eq for DimensionBuilders_ContainerDimension_Builder with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for DimensionBuilders_ContainerDimension_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DimensionBuilders_ContainerDimension_Builder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DimensionBuilders_ContainerDimension_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DimensionBuilders_ContainerDimension_Builder with Eq::{
  equal,
  not_equal,
}

///|
pub extend DimensionBuilders_ContainerDimension_Builder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend DimensionBuilders_ContainerDimension_Builder with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for DimensionBuilders_ContainerDimension_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "DimensionBuilders_ContainerDimension_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DimensionBuilders_ContainerDimension_Builder with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsDimensionBuilders_ContainerDimension_Builder {
  fn as_dimension_builders_container_dimension_builder(Self) -> DimensionBuilders_ContainerDimension_Builder
}

///|
pub impl IsDimensionBuilders_ContainerDimension_Builder for DimensionBuilders_ContainerDimension_Builder with fn as_dimension_builders_container_dimension_builder(
  self,
) {
  self
}

///|
pub extend DimensionBuilders_ContainerDimension_Builder with IsDimensionBuilders_ContainerDimension_Builder::{
  as_dimension_builders_container_dimension_builder,
}

///|
pub impl @JavaLang.IsObject for DimensionBuilders_ContainerDimension_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DimensionBuilders_ContainerDimension_Builder with @JavaLang.IsObject::{
  as_object,
}

///|
let m_dimension_builders_container_dimension_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/DimensionBuilders$ContainerDimension$Builder", b"build",
  b"()Landroidx/wear/protolayout/DimensionBuilders$ContainerDimension;", false,
)

///|
/// Builds an instance with values accumulated in this Builder.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/DimensionBuilders.ContainerDimension.Builder#build()>
pub fn DimensionBuilders_ContainerDimension_Builder::build(
  self : DimensionBuilders_ContainerDimension_Builder,
) -> DimensionBuilders_ContainerDimension {
  let value = m_dimension_builders_container_dimension_builder__build.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      DimensionBuilders_ContainerDimension::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => DimensionBuilders_ContainerDimension::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] DimensionBuilders_ContainerDimension_Builder::cast(
  obj : T,
) -> DimensionBuilders_ContainerDimension_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.wear.protolayout.DimensionBuilders$ContainerDimension$Builder.build`.
pub fn DimensionBuilders_ContainerDimension_Builder::implement(
  build : () -> DimensionBuilders_ContainerDimension raise?,
) -> DimensionBuilders_ContainerDimension_Builder raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/wear/protolayout/DimensionBuilders$ContainerDimension$Builder"],
    (__sig, _args) => {
      if __sig ==
        "build()Landroidx/wear/protolayout/DimensionBuilders$ContainerDimension;" {
        Some(build().as_jobject())
      } else {
        None
      }
    },
  )
  DimensionBuilders_ContainerDimension_Builder::from_jobject(__proxy)
}
