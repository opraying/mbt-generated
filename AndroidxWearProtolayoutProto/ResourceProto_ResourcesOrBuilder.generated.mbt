///|
/// java: androidx.wear.protolayout.proto.ResourceProto$ResourcesOrBuilder
/// shell: name only
pub struct ResourceProto_ResourcesOrBuilder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ResourceProto_ResourcesOrBuilder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ResourceProto_ResourcesOrBuilder with fn from_jobject(
  obj,
) {
  ResourceProto_ResourcesOrBuilder(obj)
}

///|
pub impl @JniRuntime.JavaObject for ResourceProto_ResourcesOrBuilder with fn static_class_name() {
  Some(b"androidx/wear/protolayout/proto/ResourceProto$ResourcesOrBuilder")
}

///|
pub impl Eq for ResourceProto_ResourcesOrBuilder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ResourceProto_ResourcesOrBuilder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ResourceProto_ResourcesOrBuilder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ResourceProto_ResourcesOrBuilder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ResourceProto_ResourcesOrBuilder with Eq::{equal, not_equal}

///|
pub extend ResourceProto_ResourcesOrBuilder with Hash::{hash_combine, hash}

///|
pub extend ResourceProto_ResourcesOrBuilder with Show::{output, to_string}

///|
pub impl @debug.Debug for ResourceProto_ResourcesOrBuilder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ResourceProto_ResourcesOrBuilder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ResourceProto_ResourcesOrBuilder with @debug.Debug::{to_repr}

///|
pub(open) trait IsResourceProto_ResourcesOrBuilder {
  fn as_resource_proto_resources_or_builder(Self) -> ResourceProto_ResourcesOrBuilder
}

///|
pub impl IsResourceProto_ResourcesOrBuilder for ResourceProto_ResourcesOrBuilder with fn as_resource_proto_resources_or_builder(
  self,
) {
  self
}

///|
pub extend ResourceProto_ResourcesOrBuilder with IsResourceProto_ResourcesOrBuilder::{
  as_resource_proto_resources_or_builder,
}
