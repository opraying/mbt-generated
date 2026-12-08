///|
/// java: androidx.wear.protolayout.proto.LayoutElementProto$SpanImageOrBuilder
/// shell: name only
pub struct LayoutElementProto_SpanImageOrBuilder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LayoutElementProto_SpanImageOrBuilder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementProto_SpanImageOrBuilder with fn from_jobject(
  obj,
) {
  LayoutElementProto_SpanImageOrBuilder(obj)
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementProto_SpanImageOrBuilder with fn static_class_name() {
  Some(b"androidx/wear/protolayout/proto/LayoutElementProto$SpanImageOrBuilder")
}

///|
pub impl Eq for LayoutElementProto_SpanImageOrBuilder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LayoutElementProto_SpanImageOrBuilder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LayoutElementProto_SpanImageOrBuilder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LayoutElementProto_SpanImageOrBuilder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LayoutElementProto_SpanImageOrBuilder with Eq::{equal, not_equal}

///|
pub extend LayoutElementProto_SpanImageOrBuilder with Hash::{hash_combine, hash}

///|
pub extend LayoutElementProto_SpanImageOrBuilder with Show::{output, to_string}

///|
pub impl @debug.Debug for LayoutElementProto_SpanImageOrBuilder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "LayoutElementProto_SpanImageOrBuilder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LayoutElementProto_SpanImageOrBuilder with @debug.Debug::{to_repr}

///|
pub(open) trait IsLayoutElementProto_SpanImageOrBuilder {
  fn as_layout_element_proto_span_image_or_builder(Self) -> LayoutElementProto_SpanImageOrBuilder
}

///|
pub impl IsLayoutElementProto_SpanImageOrBuilder for LayoutElementProto_SpanImageOrBuilder with fn as_layout_element_proto_span_image_or_builder(
  self,
) {
  self
}

///|
pub extend LayoutElementProto_SpanImageOrBuilder with IsLayoutElementProto_SpanImageOrBuilder::{
  as_layout_element_proto_span_image_or_builder,
}
