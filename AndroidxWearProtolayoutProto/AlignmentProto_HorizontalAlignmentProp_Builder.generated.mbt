///|
/// java: androidx.wear.protolayout.proto.AlignmentProto$HorizontalAlignmentProp$Builder
/// shell: name only
pub struct AlignmentProto_HorizontalAlignmentProp_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AlignmentProto_HorizontalAlignmentProp_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AlignmentProto_HorizontalAlignmentProp_Builder with fn from_jobject(
  obj,
) {
  AlignmentProto_HorizontalAlignmentProp_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for AlignmentProto_HorizontalAlignmentProp_Builder with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/proto/AlignmentProto$HorizontalAlignmentProp$Builder",
  )
}

///|
pub impl Eq for AlignmentProto_HorizontalAlignmentProp_Builder with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for AlignmentProto_HorizontalAlignmentProp_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AlignmentProto_HorizontalAlignmentProp_Builder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AlignmentProto_HorizontalAlignmentProp_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AlignmentProto_HorizontalAlignmentProp_Builder with Eq::{
  equal,
  not_equal,
}

///|
pub extend AlignmentProto_HorizontalAlignmentProp_Builder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend AlignmentProto_HorizontalAlignmentProp_Builder with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for AlignmentProto_HorizontalAlignmentProp_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "AlignmentProto_HorizontalAlignmentProp_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AlignmentProto_HorizontalAlignmentProp_Builder with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsAlignmentProto_HorizontalAlignmentProp_Builder {
  fn as_alignment_proto_horizontal_alignment_prop_builder(Self) -> AlignmentProto_HorizontalAlignmentProp_Builder
}

///|
pub impl IsAlignmentProto_HorizontalAlignmentProp_Builder for AlignmentProto_HorizontalAlignmentProp_Builder with fn as_alignment_proto_horizontal_alignment_prop_builder(
  self,
) {
  self
}

///|
pub extend AlignmentProto_HorizontalAlignmentProp_Builder with IsAlignmentProto_HorizontalAlignmentProp_Builder::{
  as_alignment_proto_horizontal_alignment_prop_builder,
}

///|
pub impl IsAlignmentProto_HorizontalAlignmentPropOrBuilder for AlignmentProto_HorizontalAlignmentProp_Builder with fn as_alignment_proto_horizontal_alignment_prop_or_builder(
  self,
) {
  AlignmentProto_HorizontalAlignmentPropOrBuilder::from_jobject(self.0)
}

///|
pub extend AlignmentProto_HorizontalAlignmentProp_Builder with IsAlignmentProto_HorizontalAlignmentPropOrBuilder::{
  as_alignment_proto_horizontal_alignment_prop_or_builder,
}
