///|
/// java: androidx.wear.protolayout.proto.DimensionProto$WrappedDimensionPropOrBuilder
/// shell: name only
pub struct DimensionProto_WrappedDimensionPropOrBuilder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DimensionProto_WrappedDimensionPropOrBuilder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DimensionProto_WrappedDimensionPropOrBuilder with fn from_jobject(
  obj,
) {
  DimensionProto_WrappedDimensionPropOrBuilder(obj)
}

///|
pub impl @JniRuntime.JavaObject for DimensionProto_WrappedDimensionPropOrBuilder with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/proto/DimensionProto$WrappedDimensionPropOrBuilder",
  )
}

///|
pub impl Eq for DimensionProto_WrappedDimensionPropOrBuilder with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for DimensionProto_WrappedDimensionPropOrBuilder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DimensionProto_WrappedDimensionPropOrBuilder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DimensionProto_WrappedDimensionPropOrBuilder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DimensionProto_WrappedDimensionPropOrBuilder with Eq::{
  equal,
  not_equal,
}

///|
pub extend DimensionProto_WrappedDimensionPropOrBuilder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend DimensionProto_WrappedDimensionPropOrBuilder with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for DimensionProto_WrappedDimensionPropOrBuilder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "DimensionProto_WrappedDimensionPropOrBuilder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DimensionProto_WrappedDimensionPropOrBuilder with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsDimensionProto_WrappedDimensionPropOrBuilder {
  fn as_dimension_proto_wrapped_dimension_prop_or_builder(Self) -> DimensionProto_WrappedDimensionPropOrBuilder
}

///|
pub impl IsDimensionProto_WrappedDimensionPropOrBuilder for DimensionProto_WrappedDimensionPropOrBuilder with fn as_dimension_proto_wrapped_dimension_prop_or_builder(
  self,
) {
  self
}

///|
pub extend DimensionProto_WrappedDimensionPropOrBuilder with IsDimensionProto_WrappedDimensionPropOrBuilder::{
  as_dimension_proto_wrapped_dimension_prop_or_builder,
}
