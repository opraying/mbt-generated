///|
/// java: androidx.wear.protolayout.proto.LayoutElementProto$SpanText
/// shell: name only
pub struct LayoutElementProto_SpanText(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LayoutElementProto_SpanText with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementProto_SpanText with fn from_jobject(
  obj,
) {
  LayoutElementProto_SpanText(obj)
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementProto_SpanText with fn static_class_name() {
  Some(b"androidx/wear/protolayout/proto/LayoutElementProto$SpanText")
}

///|
pub impl Eq for LayoutElementProto_SpanText with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LayoutElementProto_SpanText with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LayoutElementProto_SpanText with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LayoutElementProto_SpanText with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LayoutElementProto_SpanText with Eq::{equal, not_equal}

///|
pub extend LayoutElementProto_SpanText with Hash::{hash_combine, hash}

///|
pub extend LayoutElementProto_SpanText with Show::{output, to_string}

///|
pub impl @debug.Debug for LayoutElementProto_SpanText with fn to_repr(self) {
  @debug.Repr::opaque_(
    "LayoutElementProto_SpanText",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LayoutElementProto_SpanText with @debug.Debug::{to_repr}

///|
pub(open) trait IsLayoutElementProto_SpanText {
  fn as_layout_element_proto_span_text(Self) -> LayoutElementProto_SpanText
}

///|
pub impl IsLayoutElementProto_SpanText for LayoutElementProto_SpanText with fn as_layout_element_proto_span_text(
  self,
) {
  self
}

///|
pub extend LayoutElementProto_SpanText with IsLayoutElementProto_SpanText::{
  as_layout_element_proto_span_text,
}

///|
pub impl IsLayoutElementProto_SpanTextOrBuilder for LayoutElementProto_SpanText with fn as_layout_element_proto_span_text_or_builder(
  self,
) {
  LayoutElementProto_SpanTextOrBuilder::from_jobject(self.0)
}

///|
pub extend LayoutElementProto_SpanText with IsLayoutElementProto_SpanTextOrBuilder::{
  as_layout_element_proto_span_text_or_builder,
}
