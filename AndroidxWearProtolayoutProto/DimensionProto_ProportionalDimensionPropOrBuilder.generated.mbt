///|
/// java: androidx.wear.protolayout.proto.DimensionProto$ProportionalDimensionPropOrBuilder
/// shell: name only
pub struct DimensionProto_ProportionalDimensionPropOrBuilder(
  @JniRuntime.JObject,
)

///|
pub impl @JniRuntime.JavaObject for DimensionProto_ProportionalDimensionPropOrBuilder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DimensionProto_ProportionalDimensionPropOrBuilder with fn from_jobject(
  obj,
) {
  DimensionProto_ProportionalDimensionPropOrBuilder(obj)
}

///|
pub impl @JniRuntime.JavaObject for DimensionProto_ProportionalDimensionPropOrBuilder with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/proto/DimensionProto$ProportionalDimensionPropOrBuilder",
  )
}

///|
pub impl Eq for DimensionProto_ProportionalDimensionPropOrBuilder with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for DimensionProto_ProportionalDimensionPropOrBuilder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DimensionProto_ProportionalDimensionPropOrBuilder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DimensionProto_ProportionalDimensionPropOrBuilder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DimensionProto_ProportionalDimensionPropOrBuilder with Eq::{
  equal,
  not_equal,
}

///|
pub extend DimensionProto_ProportionalDimensionPropOrBuilder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend DimensionProto_ProportionalDimensionPropOrBuilder with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for DimensionProto_ProportionalDimensionPropOrBuilder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "DimensionProto_ProportionalDimensionPropOrBuilder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DimensionProto_ProportionalDimensionPropOrBuilder with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsDimensionProto_ProportionalDimensionPropOrBuilder {
  fn as_dimension_proto_proportional_dimension_prop_or_builder(Self) -> DimensionProto_ProportionalDimensionPropOrBuilder
}

///|
pub impl IsDimensionProto_ProportionalDimensionPropOrBuilder for DimensionProto_ProportionalDimensionPropOrBuilder with fn as_dimension_proto_proportional_dimension_prop_or_builder(
  self,
) {
  self
}

///|
pub extend DimensionProto_ProportionalDimensionPropOrBuilder with IsDimensionProto_ProportionalDimensionPropOrBuilder::{
  as_dimension_proto_proportional_dimension_prop_or_builder,
}
