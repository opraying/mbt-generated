///|
/// java: androidx.wear.protolayout.proto.AlignmentProto$HorizontalAlignmentPropOrBuilder
/// shell: name only
pub struct AlignmentProto_HorizontalAlignmentPropOrBuilder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AlignmentProto_HorizontalAlignmentPropOrBuilder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AlignmentProto_HorizontalAlignmentPropOrBuilder with fn from_jobject(
  obj,
) {
  AlignmentProto_HorizontalAlignmentPropOrBuilder(obj)
}

///|
pub impl @JniRuntime.JavaObject for AlignmentProto_HorizontalAlignmentPropOrBuilder with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/proto/AlignmentProto$HorizontalAlignmentPropOrBuilder",
  )
}

///|
pub impl Eq for AlignmentProto_HorizontalAlignmentPropOrBuilder with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for AlignmentProto_HorizontalAlignmentPropOrBuilder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AlignmentProto_HorizontalAlignmentPropOrBuilder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AlignmentProto_HorizontalAlignmentPropOrBuilder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AlignmentProto_HorizontalAlignmentPropOrBuilder with Eq::{
  equal,
  not_equal,
}

///|
pub extend AlignmentProto_HorizontalAlignmentPropOrBuilder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend AlignmentProto_HorizontalAlignmentPropOrBuilder with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for AlignmentProto_HorizontalAlignmentPropOrBuilder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "AlignmentProto_HorizontalAlignmentPropOrBuilder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AlignmentProto_HorizontalAlignmentPropOrBuilder with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsAlignmentProto_HorizontalAlignmentPropOrBuilder {
  fn as_alignment_proto_horizontal_alignment_prop_or_builder(Self) -> AlignmentProto_HorizontalAlignmentPropOrBuilder
}

///|
pub impl IsAlignmentProto_HorizontalAlignmentPropOrBuilder for AlignmentProto_HorizontalAlignmentPropOrBuilder with fn as_alignment_proto_horizontal_alignment_prop_or_builder(
  self,
) {
  self
}

///|
pub extend AlignmentProto_HorizontalAlignmentPropOrBuilder with IsAlignmentProto_HorizontalAlignmentPropOrBuilder::{
  as_alignment_proto_horizontal_alignment_prop_or_builder,
}
