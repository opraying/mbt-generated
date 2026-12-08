///|
/// java: androidx.wear.protolayout.proto.DimensionProto$ContainerDimensionOrBuilder
/// shell: name only
pub struct DimensionProto_ContainerDimensionOrBuilder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DimensionProto_ContainerDimensionOrBuilder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DimensionProto_ContainerDimensionOrBuilder with fn from_jobject(
  obj,
) {
  DimensionProto_ContainerDimensionOrBuilder(obj)
}

///|
pub impl @JniRuntime.JavaObject for DimensionProto_ContainerDimensionOrBuilder with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/proto/DimensionProto$ContainerDimensionOrBuilder",
  )
}

///|
pub impl Eq for DimensionProto_ContainerDimensionOrBuilder with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for DimensionProto_ContainerDimensionOrBuilder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DimensionProto_ContainerDimensionOrBuilder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DimensionProto_ContainerDimensionOrBuilder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DimensionProto_ContainerDimensionOrBuilder with Eq::{
  equal,
  not_equal,
}

///|
pub extend DimensionProto_ContainerDimensionOrBuilder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend DimensionProto_ContainerDimensionOrBuilder with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for DimensionProto_ContainerDimensionOrBuilder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "DimensionProto_ContainerDimensionOrBuilder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DimensionProto_ContainerDimensionOrBuilder with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsDimensionProto_ContainerDimensionOrBuilder {
  fn as_dimension_proto_container_dimension_or_builder(Self) -> DimensionProto_ContainerDimensionOrBuilder
}

///|
pub impl IsDimensionProto_ContainerDimensionOrBuilder for DimensionProto_ContainerDimensionOrBuilder with fn as_dimension_proto_container_dimension_or_builder(
  self,
) {
  self
}

///|
pub extend DimensionProto_ContainerDimensionOrBuilder with IsDimensionProto_ContainerDimensionOrBuilder::{
  as_dimension_proto_container_dimension_or_builder,
}
