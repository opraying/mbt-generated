///|
/// java: androidx.wear.protolayout.proto.DimensionProto$DpPropOrBuilder
/// shell: name only
pub struct DimensionProto_DpPropOrBuilder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DimensionProto_DpPropOrBuilder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DimensionProto_DpPropOrBuilder with fn from_jobject(
  obj,
) {
  DimensionProto_DpPropOrBuilder(obj)
}

///|
pub impl @JniRuntime.JavaObject for DimensionProto_DpPropOrBuilder with fn static_class_name() {
  Some(b"androidx/wear/protolayout/proto/DimensionProto$DpPropOrBuilder")
}

///|
pub impl Eq for DimensionProto_DpPropOrBuilder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DimensionProto_DpPropOrBuilder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DimensionProto_DpPropOrBuilder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DimensionProto_DpPropOrBuilder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DimensionProto_DpPropOrBuilder with Eq::{equal, not_equal}

///|
pub extend DimensionProto_DpPropOrBuilder with Hash::{hash_combine, hash}

///|
pub extend DimensionProto_DpPropOrBuilder with Show::{output, to_string}

///|
pub impl @debug.Debug for DimensionProto_DpPropOrBuilder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DimensionProto_DpPropOrBuilder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DimensionProto_DpPropOrBuilder with @debug.Debug::{to_repr}

///|
pub(open) trait IsDimensionProto_DpPropOrBuilder {
  fn as_dimension_proto_dp_prop_or_builder(Self) -> DimensionProto_DpPropOrBuilder
}

///|
pub impl IsDimensionProto_DpPropOrBuilder for DimensionProto_DpPropOrBuilder with fn as_dimension_proto_dp_prop_or_builder(
  self,
) {
  self
}

///|
pub extend DimensionProto_DpPropOrBuilder with IsDimensionProto_DpPropOrBuilder::{
  as_dimension_proto_dp_prop_or_builder,
}
