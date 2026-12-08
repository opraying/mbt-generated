///|
/// java: androidx.wear.protolayout.proto.DimensionProto$BoundingBoxRatioOrBuilder
/// shell: name only
pub struct DimensionProto_BoundingBoxRatioOrBuilder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DimensionProto_BoundingBoxRatioOrBuilder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DimensionProto_BoundingBoxRatioOrBuilder with fn from_jobject(
  obj,
) {
  DimensionProto_BoundingBoxRatioOrBuilder(obj)
}

///|
pub impl @JniRuntime.JavaObject for DimensionProto_BoundingBoxRatioOrBuilder with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/proto/DimensionProto$BoundingBoxRatioOrBuilder",
  )
}

///|
pub impl Eq for DimensionProto_BoundingBoxRatioOrBuilder with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for DimensionProto_BoundingBoxRatioOrBuilder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DimensionProto_BoundingBoxRatioOrBuilder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DimensionProto_BoundingBoxRatioOrBuilder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DimensionProto_BoundingBoxRatioOrBuilder with Eq::{equal, not_equal}

///|
pub extend DimensionProto_BoundingBoxRatioOrBuilder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend DimensionProto_BoundingBoxRatioOrBuilder with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for DimensionProto_BoundingBoxRatioOrBuilder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "DimensionProto_BoundingBoxRatioOrBuilder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DimensionProto_BoundingBoxRatioOrBuilder with @debug.Debug::{to_repr}

///|
pub(open) trait IsDimensionProto_BoundingBoxRatioOrBuilder {
  fn as_dimension_proto_bounding_box_ratio_or_builder(Self) -> DimensionProto_BoundingBoxRatioOrBuilder
}

///|
pub impl IsDimensionProto_BoundingBoxRatioOrBuilder for DimensionProto_BoundingBoxRatioOrBuilder with fn as_dimension_proto_bounding_box_ratio_or_builder(
  self,
) {
  self
}

///|
pub extend DimensionProto_BoundingBoxRatioOrBuilder with IsDimensionProto_BoundingBoxRatioOrBuilder::{
  as_dimension_proto_bounding_box_ratio_or_builder,
}
