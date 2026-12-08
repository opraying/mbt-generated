///|
/// java: androidx.wear.protolayout.proto.LayoutElementProto$SpanVerticalAlignmentProp
/// shell: name only
pub struct LayoutElementProto_SpanVerticalAlignmentProp(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LayoutElementProto_SpanVerticalAlignmentProp with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementProto_SpanVerticalAlignmentProp with fn from_jobject(
  obj,
) {
  LayoutElementProto_SpanVerticalAlignmentProp(obj)
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementProto_SpanVerticalAlignmentProp with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/proto/LayoutElementProto$SpanVerticalAlignmentProp",
  )
}

///|
pub impl Eq for LayoutElementProto_SpanVerticalAlignmentProp with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for LayoutElementProto_SpanVerticalAlignmentProp with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LayoutElementProto_SpanVerticalAlignmentProp with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LayoutElementProto_SpanVerticalAlignmentProp with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LayoutElementProto_SpanVerticalAlignmentProp with Eq::{
  equal,
  not_equal,
}

///|
pub extend LayoutElementProto_SpanVerticalAlignmentProp with Hash::{
  hash_combine,
  hash,
}

///|
pub extend LayoutElementProto_SpanVerticalAlignmentProp with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for LayoutElementProto_SpanVerticalAlignmentProp with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "LayoutElementProto_SpanVerticalAlignmentProp",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LayoutElementProto_SpanVerticalAlignmentProp with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsLayoutElementProto_SpanVerticalAlignmentProp {
  fn as_layout_element_proto_span_vertical_alignment_prop(Self) -> LayoutElementProto_SpanVerticalAlignmentProp
}

///|
pub impl IsLayoutElementProto_SpanVerticalAlignmentProp for LayoutElementProto_SpanVerticalAlignmentProp with fn as_layout_element_proto_span_vertical_alignment_prop(
  self,
) {
  self
}

///|
pub extend LayoutElementProto_SpanVerticalAlignmentProp with IsLayoutElementProto_SpanVerticalAlignmentProp::{
  as_layout_element_proto_span_vertical_alignment_prop,
}

///|
pub impl IsLayoutElementProto_SpanVerticalAlignmentPropOrBuilder for LayoutElementProto_SpanVerticalAlignmentProp with fn as_layout_element_proto_span_vertical_alignment_prop_or_builder(
  self,
) {
  LayoutElementProto_SpanVerticalAlignmentPropOrBuilder::from_jobject(self.0)
}

///|
pub extend LayoutElementProto_SpanVerticalAlignmentProp with IsLayoutElementProto_SpanVerticalAlignmentPropOrBuilder::{
  as_layout_element_proto_span_vertical_alignment_prop_or_builder,
}
