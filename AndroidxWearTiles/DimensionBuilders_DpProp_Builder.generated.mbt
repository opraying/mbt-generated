///|
/// Builder for `DpProp`.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/DimensionBuilders.DpProp.Builder>
/// java: androidx.wear.tiles.DimensionBuilders$DpProp$Builder
pub struct DimensionBuilders_DpProp_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DimensionBuilders_DpProp_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DimensionBuilders_DpProp_Builder with fn from_jobject(
  obj,
) {
  DimensionBuilders_DpProp_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for DimensionBuilders_DpProp_Builder with fn static_class_name() {
  Some(b"androidx/wear/tiles/DimensionBuilders$DpProp$Builder")
}

///|
pub impl Eq for DimensionBuilders_DpProp_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DimensionBuilders_DpProp_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DimensionBuilders_DpProp_Builder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DimensionBuilders_DpProp_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DimensionBuilders_DpProp_Builder with Eq::{equal, not_equal}

///|
pub extend DimensionBuilders_DpProp_Builder with Hash::{hash_combine, hash}

///|
pub extend DimensionBuilders_DpProp_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for DimensionBuilders_DpProp_Builder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DimensionBuilders_DpProp_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DimensionBuilders_DpProp_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsDimensionBuilders_DpProp_Builder {
  fn as_dimension_builders_dp_prop_builder(Self) -> DimensionBuilders_DpProp_Builder
}

///|
pub impl IsDimensionBuilders_DpProp_Builder for DimensionBuilders_DpProp_Builder with fn as_dimension_builders_dp_prop_builder(
  self,
) {
  self
}

///|
pub extend DimensionBuilders_DpProp_Builder with IsDimensionBuilders_DpProp_Builder::{
  as_dimension_builders_dp_prop_builder,
}

///|
pub impl IsDimensionBuilders_ContainerDimension_Builder for DimensionBuilders_DpProp_Builder with fn as_dimension_builders_container_dimension_builder(
  self,
) {
  DimensionBuilders_ContainerDimension_Builder::from_jobject(self.0)
}

///|
pub extend DimensionBuilders_DpProp_Builder with IsDimensionBuilders_ContainerDimension_Builder::{
  as_dimension_builders_container_dimension_builder,
}

///|
pub impl IsDimensionBuilders_ImageDimension_Builder for DimensionBuilders_DpProp_Builder with fn as_dimension_builders_image_dimension_builder(
  self,
) {
  DimensionBuilders_ImageDimension_Builder::from_jobject(self.0)
}

///|
pub extend DimensionBuilders_DpProp_Builder with IsDimensionBuilders_ImageDimension_Builder::{
  as_dimension_builders_image_dimension_builder,
}

///|
pub impl IsDimensionBuilders_SpacerDimension_Builder for DimensionBuilders_DpProp_Builder with fn as_dimension_builders_spacer_dimension_builder(
  self,
) {
  DimensionBuilders_SpacerDimension_Builder::from_jobject(self.0)
}

///|
pub extend DimensionBuilders_DpProp_Builder with IsDimensionBuilders_SpacerDimension_Builder::{
  as_dimension_builders_spacer_dimension_builder,
}

///|
pub impl @JavaLang.IsObject for DimensionBuilders_DpProp_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DimensionBuilders_DpProp_Builder with @JavaLang.IsObject::{as_object}

///|
let m_dimension_builders_dp_prop_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/DimensionBuilders$DpProp$Builder", b"build", b"()Landroidx/wear/tiles/DimensionBuilders$DpProp;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/DimensionBuilders.DpProp.Builder#build()>
pub fn DimensionBuilders_DpProp_Builder::build(
  self : DimensionBuilders_DpProp_Builder,
) -> DimensionBuilders_DpProp {
  let value = m_dimension_builders_dp_prop_builder__build.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      DimensionBuilders_DpProp::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DimensionBuilders_DpProp::from_jobject(obj)
  }
}

///|
let m_dimension_builders_dp_prop_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/DimensionBuilders$DpProp$Builder", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/DimensionBuilders.DpProp.Builder#Builder()>
pub fn DimensionBuilders_DpProp_Builder::new() -> DimensionBuilders_DpProp_Builder {
  let made = m_dimension_builders_dp_prop_builder__new.invoke_new_0()
  match made {
    Some(obj) => DimensionBuilders_DpProp_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      DimensionBuilders_DpProp_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_dimension_builders_dp_prop_builder__set_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/DimensionBuilders$DpProp$Builder", b"setValue", b"(F)Landroidx/wear/tiles/DimensionBuilders$DpProp$Builder;",
  false,
)

///|
/// Sets the value, in dp.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/DimensionBuilders.DpProp.Builder#setValue(float)>
pub fn DimensionBuilders_DpProp_Builder::set_value(
  self : DimensionBuilders_DpProp_Builder,
  value : Float,
) -> DimensionBuilders_DpProp_Builder {
  let args = m_dimension_builders_dp_prop_builder__set_value.borrow_args(1)
  args.set_f32(0, value)
  let value = m_dimension_builders_dp_prop_builder__set_value.invoke_obj(
    self.0,
    args,
  )
  m_dimension_builders_dp_prop_builder__set_value.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      DimensionBuilders_DpProp_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DimensionBuilders_DpProp_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] DimensionBuilders_DpProp_Builder::cast(
  obj : T,
) -> DimensionBuilders_DpProp_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
