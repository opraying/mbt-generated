///|
/// java: androidx.wear.protolayout.proto.DimensionProto$EmProp
/// shell: name only
pub struct DimensionProto_EmProp(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DimensionProto_EmProp with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DimensionProto_EmProp with fn from_jobject(
  obj,
) {
  DimensionProto_EmProp(obj)
}

///|
pub impl @JniRuntime.JavaObject for DimensionProto_EmProp with fn static_class_name() {
  Some(b"androidx/wear/protolayout/proto/DimensionProto$EmProp")
}

///|
pub impl Eq for DimensionProto_EmProp with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DimensionProto_EmProp with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DimensionProto_EmProp with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DimensionProto_EmProp with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DimensionProto_EmProp with Eq::{equal, not_equal}

///|
pub extend DimensionProto_EmProp with Hash::{hash_combine, hash}

///|
pub extend DimensionProto_EmProp with Show::{output, to_string}

///|
pub impl @debug.Debug for DimensionProto_EmProp with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DimensionProto_EmProp",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DimensionProto_EmProp with @debug.Debug::{to_repr}

///|
pub(open) trait IsDimensionProto_EmProp {
  fn as_dimension_proto_em_prop(Self) -> DimensionProto_EmProp
}

///|
pub impl IsDimensionProto_EmProp for DimensionProto_EmProp with fn as_dimension_proto_em_prop(
  self,
) {
  self
}

///|
pub extend DimensionProto_EmProp with IsDimensionProto_EmProp::{
  as_dimension_proto_em_prop,
}

///|
pub impl IsDimensionProto_EmPropOrBuilder for DimensionProto_EmProp with fn as_dimension_proto_em_prop_or_builder(
  self,
) {
  DimensionProto_EmPropOrBuilder::from_jobject(self.0)
}

///|
pub extend DimensionProto_EmProp with IsDimensionProto_EmPropOrBuilder::{
  as_dimension_proto_em_prop_or_builder,
}
