///|
/// java: androidx.wear.protolayout.proto.DimensionProto$ExpandedDimensionPropOrBuilder
/// shell: name only
pub struct DimensionProto_ExpandedDimensionPropOrBuilder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DimensionProto_ExpandedDimensionPropOrBuilder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DimensionProto_ExpandedDimensionPropOrBuilder with fn from_jobject(
  obj,
) {
  DimensionProto_ExpandedDimensionPropOrBuilder(obj)
}

///|
pub impl @JniRuntime.JavaObject for DimensionProto_ExpandedDimensionPropOrBuilder with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/proto/DimensionProto$ExpandedDimensionPropOrBuilder",
  )
}

///|
pub impl Eq for DimensionProto_ExpandedDimensionPropOrBuilder with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for DimensionProto_ExpandedDimensionPropOrBuilder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DimensionProto_ExpandedDimensionPropOrBuilder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DimensionProto_ExpandedDimensionPropOrBuilder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DimensionProto_ExpandedDimensionPropOrBuilder with Eq::{
  equal,
  not_equal,
}

///|
pub extend DimensionProto_ExpandedDimensionPropOrBuilder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend DimensionProto_ExpandedDimensionPropOrBuilder with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for DimensionProto_ExpandedDimensionPropOrBuilder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "DimensionProto_ExpandedDimensionPropOrBuilder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DimensionProto_ExpandedDimensionPropOrBuilder with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsDimensionProto_ExpandedDimensionPropOrBuilder {
  fn as_dimension_proto_expanded_dimension_prop_or_builder(Self) -> DimensionProto_ExpandedDimensionPropOrBuilder
}

///|
pub impl IsDimensionProto_ExpandedDimensionPropOrBuilder for DimensionProto_ExpandedDimensionPropOrBuilder with fn as_dimension_proto_expanded_dimension_prop_or_builder(
  self,
) {
  self
}

///|
pub extend DimensionProto_ExpandedDimensionPropOrBuilder with IsDimensionProto_ExpandedDimensionPropOrBuilder::{
  as_dimension_proto_expanded_dimension_prop_or_builder,
}
