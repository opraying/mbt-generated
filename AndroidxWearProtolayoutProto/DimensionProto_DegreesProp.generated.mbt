///|
/// java: androidx.wear.protolayout.proto.DimensionProto$DegreesProp
/// shell: name only
pub struct DimensionProto_DegreesProp(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DimensionProto_DegreesProp with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DimensionProto_DegreesProp with fn from_jobject(
  obj,
) {
  DimensionProto_DegreesProp(obj)
}

///|
pub impl @JniRuntime.JavaObject for DimensionProto_DegreesProp with fn static_class_name() {
  Some(b"androidx/wear/protolayout/proto/DimensionProto$DegreesProp")
}

///|
pub impl Eq for DimensionProto_DegreesProp with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DimensionProto_DegreesProp with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DimensionProto_DegreesProp with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DimensionProto_DegreesProp with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DimensionProto_DegreesProp with Eq::{equal, not_equal}

///|
pub extend DimensionProto_DegreesProp with Hash::{hash_combine, hash}

///|
pub extend DimensionProto_DegreesProp with Show::{output, to_string}

///|
pub impl @debug.Debug for DimensionProto_DegreesProp with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DimensionProto_DegreesProp",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DimensionProto_DegreesProp with @debug.Debug::{to_repr}

///|
pub(open) trait IsDimensionProto_DegreesProp {
  fn as_dimension_proto_degrees_prop(Self) -> DimensionProto_DegreesProp
}

///|
pub impl IsDimensionProto_DegreesProp for DimensionProto_DegreesProp with fn as_dimension_proto_degrees_prop(
  self,
) {
  self
}

///|
pub extend DimensionProto_DegreesProp with IsDimensionProto_DegreesProp::{
  as_dimension_proto_degrees_prop,
}

///|
pub impl IsDimensionProto_DegreesPropOrBuilder for DimensionProto_DegreesProp with fn as_dimension_proto_degrees_prop_or_builder(
  self,
) {
  DimensionProto_DegreesPropOrBuilder::from_jobject(self.0)
}

///|
pub extend DimensionProto_DegreesProp with IsDimensionProto_DegreesPropOrBuilder::{
  as_dimension_proto_degrees_prop_or_builder,
}
