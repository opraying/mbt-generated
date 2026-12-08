///|
/// Builder for `ProportionalDimensionProp`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/DimensionBuilders.ProportionalDimensionProp.Builder>
/// java: androidx.wear.protolayout.DimensionBuilders$ProportionalDimensionProp$Builder
pub struct DimensionBuilders_ProportionalDimensionProp_Builder(
  @JniRuntime.JObject,
)

///|
pub impl @JniRuntime.JavaObject for DimensionBuilders_ProportionalDimensionProp_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DimensionBuilders_ProportionalDimensionProp_Builder with fn from_jobject(
  obj,
) {
  DimensionBuilders_ProportionalDimensionProp_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for DimensionBuilders_ProportionalDimensionProp_Builder with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/DimensionBuilders$ProportionalDimensionProp$Builder",
  )
}

///|
pub impl Eq for DimensionBuilders_ProportionalDimensionProp_Builder with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for DimensionBuilders_ProportionalDimensionProp_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DimensionBuilders_ProportionalDimensionProp_Builder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DimensionBuilders_ProportionalDimensionProp_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DimensionBuilders_ProportionalDimensionProp_Builder with Eq::{
  equal,
  not_equal,
}

///|
pub extend DimensionBuilders_ProportionalDimensionProp_Builder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend DimensionBuilders_ProportionalDimensionProp_Builder with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for DimensionBuilders_ProportionalDimensionProp_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "DimensionBuilders_ProportionalDimensionProp_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DimensionBuilders_ProportionalDimensionProp_Builder with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsDimensionBuilders_ProportionalDimensionProp_Builder {
  fn as_dimension_builders_proportional_dimension_prop_builder(Self) -> DimensionBuilders_ProportionalDimensionProp_Builder
}

///|
pub impl IsDimensionBuilders_ProportionalDimensionProp_Builder for DimensionBuilders_ProportionalDimensionProp_Builder with fn as_dimension_builders_proportional_dimension_prop_builder(
  self,
) {
  self
}

///|
pub extend DimensionBuilders_ProportionalDimensionProp_Builder with IsDimensionBuilders_ProportionalDimensionProp_Builder::{
  as_dimension_builders_proportional_dimension_prop_builder,
}

///|
pub impl IsDimensionBuilders_ImageDimension_Builder for DimensionBuilders_ProportionalDimensionProp_Builder with fn as_dimension_builders_image_dimension_builder(
  self,
) {
  DimensionBuilders_ImageDimension_Builder::from_jobject(self.0)
}

///|
pub extend DimensionBuilders_ProportionalDimensionProp_Builder with IsDimensionBuilders_ImageDimension_Builder::{
  as_dimension_builders_image_dimension_builder,
}

///|
pub impl @JavaLang.IsObject for DimensionBuilders_ProportionalDimensionProp_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DimensionBuilders_ProportionalDimensionProp_Builder with @JavaLang.IsObject::{
  as_object,
}

///|
let m_dimension_builders_proportional_dimension_prop_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/DimensionBuilders$ProportionalDimensionProp$Builder",
  b"build", b"()Landroidx/wear/protolayout/DimensionBuilders$ProportionalDimensionProp;",
  false,
)

///|
/// Builds an instance from accumulated values.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/DimensionBuilders.ProportionalDimensionProp.Builder#build()>
pub fn DimensionBuilders_ProportionalDimensionProp_Builder::build(
  self : DimensionBuilders_ProportionalDimensionProp_Builder,
) -> DimensionBuilders_ProportionalDimensionProp {
  let value = m_dimension_builders_proportional_dimension_prop_builder__build.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      DimensionBuilders_ProportionalDimensionProp::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => DimensionBuilders_ProportionalDimensionProp::from_jobject(obj)
  }
}

///|
let m_dimension_builders_proportional_dimension_prop_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/DimensionBuilders$ProportionalDimensionProp$Builder",
  b"<init>", b"()V", false,
)

///|
/// Creates an instance of `Builder`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/DimensionBuilders.ProportionalDimensionProp.Builder#Builder()>
pub fn DimensionBuilders_ProportionalDimensionProp_Builder::new() -> DimensionBuilders_ProportionalDimensionProp_Builder {
  let made = m_dimension_builders_proportional_dimension_prop_builder__new.invoke_new_0()
  match made {
    Some(obj) =>
      DimensionBuilders_ProportionalDimensionProp_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      DimensionBuilders_ProportionalDimensionProp_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_dimension_builders_proportional_dimension_prop_builder__set_aspect_ratio_height : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/DimensionBuilders$ProportionalDimensionProp$Builder",
  b"setAspectRatioHeight", b"(I)Landroidx/wear/protolayout/DimensionBuilders$ProportionalDimensionProp$Builder;",
  false,
)

///|
/// Sets the height to be used when calculating the aspect ratio ratio to preserve.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/DimensionBuilders.ProportionalDimensionProp.Builder#setAspectRatioHeight(int)>
pub fn DimensionBuilders_ProportionalDimensionProp_Builder::set_aspect_ratio_height(
  self : DimensionBuilders_ProportionalDimensionProp_Builder,
  aspect_ratio_height : Int32,
) -> DimensionBuilders_ProportionalDimensionProp_Builder {
  let value = m_dimension_builders_proportional_dimension_prop_builder__set_aspect_ratio_height.invoke_obj_i32(
    self.0,
    aspect_ratio_height,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      DimensionBuilders_ProportionalDimensionProp_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      DimensionBuilders_ProportionalDimensionProp_Builder::from_jobject(obj)
  }
}

///|
let m_dimension_builders_proportional_dimension_prop_builder__set_aspect_ratio_width : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/DimensionBuilders$ProportionalDimensionProp$Builder",
  b"setAspectRatioWidth", b"(I)Landroidx/wear/protolayout/DimensionBuilders$ProportionalDimensionProp$Builder;",
  false,
)

///|
/// Sets the width to be used when calculating the aspect ratio to preserve.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/DimensionBuilders.ProportionalDimensionProp.Builder#setAspectRatioWidth(int)>
pub fn DimensionBuilders_ProportionalDimensionProp_Builder::set_aspect_ratio_width(
  self : DimensionBuilders_ProportionalDimensionProp_Builder,
  aspect_ratio_width : Int32,
) -> DimensionBuilders_ProportionalDimensionProp_Builder {
  let value = m_dimension_builders_proportional_dimension_prop_builder__set_aspect_ratio_width.invoke_obj_i32(
    self.0,
    aspect_ratio_width,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      DimensionBuilders_ProportionalDimensionProp_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      DimensionBuilders_ProportionalDimensionProp_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] DimensionBuilders_ProportionalDimensionProp_Builder::cast(
  obj : T,
) -> DimensionBuilders_ProportionalDimensionProp_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
