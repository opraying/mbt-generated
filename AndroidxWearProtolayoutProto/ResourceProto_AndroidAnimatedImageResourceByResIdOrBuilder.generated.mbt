///|
/// java: androidx.wear.protolayout.proto.ResourceProto$AndroidAnimatedImageResourceByResIdOrBuilder
/// shell: name only
pub struct ResourceProto_AndroidAnimatedImageResourceByResIdOrBuilder(
  @JniRuntime.JObject,
)

///|
pub impl @JniRuntime.JavaObject for ResourceProto_AndroidAnimatedImageResourceByResIdOrBuilder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ResourceProto_AndroidAnimatedImageResourceByResIdOrBuilder with fn from_jobject(
  obj,
) {
  ResourceProto_AndroidAnimatedImageResourceByResIdOrBuilder(obj)
}

///|
pub impl @JniRuntime.JavaObject for ResourceProto_AndroidAnimatedImageResourceByResIdOrBuilder with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/proto/ResourceProto$AndroidAnimatedImageResourceByResIdOrBuilder",
  )
}

///|
pub impl Eq for ResourceProto_AndroidAnimatedImageResourceByResIdOrBuilder with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for ResourceProto_AndroidAnimatedImageResourceByResIdOrBuilder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ResourceProto_AndroidAnimatedImageResourceByResIdOrBuilder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ResourceProto_AndroidAnimatedImageResourceByResIdOrBuilder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ResourceProto_AndroidAnimatedImageResourceByResIdOrBuilder with Eq::{
  equal,
  not_equal,
}

///|
pub extend ResourceProto_AndroidAnimatedImageResourceByResIdOrBuilder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend ResourceProto_AndroidAnimatedImageResourceByResIdOrBuilder with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for ResourceProto_AndroidAnimatedImageResourceByResIdOrBuilder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ResourceProto_AndroidAnimatedImageResourceByResIdOrBuilder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ResourceProto_AndroidAnimatedImageResourceByResIdOrBuilder with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsResourceProto_AndroidAnimatedImageResourceByResIdOrBuilder {
  fn as_resource_proto_android_animated_image_resource_by_res_id_or_builder(
    Self,
  ) -> ResourceProto_AndroidAnimatedImageResourceByResIdOrBuilder
}

///|
pub impl IsResourceProto_AndroidAnimatedImageResourceByResIdOrBuilder for ResourceProto_AndroidAnimatedImageResourceByResIdOrBuilder with fn as_resource_proto_android_animated_image_resource_by_res_id_or_builder(
  self,
) {
  self
}

///|
pub extend ResourceProto_AndroidAnimatedImageResourceByResIdOrBuilder with IsResourceProto_AndroidAnimatedImageResourceByResIdOrBuilder::{
  as_resource_proto_android_animated_image_resource_by_res_id_or_builder,
}
