///|
/// java: androidx.wear.protolayout.proto.DimensionProto$DegreesPropOrBuilder
/// shell: name only
pub struct DimensionProto_DegreesPropOrBuilder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DimensionProto_DegreesPropOrBuilder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DimensionProto_DegreesPropOrBuilder with fn from_jobject(
  obj,
) {
  DimensionProto_DegreesPropOrBuilder(obj)
}

///|
pub impl @JniRuntime.JavaObject for DimensionProto_DegreesPropOrBuilder with fn static_class_name() {
  Some(b"androidx/wear/protolayout/proto/DimensionProto$DegreesPropOrBuilder")
}

///|
pub impl Eq for DimensionProto_DegreesPropOrBuilder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DimensionProto_DegreesPropOrBuilder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DimensionProto_DegreesPropOrBuilder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DimensionProto_DegreesPropOrBuilder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DimensionProto_DegreesPropOrBuilder with Eq::{equal, not_equal}

///|
pub extend DimensionProto_DegreesPropOrBuilder with Hash::{hash_combine, hash}

///|
pub extend DimensionProto_DegreesPropOrBuilder with Show::{output, to_string}

///|
pub impl @debug.Debug for DimensionProto_DegreesPropOrBuilder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "DimensionProto_DegreesPropOrBuilder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DimensionProto_DegreesPropOrBuilder with @debug.Debug::{to_repr}

///|
pub(open) trait IsDimensionProto_DegreesPropOrBuilder {
  fn as_dimension_proto_degrees_prop_or_builder(Self) -> DimensionProto_DegreesPropOrBuilder
}

///|
pub impl IsDimensionProto_DegreesPropOrBuilder for DimensionProto_DegreesPropOrBuilder with fn as_dimension_proto_degrees_prop_or_builder(
  self,
) {
  self
}

///|
pub extend DimensionProto_DegreesPropOrBuilder with IsDimensionProto_DegreesPropOrBuilder::{
  as_dimension_proto_degrees_prop_or_builder,
}
