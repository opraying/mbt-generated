///|
/// java: androidx.wear.protolayout.proto.LayoutElementProto$SpanImage$Builder
/// shell: name only
pub struct LayoutElementProto_SpanImage_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LayoutElementProto_SpanImage_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementProto_SpanImage_Builder with fn from_jobject(
  obj,
) {
  LayoutElementProto_SpanImage_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementProto_SpanImage_Builder with fn static_class_name() {
  Some(b"androidx/wear/protolayout/proto/LayoutElementProto$SpanImage$Builder")
}

///|
pub impl Eq for LayoutElementProto_SpanImage_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LayoutElementProto_SpanImage_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LayoutElementProto_SpanImage_Builder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LayoutElementProto_SpanImage_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LayoutElementProto_SpanImage_Builder with Eq::{equal, not_equal}

///|
pub extend LayoutElementProto_SpanImage_Builder with Hash::{hash_combine, hash}

///|
pub extend LayoutElementProto_SpanImage_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for LayoutElementProto_SpanImage_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "LayoutElementProto_SpanImage_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LayoutElementProto_SpanImage_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsLayoutElementProto_SpanImage_Builder {
  fn as_layout_element_proto_span_image_builder(Self) -> LayoutElementProto_SpanImage_Builder
}

///|
pub impl IsLayoutElementProto_SpanImage_Builder for LayoutElementProto_SpanImage_Builder with fn as_layout_element_proto_span_image_builder(
  self,
) {
  self
}

///|
pub extend LayoutElementProto_SpanImage_Builder with IsLayoutElementProto_SpanImage_Builder::{
  as_layout_element_proto_span_image_builder,
}

///|
pub impl IsLayoutElementProto_SpanImageOrBuilder for LayoutElementProto_SpanImage_Builder with fn as_layout_element_proto_span_image_or_builder(
  self,
) {
  LayoutElementProto_SpanImageOrBuilder::from_jobject(self.0)
}

///|
pub extend LayoutElementProto_SpanImage_Builder with IsLayoutElementProto_SpanImageOrBuilder::{
  as_layout_element_proto_span_image_or_builder,
}
