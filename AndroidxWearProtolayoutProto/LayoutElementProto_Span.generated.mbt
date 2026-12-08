///|
/// java: androidx.wear.protolayout.proto.LayoutElementProto$Span
/// shell: name only
pub struct LayoutElementProto_Span(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LayoutElementProto_Span with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementProto_Span with fn from_jobject(
  obj,
) {
  LayoutElementProto_Span(obj)
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementProto_Span with fn static_class_name() {
  Some(b"androidx/wear/protolayout/proto/LayoutElementProto$Span")
}

///|
pub impl Eq for LayoutElementProto_Span with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LayoutElementProto_Span with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LayoutElementProto_Span with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LayoutElementProto_Span with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LayoutElementProto_Span with Eq::{equal, not_equal}

///|
pub extend LayoutElementProto_Span with Hash::{hash_combine, hash}

///|
pub extend LayoutElementProto_Span with Show::{output, to_string}

///|
pub impl @debug.Debug for LayoutElementProto_Span with fn to_repr(self) {
  @debug.Repr::opaque_(
    "LayoutElementProto_Span",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LayoutElementProto_Span with @debug.Debug::{to_repr}

///|
pub(open) trait IsLayoutElementProto_Span {
  fn as_layout_element_proto_span(Self) -> LayoutElementProto_Span
}

///|
pub impl IsLayoutElementProto_Span for LayoutElementProto_Span with fn as_layout_element_proto_span(
  self,
) {
  self
}

///|
pub extend LayoutElementProto_Span with IsLayoutElementProto_Span::{
  as_layout_element_proto_span,
}

///|
pub impl IsLayoutElementProto_SpanOrBuilder for LayoutElementProto_Span with fn as_layout_element_proto_span_or_builder(
  self,
) {
  LayoutElementProto_SpanOrBuilder::from_jobject(self.0)
}

///|
pub extend LayoutElementProto_Span with IsLayoutElementProto_SpanOrBuilder::{
  as_layout_element_proto_span_or_builder,
}
