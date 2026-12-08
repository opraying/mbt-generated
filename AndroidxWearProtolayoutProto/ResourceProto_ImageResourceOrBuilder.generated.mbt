///|
/// java: androidx.wear.protolayout.proto.ResourceProto$ImageResourceOrBuilder
/// shell: name only
pub struct ResourceProto_ImageResourceOrBuilder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ResourceProto_ImageResourceOrBuilder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ResourceProto_ImageResourceOrBuilder with fn from_jobject(
  obj,
) {
  ResourceProto_ImageResourceOrBuilder(obj)
}

///|
pub impl @JniRuntime.JavaObject for ResourceProto_ImageResourceOrBuilder with fn static_class_name() {
  Some(b"androidx/wear/protolayout/proto/ResourceProto$ImageResourceOrBuilder")
}

///|
pub impl Eq for ResourceProto_ImageResourceOrBuilder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ResourceProto_ImageResourceOrBuilder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ResourceProto_ImageResourceOrBuilder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ResourceProto_ImageResourceOrBuilder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ResourceProto_ImageResourceOrBuilder with Eq::{equal, not_equal}

///|
pub extend ResourceProto_ImageResourceOrBuilder with Hash::{hash_combine, hash}

///|
pub extend ResourceProto_ImageResourceOrBuilder with Show::{output, to_string}

///|
pub impl @debug.Debug for ResourceProto_ImageResourceOrBuilder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ResourceProto_ImageResourceOrBuilder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ResourceProto_ImageResourceOrBuilder with @debug.Debug::{to_repr}

///|
pub(open) trait IsResourceProto_ImageResourceOrBuilder {
  fn as_resource_proto_image_resource_or_builder(Self) -> ResourceProto_ImageResourceOrBuilder
}

///|
pub impl IsResourceProto_ImageResourceOrBuilder for ResourceProto_ImageResourceOrBuilder with fn as_resource_proto_image_resource_or_builder(
  self,
) {
  self
}

///|
pub extend ResourceProto_ImageResourceOrBuilder with IsResourceProto_ImageResourceOrBuilder::{
  as_resource_proto_image_resource_or_builder,
}
