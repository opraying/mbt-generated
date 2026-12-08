///|
/// java: androidx.wear.protolayout.expression.proto.DynamicProto$PlatformTimeSource$Builder
/// shell: name only
pub struct DynamicProto_PlatformTimeSource_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DynamicProto_PlatformTimeSource_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DynamicProto_PlatformTimeSource_Builder with fn from_jobject(
  obj,
) {
  DynamicProto_PlatformTimeSource_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for DynamicProto_PlatformTimeSource_Builder with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/expression/proto/DynamicProto$PlatformTimeSource$Builder",
  )
}

///|
pub impl Eq for DynamicProto_PlatformTimeSource_Builder with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for DynamicProto_PlatformTimeSource_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DynamicProto_PlatformTimeSource_Builder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DynamicProto_PlatformTimeSource_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DynamicProto_PlatformTimeSource_Builder with Eq::{equal, not_equal}

///|
pub extend DynamicProto_PlatformTimeSource_Builder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend DynamicProto_PlatformTimeSource_Builder with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for DynamicProto_PlatformTimeSource_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "DynamicProto_PlatformTimeSource_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DynamicProto_PlatformTimeSource_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsDynamicProto_PlatformTimeSource_Builder {
  fn as_dynamic_proto_platform_time_source_builder(Self) -> DynamicProto_PlatformTimeSource_Builder
}

///|
pub impl IsDynamicProto_PlatformTimeSource_Builder for DynamicProto_PlatformTimeSource_Builder with fn as_dynamic_proto_platform_time_source_builder(
  self,
) {
  self
}

///|
pub extend DynamicProto_PlatformTimeSource_Builder with IsDynamicProto_PlatformTimeSource_Builder::{
  as_dynamic_proto_platform_time_source_builder,
}

///|
pub impl IsDynamicProto_PlatformTimeSourceOrBuilder for DynamicProto_PlatformTimeSource_Builder with fn as_dynamic_proto_platform_time_source_or_builder(
  self,
) {
  DynamicProto_PlatformTimeSourceOrBuilder::from_jobject(self.0)
}

///|
pub extend DynamicProto_PlatformTimeSource_Builder with IsDynamicProto_PlatformTimeSourceOrBuilder::{
  as_dynamic_proto_platform_time_source_or_builder,
}
