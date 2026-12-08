///|
/// java: androidx.wear.protolayout.proto.DimensionProto$SpacerDimensionOrBuilder
/// shell: name only
pub struct DimensionProto_SpacerDimensionOrBuilder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DimensionProto_SpacerDimensionOrBuilder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DimensionProto_SpacerDimensionOrBuilder with fn from_jobject(
  obj,
) {
  DimensionProto_SpacerDimensionOrBuilder(obj)
}

///|
pub impl @JniRuntime.JavaObject for DimensionProto_SpacerDimensionOrBuilder with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/proto/DimensionProto$SpacerDimensionOrBuilder",
  )
}

///|
pub impl Eq for DimensionProto_SpacerDimensionOrBuilder with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for DimensionProto_SpacerDimensionOrBuilder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DimensionProto_SpacerDimensionOrBuilder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DimensionProto_SpacerDimensionOrBuilder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DimensionProto_SpacerDimensionOrBuilder with Eq::{equal, not_equal}

///|
pub extend DimensionProto_SpacerDimensionOrBuilder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend DimensionProto_SpacerDimensionOrBuilder with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for DimensionProto_SpacerDimensionOrBuilder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "DimensionProto_SpacerDimensionOrBuilder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DimensionProto_SpacerDimensionOrBuilder with @debug.Debug::{to_repr}

///|
pub(open) trait IsDimensionProto_SpacerDimensionOrBuilder {
  fn as_dimension_proto_spacer_dimension_or_builder(Self) -> DimensionProto_SpacerDimensionOrBuilder
}

///|
pub impl IsDimensionProto_SpacerDimensionOrBuilder for DimensionProto_SpacerDimensionOrBuilder with fn as_dimension_proto_spacer_dimension_or_builder(
  self,
) {
  self
}

///|
pub extend DimensionProto_SpacerDimensionOrBuilder with IsDimensionProto_SpacerDimensionOrBuilder::{
  as_dimension_proto_spacer_dimension_or_builder,
}
