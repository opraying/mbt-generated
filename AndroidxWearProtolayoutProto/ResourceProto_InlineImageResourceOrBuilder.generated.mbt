///|
/// java: androidx.wear.protolayout.proto.ResourceProto$InlineImageResourceOrBuilder
/// shell: name only
pub struct ResourceProto_InlineImageResourceOrBuilder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ResourceProto_InlineImageResourceOrBuilder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ResourceProto_InlineImageResourceOrBuilder with fn from_jobject(
  obj,
) {
  ResourceProto_InlineImageResourceOrBuilder(obj)
}

///|
pub impl @JniRuntime.JavaObject for ResourceProto_InlineImageResourceOrBuilder with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/proto/ResourceProto$InlineImageResourceOrBuilder",
  )
}

///|
pub impl Eq for ResourceProto_InlineImageResourceOrBuilder with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for ResourceProto_InlineImageResourceOrBuilder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ResourceProto_InlineImageResourceOrBuilder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ResourceProto_InlineImageResourceOrBuilder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ResourceProto_InlineImageResourceOrBuilder with Eq::{
  equal,
  not_equal,
}

///|
pub extend ResourceProto_InlineImageResourceOrBuilder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend ResourceProto_InlineImageResourceOrBuilder with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for ResourceProto_InlineImageResourceOrBuilder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ResourceProto_InlineImageResourceOrBuilder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ResourceProto_InlineImageResourceOrBuilder with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsResourceProto_InlineImageResourceOrBuilder {
  fn as_resource_proto_inline_image_resource_or_builder(Self) -> ResourceProto_InlineImageResourceOrBuilder
}

///|
pub impl IsResourceProto_InlineImageResourceOrBuilder for ResourceProto_InlineImageResourceOrBuilder with fn as_resource_proto_inline_image_resource_or_builder(
  self,
) {
  self
}

///|
pub extend ResourceProto_InlineImageResourceOrBuilder with IsResourceProto_InlineImageResourceOrBuilder::{
  as_resource_proto_inline_image_resource_or_builder,
}
