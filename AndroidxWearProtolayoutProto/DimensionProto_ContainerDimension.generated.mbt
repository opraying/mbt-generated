///|
/// java: androidx.wear.protolayout.proto.DimensionProto$ContainerDimension
/// shell: name only
pub struct DimensionProto_ContainerDimension(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DimensionProto_ContainerDimension with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DimensionProto_ContainerDimension with fn from_jobject(
  obj,
) {
  DimensionProto_ContainerDimension(obj)
}

///|
pub impl @JniRuntime.JavaObject for DimensionProto_ContainerDimension with fn static_class_name() {
  Some(b"androidx/wear/protolayout/proto/DimensionProto$ContainerDimension")
}

///|
pub impl Eq for DimensionProto_ContainerDimension with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DimensionProto_ContainerDimension with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DimensionProto_ContainerDimension with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DimensionProto_ContainerDimension with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DimensionProto_ContainerDimension with Eq::{equal, not_equal}

///|
pub extend DimensionProto_ContainerDimension with Hash::{hash_combine, hash}

///|
pub extend DimensionProto_ContainerDimension with Show::{output, to_string}

///|
pub impl @debug.Debug for DimensionProto_ContainerDimension with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "DimensionProto_ContainerDimension",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DimensionProto_ContainerDimension with @debug.Debug::{to_repr}

///|
pub(open) trait IsDimensionProto_ContainerDimension {
  fn as_dimension_proto_container_dimension(Self) -> DimensionProto_ContainerDimension
}

///|
pub impl IsDimensionProto_ContainerDimension for DimensionProto_ContainerDimension with fn as_dimension_proto_container_dimension(
  self,
) {
  self
}

///|
pub extend DimensionProto_ContainerDimension with IsDimensionProto_ContainerDimension::{
  as_dimension_proto_container_dimension,
}

///|
pub impl IsDimensionProto_ContainerDimensionOrBuilder for DimensionProto_ContainerDimension with fn as_dimension_proto_container_dimension_or_builder(
  self,
) {
  DimensionProto_ContainerDimensionOrBuilder::from_jobject(self.0)
}

///|
pub extend DimensionProto_ContainerDimension with IsDimensionProto_ContainerDimensionOrBuilder::{
  as_dimension_proto_container_dimension_or_builder,
}
