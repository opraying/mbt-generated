///|
/// java: androidx.wear.protolayout.proto.ResourceProto$Resources
/// shell: name only
pub struct ResourceProto_Resources(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ResourceProto_Resources with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ResourceProto_Resources with fn from_jobject(
  obj,
) {
  ResourceProto_Resources(obj)
}

///|
pub impl @JniRuntime.JavaObject for ResourceProto_Resources with fn static_class_name() {
  Some(b"androidx/wear/protolayout/proto/ResourceProto$Resources")
}

///|
pub impl Eq for ResourceProto_Resources with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ResourceProto_Resources with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ResourceProto_Resources with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ResourceProto_Resources with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ResourceProto_Resources with Eq::{equal, not_equal}

///|
pub extend ResourceProto_Resources with Hash::{hash_combine, hash}

///|
pub extend ResourceProto_Resources with Show::{output, to_string}

///|
pub impl @debug.Debug for ResourceProto_Resources with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ResourceProto_Resources",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ResourceProto_Resources with @debug.Debug::{to_repr}

///|
pub(open) trait IsResourceProto_Resources {
  fn as_resource_proto_resources(Self) -> ResourceProto_Resources
}

///|
pub impl IsResourceProto_Resources for ResourceProto_Resources with fn as_resource_proto_resources(
  self,
) {
  self
}

///|
pub extend ResourceProto_Resources with IsResourceProto_Resources::{
  as_resource_proto_resources,
}

///|
pub impl IsResourceProto_ResourcesOrBuilder for ResourceProto_Resources with fn as_resource_proto_resources_or_builder(
  self,
) {
  ResourceProto_ResourcesOrBuilder::from_jobject(self.0)
}

///|
pub extend ResourceProto_Resources with IsResourceProto_ResourcesOrBuilder::{
  as_resource_proto_resources_or_builder,
}
