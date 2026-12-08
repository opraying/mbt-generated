///|
/// java: androidx.wear.protolayout.proto.AlignmentProto$TextAlignmentPropOrBuilder
/// shell: name only
pub struct AlignmentProto_TextAlignmentPropOrBuilder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AlignmentProto_TextAlignmentPropOrBuilder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AlignmentProto_TextAlignmentPropOrBuilder with fn from_jobject(
  obj,
) {
  AlignmentProto_TextAlignmentPropOrBuilder(obj)
}

///|
pub impl @JniRuntime.JavaObject for AlignmentProto_TextAlignmentPropOrBuilder with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/proto/AlignmentProto$TextAlignmentPropOrBuilder",
  )
}

///|
pub impl Eq for AlignmentProto_TextAlignmentPropOrBuilder with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for AlignmentProto_TextAlignmentPropOrBuilder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AlignmentProto_TextAlignmentPropOrBuilder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AlignmentProto_TextAlignmentPropOrBuilder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AlignmentProto_TextAlignmentPropOrBuilder with Eq::{equal, not_equal}

///|
pub extend AlignmentProto_TextAlignmentPropOrBuilder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend AlignmentProto_TextAlignmentPropOrBuilder with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for AlignmentProto_TextAlignmentPropOrBuilder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "AlignmentProto_TextAlignmentPropOrBuilder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AlignmentProto_TextAlignmentPropOrBuilder with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsAlignmentProto_TextAlignmentPropOrBuilder {
  fn as_alignment_proto_text_alignment_prop_or_builder(Self) -> AlignmentProto_TextAlignmentPropOrBuilder
}

///|
pub impl IsAlignmentProto_TextAlignmentPropOrBuilder for AlignmentProto_TextAlignmentPropOrBuilder with fn as_alignment_proto_text_alignment_prop_or_builder(
  self,
) {
  self
}

///|
pub extend AlignmentProto_TextAlignmentPropOrBuilder with IsAlignmentProto_TextAlignmentPropOrBuilder::{
  as_alignment_proto_text_alignment_prop_or_builder,
}
