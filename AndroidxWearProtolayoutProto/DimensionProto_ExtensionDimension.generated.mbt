///|
/// java: androidx.wear.protolayout.proto.DimensionProto$ExtensionDimension
/// shell: name only
pub struct DimensionProto_ExtensionDimension(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DimensionProto_ExtensionDimension with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DimensionProto_ExtensionDimension with fn from_jobject(
  obj,
) {
  DimensionProto_ExtensionDimension(obj)
}

///|
pub impl @JniRuntime.JavaObject for DimensionProto_ExtensionDimension with fn static_class_name() {
  Some(b"androidx/wear/protolayout/proto/DimensionProto$ExtensionDimension")
}

///|
pub impl Eq for DimensionProto_ExtensionDimension with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DimensionProto_ExtensionDimension with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DimensionProto_ExtensionDimension with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DimensionProto_ExtensionDimension with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DimensionProto_ExtensionDimension with Eq::{equal, not_equal}

///|
pub extend DimensionProto_ExtensionDimension with Hash::{hash_combine, hash}

///|
pub extend DimensionProto_ExtensionDimension with Show::{output, to_string}

///|
pub impl @debug.Debug for DimensionProto_ExtensionDimension with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "DimensionProto_ExtensionDimension",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DimensionProto_ExtensionDimension with @debug.Debug::{to_repr}

///|
pub(open) trait IsDimensionProto_ExtensionDimension {
  fn as_dimension_proto_extension_dimension(Self) -> DimensionProto_ExtensionDimension
}

///|
pub impl IsDimensionProto_ExtensionDimension for DimensionProto_ExtensionDimension with fn as_dimension_proto_extension_dimension(
  self,
) {
  self
}

///|
pub extend DimensionProto_ExtensionDimension with IsDimensionProto_ExtensionDimension::{
  as_dimension_proto_extension_dimension,
}

///|
pub impl IsDimensionProto_ExtensionDimensionOrBuilder for DimensionProto_ExtensionDimension with fn as_dimension_proto_extension_dimension_or_builder(
  self,
) {
  DimensionProto_ExtensionDimensionOrBuilder::from_jobject(self.0)
}

///|
pub extend DimensionProto_ExtensionDimension with IsDimensionProto_ExtensionDimensionOrBuilder::{
  as_dimension_proto_extension_dimension_or_builder,
}
