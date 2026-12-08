///|
/// java: androidx.wear.protolayout.proto.DimensionProto$ExtensionDimensionOrBuilder
/// shell: name only
pub struct DimensionProto_ExtensionDimensionOrBuilder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DimensionProto_ExtensionDimensionOrBuilder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DimensionProto_ExtensionDimensionOrBuilder with fn from_jobject(
  obj,
) {
  DimensionProto_ExtensionDimensionOrBuilder(obj)
}

///|
pub impl @JniRuntime.JavaObject for DimensionProto_ExtensionDimensionOrBuilder with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/proto/DimensionProto$ExtensionDimensionOrBuilder",
  )
}

///|
pub impl Eq for DimensionProto_ExtensionDimensionOrBuilder with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for DimensionProto_ExtensionDimensionOrBuilder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DimensionProto_ExtensionDimensionOrBuilder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DimensionProto_ExtensionDimensionOrBuilder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DimensionProto_ExtensionDimensionOrBuilder with Eq::{
  equal,
  not_equal,
}

///|
pub extend DimensionProto_ExtensionDimensionOrBuilder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend DimensionProto_ExtensionDimensionOrBuilder with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for DimensionProto_ExtensionDimensionOrBuilder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "DimensionProto_ExtensionDimensionOrBuilder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DimensionProto_ExtensionDimensionOrBuilder with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsDimensionProto_ExtensionDimensionOrBuilder {
  fn as_dimension_proto_extension_dimension_or_builder(Self) -> DimensionProto_ExtensionDimensionOrBuilder
}

///|
pub impl IsDimensionProto_ExtensionDimensionOrBuilder for DimensionProto_ExtensionDimensionOrBuilder with fn as_dimension_proto_extension_dimension_or_builder(
  self,
) {
  self
}

///|
pub extend DimensionProto_ExtensionDimensionOrBuilder with IsDimensionProto_ExtensionDimensionOrBuilder::{
  as_dimension_proto_extension_dimension_or_builder,
}
