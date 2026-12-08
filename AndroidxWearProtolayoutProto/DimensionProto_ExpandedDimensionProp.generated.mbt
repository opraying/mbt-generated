///|
/// java: androidx.wear.protolayout.proto.DimensionProto$ExpandedDimensionProp
/// shell: name only
pub struct DimensionProto_ExpandedDimensionProp(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DimensionProto_ExpandedDimensionProp with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DimensionProto_ExpandedDimensionProp with fn from_jobject(
  obj,
) {
  DimensionProto_ExpandedDimensionProp(obj)
}

///|
pub impl @JniRuntime.JavaObject for DimensionProto_ExpandedDimensionProp with fn static_class_name() {
  Some(b"androidx/wear/protolayout/proto/DimensionProto$ExpandedDimensionProp")
}

///|
pub impl Eq for DimensionProto_ExpandedDimensionProp with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DimensionProto_ExpandedDimensionProp with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DimensionProto_ExpandedDimensionProp with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DimensionProto_ExpandedDimensionProp with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DimensionProto_ExpandedDimensionProp with Eq::{equal, not_equal}

///|
pub extend DimensionProto_ExpandedDimensionProp with Hash::{hash_combine, hash}

///|
pub extend DimensionProto_ExpandedDimensionProp with Show::{output, to_string}

///|
pub impl @debug.Debug for DimensionProto_ExpandedDimensionProp with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "DimensionProto_ExpandedDimensionProp",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DimensionProto_ExpandedDimensionProp with @debug.Debug::{to_repr}

///|
pub(open) trait IsDimensionProto_ExpandedDimensionProp {
  fn as_dimension_proto_expanded_dimension_prop(Self) -> DimensionProto_ExpandedDimensionProp
}

///|
pub impl IsDimensionProto_ExpandedDimensionProp for DimensionProto_ExpandedDimensionProp with fn as_dimension_proto_expanded_dimension_prop(
  self,
) {
  self
}

///|
pub extend DimensionProto_ExpandedDimensionProp with IsDimensionProto_ExpandedDimensionProp::{
  as_dimension_proto_expanded_dimension_prop,
}

///|
pub impl IsDimensionProto_ExpandedDimensionPropOrBuilder for DimensionProto_ExpandedDimensionProp with fn as_dimension_proto_expanded_dimension_prop_or_builder(
  self,
) {
  DimensionProto_ExpandedDimensionPropOrBuilder::from_jobject(self.0)
}

///|
pub extend DimensionProto_ExpandedDimensionProp with IsDimensionProto_ExpandedDimensionPropOrBuilder::{
  as_dimension_proto_expanded_dimension_prop_or_builder,
}
