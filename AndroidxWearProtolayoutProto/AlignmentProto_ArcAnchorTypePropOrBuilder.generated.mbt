///|
/// java: androidx.wear.protolayout.proto.AlignmentProto$ArcAnchorTypePropOrBuilder
/// shell: name only
pub struct AlignmentProto_ArcAnchorTypePropOrBuilder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AlignmentProto_ArcAnchorTypePropOrBuilder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AlignmentProto_ArcAnchorTypePropOrBuilder with fn from_jobject(
  obj,
) {
  AlignmentProto_ArcAnchorTypePropOrBuilder(obj)
}

///|
pub impl @JniRuntime.JavaObject for AlignmentProto_ArcAnchorTypePropOrBuilder with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/proto/AlignmentProto$ArcAnchorTypePropOrBuilder",
  )
}

///|
pub impl Eq for AlignmentProto_ArcAnchorTypePropOrBuilder with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for AlignmentProto_ArcAnchorTypePropOrBuilder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AlignmentProto_ArcAnchorTypePropOrBuilder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AlignmentProto_ArcAnchorTypePropOrBuilder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AlignmentProto_ArcAnchorTypePropOrBuilder with Eq::{equal, not_equal}

///|
pub extend AlignmentProto_ArcAnchorTypePropOrBuilder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend AlignmentProto_ArcAnchorTypePropOrBuilder with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for AlignmentProto_ArcAnchorTypePropOrBuilder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "AlignmentProto_ArcAnchorTypePropOrBuilder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AlignmentProto_ArcAnchorTypePropOrBuilder with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsAlignmentProto_ArcAnchorTypePropOrBuilder {
  fn as_alignment_proto_arc_anchor_type_prop_or_builder(Self) -> AlignmentProto_ArcAnchorTypePropOrBuilder
}

///|
pub impl IsAlignmentProto_ArcAnchorTypePropOrBuilder for AlignmentProto_ArcAnchorTypePropOrBuilder with fn as_alignment_proto_arc_anchor_type_prop_or_builder(
  self,
) {
  self
}

///|
pub extend AlignmentProto_ArcAnchorTypePropOrBuilder with IsAlignmentProto_ArcAnchorTypePropOrBuilder::{
  as_alignment_proto_arc_anchor_type_prop_or_builder,
}
