///|
/// java: androidx.wear.protolayout.expression.proto.DynamicProto$PlatformTimeSourceOrBuilder
/// shell: name only
pub struct DynamicProto_PlatformTimeSourceOrBuilder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DynamicProto_PlatformTimeSourceOrBuilder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DynamicProto_PlatformTimeSourceOrBuilder with fn from_jobject(
  obj,
) {
  DynamicProto_PlatformTimeSourceOrBuilder(obj)
}

///|
pub impl @JniRuntime.JavaObject for DynamicProto_PlatformTimeSourceOrBuilder with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/expression/proto/DynamicProto$PlatformTimeSourceOrBuilder",
  )
}

///|
pub impl Eq for DynamicProto_PlatformTimeSourceOrBuilder with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for DynamicProto_PlatformTimeSourceOrBuilder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DynamicProto_PlatformTimeSourceOrBuilder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DynamicProto_PlatformTimeSourceOrBuilder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DynamicProto_PlatformTimeSourceOrBuilder with Eq::{equal, not_equal}

///|
pub extend DynamicProto_PlatformTimeSourceOrBuilder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend DynamicProto_PlatformTimeSourceOrBuilder with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for DynamicProto_PlatformTimeSourceOrBuilder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "DynamicProto_PlatformTimeSourceOrBuilder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DynamicProto_PlatformTimeSourceOrBuilder with @debug.Debug::{to_repr}

///|
pub(open) trait IsDynamicProto_PlatformTimeSourceOrBuilder {
  fn as_dynamic_proto_platform_time_source_or_builder(Self) -> DynamicProto_PlatformTimeSourceOrBuilder
}

///|
pub impl IsDynamicProto_PlatformTimeSourceOrBuilder for DynamicProto_PlatformTimeSourceOrBuilder with fn as_dynamic_proto_platform_time_source_or_builder(
  self,
) {
  self
}

///|
pub extend DynamicProto_PlatformTimeSourceOrBuilder with IsDynamicProto_PlatformTimeSourceOrBuilder::{
  as_dynamic_proto_platform_time_source_or_builder,
}
