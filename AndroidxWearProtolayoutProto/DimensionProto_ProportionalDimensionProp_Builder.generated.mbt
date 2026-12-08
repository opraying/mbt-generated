///|
/// java: androidx.wear.protolayout.proto.DimensionProto$ProportionalDimensionProp$Builder
/// shell: name only
pub struct DimensionProto_ProportionalDimensionProp_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DimensionProto_ProportionalDimensionProp_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DimensionProto_ProportionalDimensionProp_Builder with fn from_jobject(
  obj,
) {
  DimensionProto_ProportionalDimensionProp_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for DimensionProto_ProportionalDimensionProp_Builder with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/proto/DimensionProto$ProportionalDimensionProp$Builder",
  )
}

///|
pub impl Eq for DimensionProto_ProportionalDimensionProp_Builder with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for DimensionProto_ProportionalDimensionProp_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DimensionProto_ProportionalDimensionProp_Builder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DimensionProto_ProportionalDimensionProp_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DimensionProto_ProportionalDimensionProp_Builder with Eq::{
  equal,
  not_equal,
}

///|
pub extend DimensionProto_ProportionalDimensionProp_Builder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend DimensionProto_ProportionalDimensionProp_Builder with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for DimensionProto_ProportionalDimensionProp_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "DimensionProto_ProportionalDimensionProp_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DimensionProto_ProportionalDimensionProp_Builder with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsDimensionProto_ProportionalDimensionProp_Builder {
  fn as_dimension_proto_proportional_dimension_prop_builder(Self) -> DimensionProto_ProportionalDimensionProp_Builder
}

///|
pub impl IsDimensionProto_ProportionalDimensionProp_Builder for DimensionProto_ProportionalDimensionProp_Builder with fn as_dimension_proto_proportional_dimension_prop_builder(
  self,
) {
  self
}

///|
pub extend DimensionProto_ProportionalDimensionProp_Builder with IsDimensionProto_ProportionalDimensionProp_Builder::{
  as_dimension_proto_proportional_dimension_prop_builder,
}

///|
pub impl IsDimensionProto_ProportionalDimensionPropOrBuilder for DimensionProto_ProportionalDimensionProp_Builder with fn as_dimension_proto_proportional_dimension_prop_or_builder(
  self,
) {
  DimensionProto_ProportionalDimensionPropOrBuilder::from_jobject(self.0)
}

///|
pub extend DimensionProto_ProportionalDimensionProp_Builder with IsDimensionProto_ProportionalDimensionPropOrBuilder::{
  as_dimension_proto_proportional_dimension_prop_or_builder,
}
