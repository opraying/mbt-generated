///|
/// java: androidx.wear.protolayout.proto.ResourceProto$AndroidSeekableAnimatedImageResourceByResId
/// shell: name only
pub struct ResourceProto_AndroidSeekableAnimatedImageResourceByResId(
  @JniRuntime.JObject,
)

///|
pub impl @JniRuntime.JavaObject for ResourceProto_AndroidSeekableAnimatedImageResourceByResId with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ResourceProto_AndroidSeekableAnimatedImageResourceByResId with fn from_jobject(
  obj,
) {
  ResourceProto_AndroidSeekableAnimatedImageResourceByResId(obj)
}

///|
pub impl @JniRuntime.JavaObject for ResourceProto_AndroidSeekableAnimatedImageResourceByResId with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/proto/ResourceProto$AndroidSeekableAnimatedImageResourceByResId",
  )
}

///|
pub impl Eq for ResourceProto_AndroidSeekableAnimatedImageResourceByResId with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for ResourceProto_AndroidSeekableAnimatedImageResourceByResId with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ResourceProto_AndroidSeekableAnimatedImageResourceByResId with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ResourceProto_AndroidSeekableAnimatedImageResourceByResId with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ResourceProto_AndroidSeekableAnimatedImageResourceByResId with Eq::{
  equal,
  not_equal,
}

///|
pub extend ResourceProto_AndroidSeekableAnimatedImageResourceByResId with Hash::{
  hash_combine,
  hash,
}

///|
pub extend ResourceProto_AndroidSeekableAnimatedImageResourceByResId with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for ResourceProto_AndroidSeekableAnimatedImageResourceByResId with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ResourceProto_AndroidSeekableAnimatedImageResourceByResId",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ResourceProto_AndroidSeekableAnimatedImageResourceByResId with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsResourceProto_AndroidSeekableAnimatedImageResourceByResId {
  fn as_resource_proto_android_seekable_animated_image_resource_by_res_id(Self) -> ResourceProto_AndroidSeekableAnimatedImageResourceByResId
}

///|
pub impl IsResourceProto_AndroidSeekableAnimatedImageResourceByResId for ResourceProto_AndroidSeekableAnimatedImageResourceByResId with fn as_resource_proto_android_seekable_animated_image_resource_by_res_id(
  self,
) {
  self
}

///|
pub extend ResourceProto_AndroidSeekableAnimatedImageResourceByResId with IsResourceProto_AndroidSeekableAnimatedImageResourceByResId::{
  as_resource_proto_android_seekable_animated_image_resource_by_res_id,
}

///|
pub impl IsResourceProto_AndroidSeekableAnimatedImageResourceByResIdOrBuilder for ResourceProto_AndroidSeekableAnimatedImageResourceByResId with fn as_resource_proto_android_seekable_animated_image_resource_by_res_id_or_builder(
  self,
) {
  ResourceProto_AndroidSeekableAnimatedImageResourceByResIdOrBuilder::from_jobject(
    self.0,
  )
}

///|
pub extend ResourceProto_AndroidSeekableAnimatedImageResourceByResId with IsResourceProto_AndroidSeekableAnimatedImageResourceByResIdOrBuilder::{
  as_resource_proto_android_seekable_animated_image_resource_by_res_id_or_builder,
}
