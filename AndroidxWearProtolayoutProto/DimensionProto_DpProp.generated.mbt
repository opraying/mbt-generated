///|
/// java: androidx.wear.protolayout.proto.DimensionProto$DpProp
/// shell: name only
pub struct DimensionProto_DpProp(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DimensionProto_DpProp with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DimensionProto_DpProp with fn from_jobject(
  obj,
) {
  DimensionProto_DpProp(obj)
}

///|
pub impl @JniRuntime.JavaObject for DimensionProto_DpProp with fn static_class_name() {
  Some(b"androidx/wear/protolayout/proto/DimensionProto$DpProp")
}

///|
pub impl Eq for DimensionProto_DpProp with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DimensionProto_DpProp with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DimensionProto_DpProp with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DimensionProto_DpProp with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DimensionProto_DpProp with Eq::{equal, not_equal}

///|
pub extend DimensionProto_DpProp with Hash::{hash_combine, hash}

///|
pub extend DimensionProto_DpProp with Show::{output, to_string}

///|
pub impl @debug.Debug for DimensionProto_DpProp with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DimensionProto_DpProp",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DimensionProto_DpProp with @debug.Debug::{to_repr}

///|
pub(open) trait IsDimensionProto_DpProp {
  fn as_dimension_proto_dp_prop(Self) -> DimensionProto_DpProp
}

///|
pub impl IsDimensionProto_DpProp for DimensionProto_DpProp with fn as_dimension_proto_dp_prop(
  self,
) {
  self
}

///|
pub extend DimensionProto_DpProp with IsDimensionProto_DpProp::{
  as_dimension_proto_dp_prop,
}

///|
pub impl IsDimensionProto_DpPropOrBuilder for DimensionProto_DpProp with fn as_dimension_proto_dp_prop_or_builder(
  self,
) {
  DimensionProto_DpPropOrBuilder::from_jobject(self.0)
}

///|
pub extend DimensionProto_DpProp with IsDimensionProto_DpPropOrBuilder::{
  as_dimension_proto_dp_prop_or_builder,
}
