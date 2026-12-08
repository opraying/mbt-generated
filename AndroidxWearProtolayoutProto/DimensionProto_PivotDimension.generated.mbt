///|
/// java: androidx.wear.protolayout.proto.DimensionProto$PivotDimension
/// shell: name only
pub struct DimensionProto_PivotDimension(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DimensionProto_PivotDimension with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DimensionProto_PivotDimension with fn from_jobject(
  obj,
) {
  DimensionProto_PivotDimension(obj)
}

///|
pub impl @JniRuntime.JavaObject for DimensionProto_PivotDimension with fn static_class_name() {
  Some(b"androidx/wear/protolayout/proto/DimensionProto$PivotDimension")
}

///|
pub impl Eq for DimensionProto_PivotDimension with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DimensionProto_PivotDimension with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DimensionProto_PivotDimension with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DimensionProto_PivotDimension with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DimensionProto_PivotDimension with Eq::{equal, not_equal}

///|
pub extend DimensionProto_PivotDimension with Hash::{hash_combine, hash}

///|
pub extend DimensionProto_PivotDimension with Show::{output, to_string}

///|
pub impl @debug.Debug for DimensionProto_PivotDimension with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DimensionProto_PivotDimension",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DimensionProto_PivotDimension with @debug.Debug::{to_repr}

///|
pub(open) trait IsDimensionProto_PivotDimension {
  fn as_dimension_proto_pivot_dimension(Self) -> DimensionProto_PivotDimension
}

///|
pub impl IsDimensionProto_PivotDimension for DimensionProto_PivotDimension with fn as_dimension_proto_pivot_dimension(
  self,
) {
  self
}

///|
pub extend DimensionProto_PivotDimension with IsDimensionProto_PivotDimension::{
  as_dimension_proto_pivot_dimension,
}

///|
pub impl IsDimensionProto_PivotDimensionOrBuilder for DimensionProto_PivotDimension with fn as_dimension_proto_pivot_dimension_or_builder(
  self,
) {
  DimensionProto_PivotDimensionOrBuilder::from_jobject(self.0)
}

///|
pub extend DimensionProto_PivotDimension with IsDimensionProto_PivotDimensionOrBuilder::{
  as_dimension_proto_pivot_dimension_or_builder,
}
