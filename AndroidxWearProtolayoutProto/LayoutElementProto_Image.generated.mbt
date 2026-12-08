///|
/// java: androidx.wear.protolayout.proto.LayoutElementProto$Image
/// shell: name only
pub struct LayoutElementProto_Image(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LayoutElementProto_Image with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementProto_Image with fn from_jobject(
  obj,
) {
  LayoutElementProto_Image(obj)
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementProto_Image with fn static_class_name() {
  Some(b"androidx/wear/protolayout/proto/LayoutElementProto$Image")
}

///|
pub impl Eq for LayoutElementProto_Image with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LayoutElementProto_Image with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LayoutElementProto_Image with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LayoutElementProto_Image with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LayoutElementProto_Image with Eq::{equal, not_equal}

///|
pub extend LayoutElementProto_Image with Hash::{hash_combine, hash}

///|
pub extend LayoutElementProto_Image with Show::{output, to_string}

///|
pub impl @debug.Debug for LayoutElementProto_Image with fn to_repr(self) {
  @debug.Repr::opaque_(
    "LayoutElementProto_Image",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LayoutElementProto_Image with @debug.Debug::{to_repr}

///|
pub(open) trait IsLayoutElementProto_Image {
  fn as_layout_element_proto_image(Self) -> LayoutElementProto_Image
}

///|
pub impl IsLayoutElementProto_Image for LayoutElementProto_Image with fn as_layout_element_proto_image(
  self,
) {
  self
}

///|
pub extend LayoutElementProto_Image with IsLayoutElementProto_Image::{
  as_layout_element_proto_image,
}

///|
pub impl IsLayoutElementProto_ImageOrBuilder for LayoutElementProto_Image with fn as_layout_element_proto_image_or_builder(
  self,
) {
  LayoutElementProto_ImageOrBuilder::from_jobject(self.0)
}

///|
pub extend LayoutElementProto_Image with IsLayoutElementProto_ImageOrBuilder::{
  as_layout_element_proto_image_or_builder,
}
