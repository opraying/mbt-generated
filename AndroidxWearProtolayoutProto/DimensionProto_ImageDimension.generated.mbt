///|
/// java: androidx.wear.protolayout.proto.DimensionProto$ImageDimension
/// shell: name only
pub struct DimensionProto_ImageDimension(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DimensionProto_ImageDimension with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DimensionProto_ImageDimension with fn from_jobject(
  obj,
) {
  DimensionProto_ImageDimension(obj)
}

///|
pub impl @JniRuntime.JavaObject for DimensionProto_ImageDimension with fn static_class_name() {
  Some(b"androidx/wear/protolayout/proto/DimensionProto$ImageDimension")
}

///|
pub impl Eq for DimensionProto_ImageDimension with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DimensionProto_ImageDimension with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DimensionProto_ImageDimension with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DimensionProto_ImageDimension with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DimensionProto_ImageDimension with Eq::{equal, not_equal}

///|
pub extend DimensionProto_ImageDimension with Hash::{hash_combine, hash}

///|
pub extend DimensionProto_ImageDimension with Show::{output, to_string}

///|
pub impl @debug.Debug for DimensionProto_ImageDimension with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DimensionProto_ImageDimension",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DimensionProto_ImageDimension with @debug.Debug::{to_repr}

///|
pub(open) trait IsDimensionProto_ImageDimension {
  fn as_dimension_proto_image_dimension(Self) -> DimensionProto_ImageDimension
}

///|
pub impl IsDimensionProto_ImageDimension for DimensionProto_ImageDimension with fn as_dimension_proto_image_dimension(
  self,
) {
  self
}

///|
pub extend DimensionProto_ImageDimension with IsDimensionProto_ImageDimension::{
  as_dimension_proto_image_dimension,
}

///|
pub impl IsDimensionProto_ImageDimensionOrBuilder for DimensionProto_ImageDimension with fn as_dimension_proto_image_dimension_or_builder(
  self,
) {
  DimensionProto_ImageDimensionOrBuilder::from_jobject(self.0)
}

///|
pub extend DimensionProto_ImageDimension with IsDimensionProto_ImageDimensionOrBuilder::{
  as_dimension_proto_image_dimension_or_builder,
}
