///|
/// java: androidx.wear.protolayout.proto.AlignmentProto$VerticalAlignmentPropOrBuilder
/// shell: name only
pub struct AlignmentProto_VerticalAlignmentPropOrBuilder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AlignmentProto_VerticalAlignmentPropOrBuilder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AlignmentProto_VerticalAlignmentPropOrBuilder with fn from_jobject(
  obj,
) {
  AlignmentProto_VerticalAlignmentPropOrBuilder(obj)
}

///|
pub impl @JniRuntime.JavaObject for AlignmentProto_VerticalAlignmentPropOrBuilder with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/proto/AlignmentProto$VerticalAlignmentPropOrBuilder",
  )
}

///|
pub impl Eq for AlignmentProto_VerticalAlignmentPropOrBuilder with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for AlignmentProto_VerticalAlignmentPropOrBuilder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AlignmentProto_VerticalAlignmentPropOrBuilder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AlignmentProto_VerticalAlignmentPropOrBuilder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AlignmentProto_VerticalAlignmentPropOrBuilder with Eq::{
  equal,
  not_equal,
}

///|
pub extend AlignmentProto_VerticalAlignmentPropOrBuilder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend AlignmentProto_VerticalAlignmentPropOrBuilder with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for AlignmentProto_VerticalAlignmentPropOrBuilder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "AlignmentProto_VerticalAlignmentPropOrBuilder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AlignmentProto_VerticalAlignmentPropOrBuilder with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsAlignmentProto_VerticalAlignmentPropOrBuilder {
  fn as_alignment_proto_vertical_alignment_prop_or_builder(Self) -> AlignmentProto_VerticalAlignmentPropOrBuilder
}

///|
pub impl IsAlignmentProto_VerticalAlignmentPropOrBuilder for AlignmentProto_VerticalAlignmentPropOrBuilder with fn as_alignment_proto_vertical_alignment_prop_or_builder(
  self,
) {
  self
}

///|
pub extend AlignmentProto_VerticalAlignmentPropOrBuilder with IsAlignmentProto_VerticalAlignmentPropOrBuilder::{
  as_alignment_proto_vertical_alignment_prop_or_builder,
}
