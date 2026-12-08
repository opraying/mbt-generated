///|
/// java: androidx.wear.protolayout.proto.LayoutElementProto$SpanTextOrBuilder
/// shell: name only
pub struct LayoutElementProto_SpanTextOrBuilder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LayoutElementProto_SpanTextOrBuilder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementProto_SpanTextOrBuilder with fn from_jobject(
  obj,
) {
  LayoutElementProto_SpanTextOrBuilder(obj)
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementProto_SpanTextOrBuilder with fn static_class_name() {
  Some(b"androidx/wear/protolayout/proto/LayoutElementProto$SpanTextOrBuilder")
}

///|
pub impl Eq for LayoutElementProto_SpanTextOrBuilder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LayoutElementProto_SpanTextOrBuilder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LayoutElementProto_SpanTextOrBuilder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LayoutElementProto_SpanTextOrBuilder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LayoutElementProto_SpanTextOrBuilder with Eq::{equal, not_equal}

///|
pub extend LayoutElementProto_SpanTextOrBuilder with Hash::{hash_combine, hash}

///|
pub extend LayoutElementProto_SpanTextOrBuilder with Show::{output, to_string}

///|
pub impl @debug.Debug for LayoutElementProto_SpanTextOrBuilder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "LayoutElementProto_SpanTextOrBuilder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LayoutElementProto_SpanTextOrBuilder with @debug.Debug::{to_repr}

///|
pub(open) trait IsLayoutElementProto_SpanTextOrBuilder {
  fn as_layout_element_proto_span_text_or_builder(Self) -> LayoutElementProto_SpanTextOrBuilder
}

///|
pub impl IsLayoutElementProto_SpanTextOrBuilder for LayoutElementProto_SpanTextOrBuilder with fn as_layout_element_proto_span_text_or_builder(
  self,
) {
  self
}

///|
pub extend LayoutElementProto_SpanTextOrBuilder with IsLayoutElementProto_SpanTextOrBuilder::{
  as_layout_element_proto_span_text_or_builder,
}
