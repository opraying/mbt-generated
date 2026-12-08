///|
/// java: androidx.wear.protolayout.proto.DimensionProto$PivotDimensionOrBuilder
/// shell: name only
pub struct DimensionProto_PivotDimensionOrBuilder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DimensionProto_PivotDimensionOrBuilder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DimensionProto_PivotDimensionOrBuilder with fn from_jobject(
  obj,
) {
  DimensionProto_PivotDimensionOrBuilder(obj)
}

///|
pub impl @JniRuntime.JavaObject for DimensionProto_PivotDimensionOrBuilder with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/proto/DimensionProto$PivotDimensionOrBuilder",
  )
}

///|
pub impl Eq for DimensionProto_PivotDimensionOrBuilder with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for DimensionProto_PivotDimensionOrBuilder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DimensionProto_PivotDimensionOrBuilder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DimensionProto_PivotDimensionOrBuilder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DimensionProto_PivotDimensionOrBuilder with Eq::{equal, not_equal}

///|
pub extend DimensionProto_PivotDimensionOrBuilder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend DimensionProto_PivotDimensionOrBuilder with Show::{output, to_string}

///|
pub impl @debug.Debug for DimensionProto_PivotDimensionOrBuilder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "DimensionProto_PivotDimensionOrBuilder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DimensionProto_PivotDimensionOrBuilder with @debug.Debug::{to_repr}

///|
pub(open) trait IsDimensionProto_PivotDimensionOrBuilder {
  fn as_dimension_proto_pivot_dimension_or_builder(Self) -> DimensionProto_PivotDimensionOrBuilder
}

///|
pub impl IsDimensionProto_PivotDimensionOrBuilder for DimensionProto_PivotDimensionOrBuilder with fn as_dimension_proto_pivot_dimension_or_builder(
  self,
) {
  self
}

///|
pub extend DimensionProto_PivotDimensionOrBuilder with IsDimensionProto_PivotDimensionOrBuilder::{
  as_dimension_proto_pivot_dimension_or_builder,
}
