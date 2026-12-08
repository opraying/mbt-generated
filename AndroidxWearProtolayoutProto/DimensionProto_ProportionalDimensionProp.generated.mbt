///|
/// java: androidx.wear.protolayout.proto.DimensionProto$ProportionalDimensionProp
/// shell: name only
pub struct DimensionProto_ProportionalDimensionProp(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DimensionProto_ProportionalDimensionProp with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DimensionProto_ProportionalDimensionProp with fn from_jobject(
  obj,
) {
  DimensionProto_ProportionalDimensionProp(obj)
}

///|
pub impl @JniRuntime.JavaObject for DimensionProto_ProportionalDimensionProp with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/proto/DimensionProto$ProportionalDimensionProp",
  )
}

///|
pub impl Eq for DimensionProto_ProportionalDimensionProp with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for DimensionProto_ProportionalDimensionProp with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DimensionProto_ProportionalDimensionProp with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DimensionProto_ProportionalDimensionProp with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DimensionProto_ProportionalDimensionProp with Eq::{equal, not_equal}

///|
pub extend DimensionProto_ProportionalDimensionProp with Hash::{
  hash_combine,
  hash,
}

///|
pub extend DimensionProto_ProportionalDimensionProp with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for DimensionProto_ProportionalDimensionProp with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "DimensionProto_ProportionalDimensionProp",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DimensionProto_ProportionalDimensionProp with @debug.Debug::{to_repr}

///|
pub(open) trait IsDimensionProto_ProportionalDimensionProp {
  fn as_dimension_proto_proportional_dimension_prop(Self) -> DimensionProto_ProportionalDimensionProp
}

///|
pub impl IsDimensionProto_ProportionalDimensionProp for DimensionProto_ProportionalDimensionProp with fn as_dimension_proto_proportional_dimension_prop(
  self,
) {
  self
}

///|
pub extend DimensionProto_ProportionalDimensionProp with IsDimensionProto_ProportionalDimensionProp::{
  as_dimension_proto_proportional_dimension_prop,
}

///|
pub impl IsDimensionProto_ProportionalDimensionPropOrBuilder for DimensionProto_ProportionalDimensionProp with fn as_dimension_proto_proportional_dimension_prop_or_builder(
  self,
) {
  DimensionProto_ProportionalDimensionPropOrBuilder::from_jobject(self.0)
}

///|
pub extend DimensionProto_ProportionalDimensionProp with IsDimensionProto_ProportionalDimensionPropOrBuilder::{
  as_dimension_proto_proportional_dimension_prop_or_builder,
}
