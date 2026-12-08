///|
/// java: androidx.wear.protolayout.proto.DimensionProto$ImageDimensionOrBuilder
/// shell: name only
pub struct DimensionProto_ImageDimensionOrBuilder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DimensionProto_ImageDimensionOrBuilder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DimensionProto_ImageDimensionOrBuilder with fn from_jobject(
  obj,
) {
  DimensionProto_ImageDimensionOrBuilder(obj)
}

///|
pub impl @JniRuntime.JavaObject for DimensionProto_ImageDimensionOrBuilder with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/proto/DimensionProto$ImageDimensionOrBuilder",
  )
}

///|
pub impl Eq for DimensionProto_ImageDimensionOrBuilder with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for DimensionProto_ImageDimensionOrBuilder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DimensionProto_ImageDimensionOrBuilder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DimensionProto_ImageDimensionOrBuilder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DimensionProto_ImageDimensionOrBuilder with Eq::{equal, not_equal}

///|
pub extend DimensionProto_ImageDimensionOrBuilder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend DimensionProto_ImageDimensionOrBuilder with Show::{output, to_string}

///|
pub impl @debug.Debug for DimensionProto_ImageDimensionOrBuilder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "DimensionProto_ImageDimensionOrBuilder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DimensionProto_ImageDimensionOrBuilder with @debug.Debug::{to_repr}

///|
pub(open) trait IsDimensionProto_ImageDimensionOrBuilder {
  fn as_dimension_proto_image_dimension_or_builder(Self) -> DimensionProto_ImageDimensionOrBuilder
}

///|
pub impl IsDimensionProto_ImageDimensionOrBuilder for DimensionProto_ImageDimensionOrBuilder with fn as_dimension_proto_image_dimension_or_builder(
  self,
) {
  self
}

///|
pub extend DimensionProto_ImageDimensionOrBuilder with IsDimensionProto_ImageDimensionOrBuilder::{
  as_dimension_proto_image_dimension_or_builder,
}
