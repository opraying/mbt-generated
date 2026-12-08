///|
/// java: androidx.wear.protolayout.proto.ResourceProto$AndroidImageResourceByResIdOrBuilder
/// shell: name only
pub struct ResourceProto_AndroidImageResourceByResIdOrBuilder(
  @JniRuntime.JObject,
)

///|
pub impl @JniRuntime.JavaObject for ResourceProto_AndroidImageResourceByResIdOrBuilder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ResourceProto_AndroidImageResourceByResIdOrBuilder with fn from_jobject(
  obj,
) {
  ResourceProto_AndroidImageResourceByResIdOrBuilder(obj)
}

///|
pub impl @JniRuntime.JavaObject for ResourceProto_AndroidImageResourceByResIdOrBuilder with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/proto/ResourceProto$AndroidImageResourceByResIdOrBuilder",
  )
}

///|
pub impl Eq for ResourceProto_AndroidImageResourceByResIdOrBuilder with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for ResourceProto_AndroidImageResourceByResIdOrBuilder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ResourceProto_AndroidImageResourceByResIdOrBuilder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ResourceProto_AndroidImageResourceByResIdOrBuilder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ResourceProto_AndroidImageResourceByResIdOrBuilder with Eq::{
  equal,
  not_equal,
}

///|
pub extend ResourceProto_AndroidImageResourceByResIdOrBuilder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend ResourceProto_AndroidImageResourceByResIdOrBuilder with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for ResourceProto_AndroidImageResourceByResIdOrBuilder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ResourceProto_AndroidImageResourceByResIdOrBuilder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ResourceProto_AndroidImageResourceByResIdOrBuilder with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsResourceProto_AndroidImageResourceByResIdOrBuilder {
  fn as_resource_proto_android_image_resource_by_res_id_or_builder(Self) -> ResourceProto_AndroidImageResourceByResIdOrBuilder
}

///|
pub impl IsResourceProto_AndroidImageResourceByResIdOrBuilder for ResourceProto_AndroidImageResourceByResIdOrBuilder with fn as_resource_proto_android_image_resource_by_res_id_or_builder(
  self,
) {
  self
}

///|
pub extend ResourceProto_AndroidImageResourceByResIdOrBuilder with IsResourceProto_AndroidImageResourceByResIdOrBuilder::{
  as_resource_proto_android_image_resource_by_res_id_or_builder,
}
