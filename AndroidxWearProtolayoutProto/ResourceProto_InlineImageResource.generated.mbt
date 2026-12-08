///|
/// java: androidx.wear.protolayout.proto.ResourceProto$InlineImageResource
/// shell: name only
pub struct ResourceProto_InlineImageResource(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ResourceProto_InlineImageResource with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ResourceProto_InlineImageResource with fn from_jobject(
  obj,
) {
  ResourceProto_InlineImageResource(obj)
}

///|
pub impl @JniRuntime.JavaObject for ResourceProto_InlineImageResource with fn static_class_name() {
  Some(b"androidx/wear/protolayout/proto/ResourceProto$InlineImageResource")
}

///|
pub impl Eq for ResourceProto_InlineImageResource with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ResourceProto_InlineImageResource with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ResourceProto_InlineImageResource with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ResourceProto_InlineImageResource with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ResourceProto_InlineImageResource with Eq::{equal, not_equal}

///|
pub extend ResourceProto_InlineImageResource with Hash::{hash_combine, hash}

///|
pub extend ResourceProto_InlineImageResource with Show::{output, to_string}

///|
pub impl @debug.Debug for ResourceProto_InlineImageResource with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ResourceProto_InlineImageResource",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ResourceProto_InlineImageResource with @debug.Debug::{to_repr}

///|
pub(open) trait IsResourceProto_InlineImageResource {
  fn as_resource_proto_inline_image_resource(Self) -> ResourceProto_InlineImageResource
}

///|
pub impl IsResourceProto_InlineImageResource for ResourceProto_InlineImageResource with fn as_resource_proto_inline_image_resource(
  self,
) {
  self
}

///|
pub extend ResourceProto_InlineImageResource with IsResourceProto_InlineImageResource::{
  as_resource_proto_inline_image_resource,
}

///|
pub impl IsResourceProto_InlineImageResourceOrBuilder for ResourceProto_InlineImageResource with fn as_resource_proto_inline_image_resource_or_builder(
  self,
) {
  ResourceProto_InlineImageResourceOrBuilder::from_jobject(self.0)
}

///|
pub extend ResourceProto_InlineImageResource with IsResourceProto_InlineImageResourceOrBuilder::{
  as_resource_proto_inline_image_resource_or_builder,
}
