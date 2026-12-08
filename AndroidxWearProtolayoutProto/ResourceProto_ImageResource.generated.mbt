///|
/// java: androidx.wear.protolayout.proto.ResourceProto$ImageResource
/// shell: name only
pub struct ResourceProto_ImageResource(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ResourceProto_ImageResource with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ResourceProto_ImageResource with fn from_jobject(
  obj,
) {
  ResourceProto_ImageResource(obj)
}

///|
pub impl @JniRuntime.JavaObject for ResourceProto_ImageResource with fn static_class_name() {
  Some(b"androidx/wear/protolayout/proto/ResourceProto$ImageResource")
}

///|
pub impl Eq for ResourceProto_ImageResource with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ResourceProto_ImageResource with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ResourceProto_ImageResource with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ResourceProto_ImageResource with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ResourceProto_ImageResource with Eq::{equal, not_equal}

///|
pub extend ResourceProto_ImageResource with Hash::{hash_combine, hash}

///|
pub extend ResourceProto_ImageResource with Show::{output, to_string}

///|
pub impl @debug.Debug for ResourceProto_ImageResource with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ResourceProto_ImageResource",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ResourceProto_ImageResource with @debug.Debug::{to_repr}

///|
pub(open) trait IsResourceProto_ImageResource {
  fn as_resource_proto_image_resource(Self) -> ResourceProto_ImageResource
}

///|
pub impl IsResourceProto_ImageResource for ResourceProto_ImageResource with fn as_resource_proto_image_resource(
  self,
) {
  self
}

///|
pub extend ResourceProto_ImageResource with IsResourceProto_ImageResource::{
  as_resource_proto_image_resource,
}

///|
pub impl IsResourceProto_ImageResourceOrBuilder for ResourceProto_ImageResource with fn as_resource_proto_image_resource_or_builder(
  self,
) {
  ResourceProto_ImageResourceOrBuilder::from_jobject(self.0)
}

///|
pub extend ResourceProto_ImageResource with IsResourceProto_ImageResourceOrBuilder::{
  as_resource_proto_image_resource_or_builder,
}
