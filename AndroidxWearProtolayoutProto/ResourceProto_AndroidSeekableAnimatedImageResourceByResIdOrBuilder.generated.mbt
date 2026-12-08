///|
/// java: androidx.wear.protolayout.proto.ResourceProto$AndroidSeekableAnimatedImageResourceByResIdOrBuilder
/// shell: name only
pub struct ResourceProto_AndroidSeekableAnimatedImageResourceByResIdOrBuilder(
  @JniRuntime.JObject,
)

///|
pub impl @JniRuntime.JavaObject for ResourceProto_AndroidSeekableAnimatedImageResourceByResIdOrBuilder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ResourceProto_AndroidSeekableAnimatedImageResourceByResIdOrBuilder with fn from_jobject(
  obj,
) {
  ResourceProto_AndroidSeekableAnimatedImageResourceByResIdOrBuilder(obj)
}

///|
pub impl @JniRuntime.JavaObject for ResourceProto_AndroidSeekableAnimatedImageResourceByResIdOrBuilder with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/proto/ResourceProto$AndroidSeekableAnimatedImageResourceByResIdOrBuilder",
  )
}

///|
pub impl Eq for ResourceProto_AndroidSeekableAnimatedImageResourceByResIdOrBuilder with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for ResourceProto_AndroidSeekableAnimatedImageResourceByResIdOrBuilder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ResourceProto_AndroidSeekableAnimatedImageResourceByResIdOrBuilder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ResourceProto_AndroidSeekableAnimatedImageResourceByResIdOrBuilder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ResourceProto_AndroidSeekableAnimatedImageResourceByResIdOrBuilder with Eq::{
  equal,
  not_equal,
}

///|
pub extend ResourceProto_AndroidSeekableAnimatedImageResourceByResIdOrBuilder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend ResourceProto_AndroidSeekableAnimatedImageResourceByResIdOrBuilder with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for ResourceProto_AndroidSeekableAnimatedImageResourceByResIdOrBuilder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ResourceProto_AndroidSeekableAnimatedImageResourceByResIdOrBuilder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ResourceProto_AndroidSeekableAnimatedImageResourceByResIdOrBuilder with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsResourceProto_AndroidSeekableAnimatedImageResourceByResIdOrBuilder {
  fn as_resource_proto_android_seekable_animated_image_resource_by_res_id_or_builder(
    Self,
  ) -> ResourceProto_AndroidSeekableAnimatedImageResourceByResIdOrBuilder
}

///|
pub impl IsResourceProto_AndroidSeekableAnimatedImageResourceByResIdOrBuilder for ResourceProto_AndroidSeekableAnimatedImageResourceByResIdOrBuilder with fn as_resource_proto_android_seekable_animated_image_resource_by_res_id_or_builder(
  self,
) {
  self
}

///|
pub extend ResourceProto_AndroidSeekableAnimatedImageResourceByResIdOrBuilder with IsResourceProto_AndroidSeekableAnimatedImageResourceByResIdOrBuilder::{
  as_resource_proto_android_seekable_animated_image_resource_by_res_id_or_builder,
}
