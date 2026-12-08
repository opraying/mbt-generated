///|
/// java: androidx.wear.protolayout.proto.LayoutElementProto$ImageOrBuilder
/// shell: name only
pub struct LayoutElementProto_ImageOrBuilder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LayoutElementProto_ImageOrBuilder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementProto_ImageOrBuilder with fn from_jobject(
  obj,
) {
  LayoutElementProto_ImageOrBuilder(obj)
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementProto_ImageOrBuilder with fn static_class_name() {
  Some(b"androidx/wear/protolayout/proto/LayoutElementProto$ImageOrBuilder")
}

///|
pub impl Eq for LayoutElementProto_ImageOrBuilder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LayoutElementProto_ImageOrBuilder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LayoutElementProto_ImageOrBuilder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LayoutElementProto_ImageOrBuilder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LayoutElementProto_ImageOrBuilder with Eq::{equal, not_equal}

///|
pub extend LayoutElementProto_ImageOrBuilder with Hash::{hash_combine, hash}

///|
pub extend LayoutElementProto_ImageOrBuilder with Show::{output, to_string}

///|
pub impl @debug.Debug for LayoutElementProto_ImageOrBuilder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "LayoutElementProto_ImageOrBuilder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LayoutElementProto_ImageOrBuilder with @debug.Debug::{to_repr}

///|
pub(open) trait IsLayoutElementProto_ImageOrBuilder {
  fn as_layout_element_proto_image_or_builder(Self) -> LayoutElementProto_ImageOrBuilder
}

///|
pub impl IsLayoutElementProto_ImageOrBuilder for LayoutElementProto_ImageOrBuilder with fn as_layout_element_proto_image_or_builder(
  self,
) {
  self
}

///|
pub extend LayoutElementProto_ImageOrBuilder with IsLayoutElementProto_ImageOrBuilder::{
  as_layout_element_proto_image_or_builder,
}
