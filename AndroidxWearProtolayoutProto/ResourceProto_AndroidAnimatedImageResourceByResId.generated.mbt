///|
/// java: androidx.wear.protolayout.proto.ResourceProto$AndroidAnimatedImageResourceByResId
/// shell: name only
pub struct ResourceProto_AndroidAnimatedImageResourceByResId(
  @JniRuntime.JObject,
)

///|
pub impl @JniRuntime.JavaObject for ResourceProto_AndroidAnimatedImageResourceByResId with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ResourceProto_AndroidAnimatedImageResourceByResId with fn from_jobject(
  obj,
) {
  ResourceProto_AndroidAnimatedImageResourceByResId(obj)
}

///|
pub impl @JniRuntime.JavaObject for ResourceProto_AndroidAnimatedImageResourceByResId with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/proto/ResourceProto$AndroidAnimatedImageResourceByResId",
  )
}

///|
pub impl Eq for ResourceProto_AndroidAnimatedImageResourceByResId with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for ResourceProto_AndroidAnimatedImageResourceByResId with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ResourceProto_AndroidAnimatedImageResourceByResId with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ResourceProto_AndroidAnimatedImageResourceByResId with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ResourceProto_AndroidAnimatedImageResourceByResId with Eq::{
  equal,
  not_equal,
}

///|
pub extend ResourceProto_AndroidAnimatedImageResourceByResId with Hash::{
  hash_combine,
  hash,
}

///|
pub extend ResourceProto_AndroidAnimatedImageResourceByResId with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for ResourceProto_AndroidAnimatedImageResourceByResId with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ResourceProto_AndroidAnimatedImageResourceByResId",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ResourceProto_AndroidAnimatedImageResourceByResId with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsResourceProto_AndroidAnimatedImageResourceByResId {
  fn as_resource_proto_android_animated_image_resource_by_res_id(Self) -> ResourceProto_AndroidAnimatedImageResourceByResId
}

///|
pub impl IsResourceProto_AndroidAnimatedImageResourceByResId for ResourceProto_AndroidAnimatedImageResourceByResId with fn as_resource_proto_android_animated_image_resource_by_res_id(
  self,
) {
  self
}

///|
pub extend ResourceProto_AndroidAnimatedImageResourceByResId with IsResourceProto_AndroidAnimatedImageResourceByResId::{
  as_resource_proto_android_animated_image_resource_by_res_id,
}

///|
pub impl IsResourceProto_AndroidAnimatedImageResourceByResIdOrBuilder for ResourceProto_AndroidAnimatedImageResourceByResId with fn as_resource_proto_android_animated_image_resource_by_res_id_or_builder(
  self,
) {
  ResourceProto_AndroidAnimatedImageResourceByResIdOrBuilder::from_jobject(
    self.0,
  )
}

///|
pub extend ResourceProto_AndroidAnimatedImageResourceByResId with IsResourceProto_AndroidAnimatedImageResourceByResIdOrBuilder::{
  as_resource_proto_android_animated_image_resource_by_res_id_or_builder,
}
