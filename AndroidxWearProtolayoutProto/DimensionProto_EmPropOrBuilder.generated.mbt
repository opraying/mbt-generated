///|
/// java: androidx.wear.protolayout.proto.DimensionProto$EmPropOrBuilder
/// shell: name only
pub struct DimensionProto_EmPropOrBuilder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DimensionProto_EmPropOrBuilder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DimensionProto_EmPropOrBuilder with fn from_jobject(
  obj,
) {
  DimensionProto_EmPropOrBuilder(obj)
}

///|
pub impl @JniRuntime.JavaObject for DimensionProto_EmPropOrBuilder with fn static_class_name() {
  Some(b"androidx/wear/protolayout/proto/DimensionProto$EmPropOrBuilder")
}

///|
pub impl Eq for DimensionProto_EmPropOrBuilder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DimensionProto_EmPropOrBuilder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DimensionProto_EmPropOrBuilder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DimensionProto_EmPropOrBuilder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DimensionProto_EmPropOrBuilder with Eq::{equal, not_equal}

///|
pub extend DimensionProto_EmPropOrBuilder with Hash::{hash_combine, hash}

///|
pub extend DimensionProto_EmPropOrBuilder with Show::{output, to_string}

///|
pub impl @debug.Debug for DimensionProto_EmPropOrBuilder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DimensionProto_EmPropOrBuilder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DimensionProto_EmPropOrBuilder with @debug.Debug::{to_repr}

///|
pub(open) trait IsDimensionProto_EmPropOrBuilder {
  fn as_dimension_proto_em_prop_or_builder(Self) -> DimensionProto_EmPropOrBuilder
}

///|
pub impl IsDimensionProto_EmPropOrBuilder for DimensionProto_EmPropOrBuilder with fn as_dimension_proto_em_prop_or_builder(
  self,
) {
  self
}

///|
pub extend DimensionProto_EmPropOrBuilder with IsDimensionProto_EmPropOrBuilder::{
  as_dimension_proto_em_prop_or_builder,
}
