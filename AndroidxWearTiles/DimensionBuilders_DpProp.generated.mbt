///|
/// A type for linear dimensions, measured in dp.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/DimensionBuilders.DpProp>
/// java: androidx.wear.tiles.DimensionBuilders$DpProp
pub struct DimensionBuilders_DpProp(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DimensionBuilders_DpProp with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DimensionBuilders_DpProp with fn from_jobject(
  obj,
) {
  DimensionBuilders_DpProp(obj)
}

///|
pub impl @JniRuntime.JavaObject for DimensionBuilders_DpProp with fn static_class_name() {
  Some(b"androidx/wear/tiles/DimensionBuilders$DpProp")
}

///|
pub impl Eq for DimensionBuilders_DpProp with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DimensionBuilders_DpProp with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DimensionBuilders_DpProp with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DimensionBuilders_DpProp with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DimensionBuilders_DpProp with Eq::{equal, not_equal}

///|
pub extend DimensionBuilders_DpProp with Hash::{hash_combine, hash}

///|
pub extend DimensionBuilders_DpProp with Show::{output, to_string}

///|
pub impl @debug.Debug for DimensionBuilders_DpProp with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DimensionBuilders_DpProp",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DimensionBuilders_DpProp with @debug.Debug::{to_repr}

///|
pub(open) trait IsDimensionBuilders_DpProp {
  fn as_dimension_builders_dp_prop(Self) -> DimensionBuilders_DpProp
}

///|
pub impl IsDimensionBuilders_DpProp for DimensionBuilders_DpProp with fn as_dimension_builders_dp_prop(
  self,
) {
  self
}

///|
pub extend DimensionBuilders_DpProp with IsDimensionBuilders_DpProp::{
  as_dimension_builders_dp_prop,
}

///|
pub impl IsDimensionBuilders_ContainerDimension for DimensionBuilders_DpProp with fn as_dimension_builders_container_dimension(
  self,
) {
  DimensionBuilders_ContainerDimension::from_jobject(self.0)
}

///|
pub extend DimensionBuilders_DpProp with IsDimensionBuilders_ContainerDimension::{
  as_dimension_builders_container_dimension,
}

///|
pub impl IsDimensionBuilders_ImageDimension for DimensionBuilders_DpProp with fn as_dimension_builders_image_dimension(
  self,
) {
  DimensionBuilders_ImageDimension::from_jobject(self.0)
}

///|
pub extend DimensionBuilders_DpProp with IsDimensionBuilders_ImageDimension::{
  as_dimension_builders_image_dimension,
}

///|
pub impl IsDimensionBuilders_SpacerDimension for DimensionBuilders_DpProp with fn as_dimension_builders_spacer_dimension(
  self,
) {
  DimensionBuilders_SpacerDimension::from_jobject(self.0)
}

///|
pub extend DimensionBuilders_DpProp with IsDimensionBuilders_SpacerDimension::{
  as_dimension_builders_spacer_dimension,
}

///|
pub impl @JavaLang.IsObject for DimensionBuilders_DpProp with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DimensionBuilders_DpProp with @JavaLang.IsObject::{as_object}

///|
let m_dimension_builders_dp_prop__fingerprint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/DimensionBuilders$DpProp", b"getFingerprint", b"()Landroidx/wear/protolayout/expression/Fingerprint;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/DimensionBuilders.DpProp#getFingerprint()>
pub fn DimensionBuilders_DpProp::fingerprint(
  self : DimensionBuilders_DpProp,
) -> @AndroidxWearProtolayoutExpression.Fingerprint? {
  let value = m_dimension_builders_dp_prop__fingerprint.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) =>
      Some(@AndroidxWearProtolayoutExpression.Fingerprint::from_jobject(obj))
  }
}

///|
let m_dimension_builders_dp_prop__to_container_dimension_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/DimensionBuilders$DpProp", b"toContainerDimensionProto",
  b"()Landroidx/wear/protolayout/proto/DimensionProto$ContainerDimension;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/DimensionBuilders.DpProp#toContainerDimensionProto()>
pub fn DimensionBuilders_DpProp::to_container_dimension_proto(
  self : DimensionBuilders_DpProp,
) -> @AndroidxWearProtolayoutProto.DimensionProto_ContainerDimension {
  let value = m_dimension_builders_dp_prop__to_container_dimension_proto.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxWearProtolayoutProto.DimensionProto_ContainerDimension::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @AndroidxWearProtolayoutProto.DimensionProto_ContainerDimension::from_jobject(
        obj,
      )
  }
}

///|
let m_dimension_builders_dp_prop__to_image_dimension_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/DimensionBuilders$DpProp", b"toImageDimensionProto", b"()Landroidx/wear/protolayout/proto/DimensionProto$ImageDimension;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/DimensionBuilders.DpProp#toImageDimensionProto()>
pub fn DimensionBuilders_DpProp::to_image_dimension_proto(
  self : DimensionBuilders_DpProp,
) -> @AndroidxWearProtolayoutProto.DimensionProto_ImageDimension {
  let value = m_dimension_builders_dp_prop__to_image_dimension_proto.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxWearProtolayoutProto.DimensionProto_ImageDimension::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @AndroidxWearProtolayoutProto.DimensionProto_ImageDimension::from_jobject(
        obj,
      )
  }
}

///|
let m_dimension_builders_dp_prop__to_spacer_dimension_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/DimensionBuilders$DpProp", b"toSpacerDimensionProto", b"()Landroidx/wear/protolayout/proto/DimensionProto$SpacerDimension;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/DimensionBuilders.DpProp#toSpacerDimensionProto()>
pub fn DimensionBuilders_DpProp::to_spacer_dimension_proto(
  self : DimensionBuilders_DpProp,
) -> @AndroidxWearProtolayoutProto.DimensionProto_SpacerDimension {
  let value = m_dimension_builders_dp_prop__to_spacer_dimension_proto.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxWearProtolayoutProto.DimensionProto_SpacerDimension::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @AndroidxWearProtolayoutProto.DimensionProto_SpacerDimension::from_jobject(
        obj,
      )
  }
}

///|
let m_dimension_builders_dp_prop__value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/DimensionBuilders$DpProp", b"getValue", b"()F", false,
)

///|
/// Gets the value, in dp.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/DimensionBuilders.DpProp#getValue()>
pub fn DimensionBuilders_DpProp::value(
  self : DimensionBuilders_DpProp,
) -> Float {
  let value = m_dimension_builders_dp_prop__value.invoke_f32_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] DimensionBuilders_DpProp::cast(
  obj : T,
) -> DimensionBuilders_DpProp? {
  @JniRuntime.cast(obj.as_jobject())
}
