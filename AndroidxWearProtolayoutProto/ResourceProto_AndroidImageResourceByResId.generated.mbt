///|
/// java: androidx.wear.protolayout.proto.ResourceProto$AndroidImageResourceByResId
/// shell: name only
pub struct ResourceProto_AndroidImageResourceByResId(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ResourceProto_AndroidImageResourceByResId with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ResourceProto_AndroidImageResourceByResId with fn from_jobject(
  obj,
) {
  ResourceProto_AndroidImageResourceByResId(obj)
}

///|
pub impl @JniRuntime.JavaObject for ResourceProto_AndroidImageResourceByResId with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/proto/ResourceProto$AndroidImageResourceByResId",
  )
}

///|
pub impl Eq for ResourceProto_AndroidImageResourceByResId with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for ResourceProto_AndroidImageResourceByResId with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ResourceProto_AndroidImageResourceByResId with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ResourceProto_AndroidImageResourceByResId with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ResourceProto_AndroidImageResourceByResId with Eq::{equal, not_equal}

///|
pub extend ResourceProto_AndroidImageResourceByResId with Hash::{
  hash_combine,
  hash,
}

///|
pub extend ResourceProto_AndroidImageResourceByResId with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for ResourceProto_AndroidImageResourceByResId with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ResourceProto_AndroidImageResourceByResId",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ResourceProto_AndroidImageResourceByResId with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsResourceProto_AndroidImageResourceByResId {
  fn as_resource_proto_android_image_resource_by_res_id(Self) -> ResourceProto_AndroidImageResourceByResId
}

///|
pub impl IsResourceProto_AndroidImageResourceByResId for ResourceProto_AndroidImageResourceByResId with fn as_resource_proto_android_image_resource_by_res_id(
  self,
) {
  self
}

///|
pub extend ResourceProto_AndroidImageResourceByResId with IsResourceProto_AndroidImageResourceByResId::{
  as_resource_proto_android_image_resource_by_res_id,
}

///|
pub impl IsResourceProto_AndroidImageResourceByResIdOrBuilder for ResourceProto_AndroidImageResourceByResId with fn as_resource_proto_android_image_resource_by_res_id_or_builder(
  self,
) {
  ResourceProto_AndroidImageResourceByResIdOrBuilder::from_jobject(self.0)
}

///|
pub extend ResourceProto_AndroidImageResourceByResId with IsResourceProto_AndroidImageResourceByResIdOrBuilder::{
  as_resource_proto_android_image_resource_by_res_id_or_builder,
}
