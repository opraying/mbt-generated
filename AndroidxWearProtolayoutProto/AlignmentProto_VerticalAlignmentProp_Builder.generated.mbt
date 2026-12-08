///|
/// java: androidx.wear.protolayout.proto.AlignmentProto$VerticalAlignmentProp$Builder
/// shell: name only
pub struct AlignmentProto_VerticalAlignmentProp_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AlignmentProto_VerticalAlignmentProp_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AlignmentProto_VerticalAlignmentProp_Builder with fn from_jobject(
  obj,
) {
  AlignmentProto_VerticalAlignmentProp_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for AlignmentProto_VerticalAlignmentProp_Builder with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/proto/AlignmentProto$VerticalAlignmentProp$Builder",
  )
}

///|
pub impl Eq for AlignmentProto_VerticalAlignmentProp_Builder with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for AlignmentProto_VerticalAlignmentProp_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AlignmentProto_VerticalAlignmentProp_Builder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AlignmentProto_VerticalAlignmentProp_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AlignmentProto_VerticalAlignmentProp_Builder with Eq::{
  equal,
  not_equal,
}

///|
pub extend AlignmentProto_VerticalAlignmentProp_Builder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend AlignmentProto_VerticalAlignmentProp_Builder with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for AlignmentProto_VerticalAlignmentProp_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "AlignmentProto_VerticalAlignmentProp_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AlignmentProto_VerticalAlignmentProp_Builder with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsAlignmentProto_VerticalAlignmentProp_Builder {
  fn as_alignment_proto_vertical_alignment_prop_builder(Self) -> AlignmentProto_VerticalAlignmentProp_Builder
}

///|
pub impl IsAlignmentProto_VerticalAlignmentProp_Builder for AlignmentProto_VerticalAlignmentProp_Builder with fn as_alignment_proto_vertical_alignment_prop_builder(
  self,
) {
  self
}

///|
pub extend AlignmentProto_VerticalAlignmentProp_Builder with IsAlignmentProto_VerticalAlignmentProp_Builder::{
  as_alignment_proto_vertical_alignment_prop_builder,
}

///|
pub impl IsAlignmentProto_VerticalAlignmentPropOrBuilder for AlignmentProto_VerticalAlignmentProp_Builder with fn as_alignment_proto_vertical_alignment_prop_or_builder(
  self,
) {
  AlignmentProto_VerticalAlignmentPropOrBuilder::from_jobject(self.0)
}

///|
pub extend AlignmentProto_VerticalAlignmentProp_Builder with IsAlignmentProto_VerticalAlignmentPropOrBuilder::{
  as_alignment_proto_vertical_alignment_prop_or_builder,
}
