///|
/// java: androidx.wear.protolayout.proto.AlignmentProto$HorizontalAlignmentProp
/// shell: name only
pub struct AlignmentProto_HorizontalAlignmentProp(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AlignmentProto_HorizontalAlignmentProp with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AlignmentProto_HorizontalAlignmentProp with fn from_jobject(
  obj,
) {
  AlignmentProto_HorizontalAlignmentProp(obj)
}

///|
pub impl @JniRuntime.JavaObject for AlignmentProto_HorizontalAlignmentProp with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/proto/AlignmentProto$HorizontalAlignmentProp",
  )
}

///|
pub impl Eq for AlignmentProto_HorizontalAlignmentProp with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for AlignmentProto_HorizontalAlignmentProp with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AlignmentProto_HorizontalAlignmentProp with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AlignmentProto_HorizontalAlignmentProp with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AlignmentProto_HorizontalAlignmentProp with Eq::{equal, not_equal}

///|
pub extend AlignmentProto_HorizontalAlignmentProp with Hash::{
  hash_combine,
  hash,
}

///|
pub extend AlignmentProto_HorizontalAlignmentProp with Show::{output, to_string}

///|
pub impl @debug.Debug for AlignmentProto_HorizontalAlignmentProp with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "AlignmentProto_HorizontalAlignmentProp",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AlignmentProto_HorizontalAlignmentProp with @debug.Debug::{to_repr}

///|
pub(open) trait IsAlignmentProto_HorizontalAlignmentProp {
  fn as_alignment_proto_horizontal_alignment_prop(Self) -> AlignmentProto_HorizontalAlignmentProp
}

///|
pub impl IsAlignmentProto_HorizontalAlignmentProp for AlignmentProto_HorizontalAlignmentProp with fn as_alignment_proto_horizontal_alignment_prop(
  self,
) {
  self
}

///|
pub extend AlignmentProto_HorizontalAlignmentProp with IsAlignmentProto_HorizontalAlignmentProp::{
  as_alignment_proto_horizontal_alignment_prop,
}

///|
pub impl IsAlignmentProto_HorizontalAlignmentPropOrBuilder for AlignmentProto_HorizontalAlignmentProp with fn as_alignment_proto_horizontal_alignment_prop_or_builder(
  self,
) {
  AlignmentProto_HorizontalAlignmentPropOrBuilder::from_jobject(self.0)
}

///|
pub extend AlignmentProto_HorizontalAlignmentProp with IsAlignmentProto_HorizontalAlignmentPropOrBuilder::{
  as_alignment_proto_horizontal_alignment_prop_or_builder,
}
