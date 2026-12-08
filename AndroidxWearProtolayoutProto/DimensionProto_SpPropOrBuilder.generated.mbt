///|
/// java: androidx.wear.protolayout.proto.DimensionProto$SpPropOrBuilder
/// shell: name only
pub struct DimensionProto_SpPropOrBuilder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DimensionProto_SpPropOrBuilder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DimensionProto_SpPropOrBuilder with fn from_jobject(
  obj,
) {
  DimensionProto_SpPropOrBuilder(obj)
}

///|
pub impl @JniRuntime.JavaObject for DimensionProto_SpPropOrBuilder with fn static_class_name() {
  Some(b"androidx/wear/protolayout/proto/DimensionProto$SpPropOrBuilder")
}

///|
pub impl Eq for DimensionProto_SpPropOrBuilder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DimensionProto_SpPropOrBuilder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DimensionProto_SpPropOrBuilder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DimensionProto_SpPropOrBuilder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DimensionProto_SpPropOrBuilder with Eq::{equal, not_equal}

///|
pub extend DimensionProto_SpPropOrBuilder with Hash::{hash_combine, hash}

///|
pub extend DimensionProto_SpPropOrBuilder with Show::{output, to_string}

///|
pub impl @debug.Debug for DimensionProto_SpPropOrBuilder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DimensionProto_SpPropOrBuilder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DimensionProto_SpPropOrBuilder with @debug.Debug::{to_repr}

///|
pub(open) trait IsDimensionProto_SpPropOrBuilder {
  fn as_dimension_proto_sp_prop_or_builder(Self) -> DimensionProto_SpPropOrBuilder
}

///|
pub impl IsDimensionProto_SpPropOrBuilder for DimensionProto_SpPropOrBuilder with fn as_dimension_proto_sp_prop_or_builder(
  self,
) {
  self
}

///|
pub extend DimensionProto_SpPropOrBuilder with IsDimensionProto_SpPropOrBuilder::{
  as_dimension_proto_sp_prop_or_builder,
}
