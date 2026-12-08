///|
/// java: androidx.wear.protolayout.proto.ResourceProto$Resources$Builder
/// shell: name only
pub struct ResourceProto_Resources_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ResourceProto_Resources_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ResourceProto_Resources_Builder with fn from_jobject(
  obj,
) {
  ResourceProto_Resources_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for ResourceProto_Resources_Builder with fn static_class_name() {
  Some(b"androidx/wear/protolayout/proto/ResourceProto$Resources$Builder")
}

///|
pub impl Eq for ResourceProto_Resources_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ResourceProto_Resources_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ResourceProto_Resources_Builder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ResourceProto_Resources_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ResourceProto_Resources_Builder with Eq::{equal, not_equal}

///|
pub extend ResourceProto_Resources_Builder with Hash::{hash_combine, hash}

///|
pub extend ResourceProto_Resources_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for ResourceProto_Resources_Builder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ResourceProto_Resources_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ResourceProto_Resources_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsResourceProto_Resources_Builder {
  fn as_resource_proto_resources_builder(Self) -> ResourceProto_Resources_Builder
}

///|
pub impl IsResourceProto_Resources_Builder for ResourceProto_Resources_Builder with fn as_resource_proto_resources_builder(
  self,
) {
  self
}

///|
pub extend ResourceProto_Resources_Builder with IsResourceProto_Resources_Builder::{
  as_resource_proto_resources_builder,
}

///|
pub impl IsResourceProto_ResourcesOrBuilder for ResourceProto_Resources_Builder with fn as_resource_proto_resources_or_builder(
  self,
) {
  ResourceProto_ResourcesOrBuilder::from_jobject(self.0)
}

///|
pub extend ResourceProto_Resources_Builder with IsResourceProto_ResourcesOrBuilder::{
  as_resource_proto_resources_or_builder,
}
