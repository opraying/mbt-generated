///|
/// java: androidx.wear.protolayout.proto.AlignmentProto$VerticalAlignmentProp
/// shell: name only
pub struct AlignmentProto_VerticalAlignmentProp(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AlignmentProto_VerticalAlignmentProp with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AlignmentProto_VerticalAlignmentProp with fn from_jobject(
  obj,
) {
  AlignmentProto_VerticalAlignmentProp(obj)
}

///|
pub impl @JniRuntime.JavaObject for AlignmentProto_VerticalAlignmentProp with fn static_class_name() {
  Some(b"androidx/wear/protolayout/proto/AlignmentProto$VerticalAlignmentProp")
}

///|
pub impl Eq for AlignmentProto_VerticalAlignmentProp with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AlignmentProto_VerticalAlignmentProp with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AlignmentProto_VerticalAlignmentProp with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AlignmentProto_VerticalAlignmentProp with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AlignmentProto_VerticalAlignmentProp with Eq::{equal, not_equal}

///|
pub extend AlignmentProto_VerticalAlignmentProp with Hash::{hash_combine, hash}

///|
pub extend AlignmentProto_VerticalAlignmentProp with Show::{output, to_string}

///|
pub impl @debug.Debug for AlignmentProto_VerticalAlignmentProp with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "AlignmentProto_VerticalAlignmentProp",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AlignmentProto_VerticalAlignmentProp with @debug.Debug::{to_repr}

///|
pub(open) trait IsAlignmentProto_VerticalAlignmentProp {
  fn as_alignment_proto_vertical_alignment_prop(Self) -> AlignmentProto_VerticalAlignmentProp
}

///|
pub impl IsAlignmentProto_VerticalAlignmentProp for AlignmentProto_VerticalAlignmentProp with fn as_alignment_proto_vertical_alignment_prop(
  self,
) {
  self
}

///|
pub extend AlignmentProto_VerticalAlignmentProp with IsAlignmentProto_VerticalAlignmentProp::{
  as_alignment_proto_vertical_alignment_prop,
}

///|
pub impl IsAlignmentProto_VerticalAlignmentPropOrBuilder for AlignmentProto_VerticalAlignmentProp with fn as_alignment_proto_vertical_alignment_prop_or_builder(
  self,
) {
  AlignmentProto_VerticalAlignmentPropOrBuilder::from_jobject(self.0)
}

///|
pub extend AlignmentProto_VerticalAlignmentProp with IsAlignmentProto_VerticalAlignmentPropOrBuilder::{
  as_alignment_proto_vertical_alignment_prop_or_builder,
}
