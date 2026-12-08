///|
/// Builder for `WrappedDimensionProp`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/DimensionBuilders.WrappedDimensionProp.Builder>
/// java: androidx.wear.protolayout.DimensionBuilders$WrappedDimensionProp$Builder
pub struct DimensionBuilders_WrappedDimensionProp_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DimensionBuilders_WrappedDimensionProp_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DimensionBuilders_WrappedDimensionProp_Builder with fn from_jobject(
  obj,
) {
  DimensionBuilders_WrappedDimensionProp_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for DimensionBuilders_WrappedDimensionProp_Builder with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/DimensionBuilders$WrappedDimensionProp$Builder",
  )
}

///|
pub impl Eq for DimensionBuilders_WrappedDimensionProp_Builder with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for DimensionBuilders_WrappedDimensionProp_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DimensionBuilders_WrappedDimensionProp_Builder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DimensionBuilders_WrappedDimensionProp_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DimensionBuilders_WrappedDimensionProp_Builder with Eq::{
  equal,
  not_equal,
}

///|
pub extend DimensionBuilders_WrappedDimensionProp_Builder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend DimensionBuilders_WrappedDimensionProp_Builder with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for DimensionBuilders_WrappedDimensionProp_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "DimensionBuilders_WrappedDimensionProp_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DimensionBuilders_WrappedDimensionProp_Builder with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsDimensionBuilders_WrappedDimensionProp_Builder {
  fn as_dimension_builders_wrapped_dimension_prop_builder(Self) -> DimensionBuilders_WrappedDimensionProp_Builder
}

///|
pub impl IsDimensionBuilders_WrappedDimensionProp_Builder for DimensionBuilders_WrappedDimensionProp_Builder with fn as_dimension_builders_wrapped_dimension_prop_builder(
  self,
) {
  self
}

///|
pub extend DimensionBuilders_WrappedDimensionProp_Builder with IsDimensionBuilders_WrappedDimensionProp_Builder::{
  as_dimension_builders_wrapped_dimension_prop_builder,
}

///|
pub impl IsDimensionBuilders_ContainerDimension_Builder for DimensionBuilders_WrappedDimensionProp_Builder with fn as_dimension_builders_container_dimension_builder(
  self,
) {
  DimensionBuilders_ContainerDimension_Builder::from_jobject(self.0)
}

///|
pub extend DimensionBuilders_WrappedDimensionProp_Builder with IsDimensionBuilders_ContainerDimension_Builder::{
  as_dimension_builders_container_dimension_builder,
}

///|
pub impl @JavaLang.IsObject for DimensionBuilders_WrappedDimensionProp_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DimensionBuilders_WrappedDimensionProp_Builder with @JavaLang.IsObject::{
  as_object,
}

///|
let m_dimension_builders_wrapped_dimension_prop_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/DimensionBuilders$WrappedDimensionProp$Builder", b"build",
  b"()Landroidx/wear/protolayout/DimensionBuilders$WrappedDimensionProp;", false,
)

///|
/// Builds an instance from accumulated values.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/DimensionBuilders.WrappedDimensionProp.Builder#build()>
pub fn DimensionBuilders_WrappedDimensionProp_Builder::build(
  self : DimensionBuilders_WrappedDimensionProp_Builder,
) -> DimensionBuilders_WrappedDimensionProp {
  let value = m_dimension_builders_wrapped_dimension_prop_builder__build.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      DimensionBuilders_WrappedDimensionProp::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => DimensionBuilders_WrappedDimensionProp::from_jobject(obj)
  }
}

///|
let m_dimension_builders_wrapped_dimension_prop_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/DimensionBuilders$WrappedDimensionProp$Builder", b"<init>",
  b"()V", false,
)

///|
/// Creates an instance of `Builder`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/DimensionBuilders.WrappedDimensionProp.Builder#Builder()>
pub fn DimensionBuilders_WrappedDimensionProp_Builder::new() -> DimensionBuilders_WrappedDimensionProp_Builder {
  let made = m_dimension_builders_wrapped_dimension_prop_builder__new.invoke_new_0()
  match made {
    Some(obj) =>
      DimensionBuilders_WrappedDimensionProp_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      DimensionBuilders_WrappedDimensionProp_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_dimension_builders_wrapped_dimension_prop_builder__set_minimum_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/DimensionBuilders$WrappedDimensionProp$Builder", b"setMinimumSize",
  b"(Landroidx/wear/protolayout/DimensionBuilders$DpProp;)Landroidx/wear/protolayout/DimensionBuilders$WrappedDimensionProp$Builder;",
  false,
)

///|
/// Sets the minimum size of this dimension.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/DimensionBuilders.WrappedDimensionProp.Builder#setMinimumSize(androidx.wear.protolayout.DimensionBuilders.DpProp)>
pub fn[T : IsDimensionBuilders_DpProp] DimensionBuilders_WrappedDimensionProp_Builder::set_minimum_size(
  self : DimensionBuilders_WrappedDimensionProp_Builder,
  minimum_size : T,
) -> DimensionBuilders_WrappedDimensionProp_Builder {
  let value = m_dimension_builders_wrapped_dimension_prop_builder__set_minimum_size.invoke_obj_obj(
    self.0,
    minimum_size.as_dimension_builders_dp_prop().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      DimensionBuilders_WrappedDimensionProp_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      DimensionBuilders_WrappedDimensionProp_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] DimensionBuilders_WrappedDimensionProp_Builder::cast(
  obj : T,
) -> DimensionBuilders_WrappedDimensionProp_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
