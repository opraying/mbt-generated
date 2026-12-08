///|
/// java: androidx.wear.protolayout.proto.DimensionProto$SpacerDimension
/// shell: name only
pub struct DimensionProto_SpacerDimension(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DimensionProto_SpacerDimension with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DimensionProto_SpacerDimension with fn from_jobject(
  obj,
) {
  DimensionProto_SpacerDimension(obj)
}

///|
pub impl @JniRuntime.JavaObject for DimensionProto_SpacerDimension with fn static_class_name() {
  Some(b"androidx/wear/protolayout/proto/DimensionProto$SpacerDimension")
}

///|
pub impl Eq for DimensionProto_SpacerDimension with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DimensionProto_SpacerDimension with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DimensionProto_SpacerDimension with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DimensionProto_SpacerDimension with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DimensionProto_SpacerDimension with Eq::{equal, not_equal}

///|
pub extend DimensionProto_SpacerDimension with Hash::{hash_combine, hash}

///|
pub extend DimensionProto_SpacerDimension with Show::{output, to_string}

///|
pub impl @debug.Debug for DimensionProto_SpacerDimension with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DimensionProto_SpacerDimension",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DimensionProto_SpacerDimension with @debug.Debug::{to_repr}

///|
pub(open) trait IsDimensionProto_SpacerDimension {
  fn as_dimension_proto_spacer_dimension(Self) -> DimensionProto_SpacerDimension
}

///|
pub impl IsDimensionProto_SpacerDimension for DimensionProto_SpacerDimension with fn as_dimension_proto_spacer_dimension(
  self,
) {
  self
}

///|
pub extend DimensionProto_SpacerDimension with IsDimensionProto_SpacerDimension::{
  as_dimension_proto_spacer_dimension,
}

///|
pub impl IsDimensionProto_SpacerDimensionOrBuilder for DimensionProto_SpacerDimension with fn as_dimension_proto_spacer_dimension_or_builder(
  self,
) {
  DimensionProto_SpacerDimensionOrBuilder::from_jobject(self.0)
}

///|
pub extend DimensionProto_SpacerDimension with IsDimensionProto_SpacerDimensionOrBuilder::{
  as_dimension_proto_spacer_dimension_or_builder,
}
