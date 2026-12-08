///|
/// java: androidx.wear.protolayout.proto.LayoutElementProto$SpanVerticalAlignmentPropOrBuilder
/// shell: name only
pub struct LayoutElementProto_SpanVerticalAlignmentPropOrBuilder(
  @JniRuntime.JObject,
)

///|
pub impl @JniRuntime.JavaObject for LayoutElementProto_SpanVerticalAlignmentPropOrBuilder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementProto_SpanVerticalAlignmentPropOrBuilder with fn from_jobject(
  obj,
) {
  LayoutElementProto_SpanVerticalAlignmentPropOrBuilder(obj)
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementProto_SpanVerticalAlignmentPropOrBuilder with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/proto/LayoutElementProto$SpanVerticalAlignmentPropOrBuilder",
  )
}

///|
pub impl Eq for LayoutElementProto_SpanVerticalAlignmentPropOrBuilder with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for LayoutElementProto_SpanVerticalAlignmentPropOrBuilder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LayoutElementProto_SpanVerticalAlignmentPropOrBuilder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LayoutElementProto_SpanVerticalAlignmentPropOrBuilder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LayoutElementProto_SpanVerticalAlignmentPropOrBuilder with Eq::{
  equal,
  not_equal,
}

///|
pub extend LayoutElementProto_SpanVerticalAlignmentPropOrBuilder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend LayoutElementProto_SpanVerticalAlignmentPropOrBuilder with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for LayoutElementProto_SpanVerticalAlignmentPropOrBuilder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "LayoutElementProto_SpanVerticalAlignmentPropOrBuilder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LayoutElementProto_SpanVerticalAlignmentPropOrBuilder with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsLayoutElementProto_SpanVerticalAlignmentPropOrBuilder {
  fn as_layout_element_proto_span_vertical_alignment_prop_or_builder(Self) -> LayoutElementProto_SpanVerticalAlignmentPropOrBuilder
}

///|
pub impl IsLayoutElementProto_SpanVerticalAlignmentPropOrBuilder for LayoutElementProto_SpanVerticalAlignmentPropOrBuilder with fn as_layout_element_proto_span_vertical_alignment_prop_or_builder(
  self,
) {
  self
}

///|
pub extend LayoutElementProto_SpanVerticalAlignmentPropOrBuilder with IsLayoutElementProto_SpanVerticalAlignmentPropOrBuilder::{
  as_layout_element_proto_span_vertical_alignment_prop_or_builder,
}
