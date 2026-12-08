///|
/// java: androidx.wear.protolayout.proto.LayoutElementProto$SpanImage
/// shell: name only
pub struct LayoutElementProto_SpanImage(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LayoutElementProto_SpanImage with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementProto_SpanImage with fn from_jobject(
  obj,
) {
  LayoutElementProto_SpanImage(obj)
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementProto_SpanImage with fn static_class_name() {
  Some(b"androidx/wear/protolayout/proto/LayoutElementProto$SpanImage")
}

///|
pub impl Eq for LayoutElementProto_SpanImage with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LayoutElementProto_SpanImage with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LayoutElementProto_SpanImage with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LayoutElementProto_SpanImage with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LayoutElementProto_SpanImage with Eq::{equal, not_equal}

///|
pub extend LayoutElementProto_SpanImage with Hash::{hash_combine, hash}

///|
pub extend LayoutElementProto_SpanImage with Show::{output, to_string}

///|
pub impl @debug.Debug for LayoutElementProto_SpanImage with fn to_repr(self) {
  @debug.Repr::opaque_(
    "LayoutElementProto_SpanImage",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LayoutElementProto_SpanImage with @debug.Debug::{to_repr}

///|
pub(open) trait IsLayoutElementProto_SpanImage {
  fn as_layout_element_proto_span_image(Self) -> LayoutElementProto_SpanImage
}

///|
pub impl IsLayoutElementProto_SpanImage for LayoutElementProto_SpanImage with fn as_layout_element_proto_span_image(
  self,
) {
  self
}

///|
pub extend LayoutElementProto_SpanImage with IsLayoutElementProto_SpanImage::{
  as_layout_element_proto_span_image,
}

///|
pub impl IsLayoutElementProto_SpanImageOrBuilder for LayoutElementProto_SpanImage with fn as_layout_element_proto_span_image_or_builder(
  self,
) {
  LayoutElementProto_SpanImageOrBuilder::from_jobject(self.0)
}

///|
pub extend LayoutElementProto_SpanImage with IsLayoutElementProto_SpanImageOrBuilder::{
  as_layout_element_proto_span_image_or_builder,
}
