///|
/// java: androidx.wear.protolayout.proto.AlignmentProto$ArcAnchorTypeProp
/// shell: name only
pub struct AlignmentProto_ArcAnchorTypeProp(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AlignmentProto_ArcAnchorTypeProp with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AlignmentProto_ArcAnchorTypeProp with fn from_jobject(
  obj,
) {
  AlignmentProto_ArcAnchorTypeProp(obj)
}

///|
pub impl @JniRuntime.JavaObject for AlignmentProto_ArcAnchorTypeProp with fn static_class_name() {
  Some(b"androidx/wear/protolayout/proto/AlignmentProto$ArcAnchorTypeProp")
}

///|
pub impl Eq for AlignmentProto_ArcAnchorTypeProp with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AlignmentProto_ArcAnchorTypeProp with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AlignmentProto_ArcAnchorTypeProp with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AlignmentProto_ArcAnchorTypeProp with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AlignmentProto_ArcAnchorTypeProp with Eq::{equal, not_equal}

///|
pub extend AlignmentProto_ArcAnchorTypeProp with Hash::{hash_combine, hash}

///|
pub extend AlignmentProto_ArcAnchorTypeProp with Show::{output, to_string}

///|
pub impl @debug.Debug for AlignmentProto_ArcAnchorTypeProp with fn to_repr(self) {
  @debug.Repr::opaque_(
    "AlignmentProto_ArcAnchorTypeProp",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AlignmentProto_ArcAnchorTypeProp with @debug.Debug::{to_repr}

///|
pub(open) trait IsAlignmentProto_ArcAnchorTypeProp {
  fn as_alignment_proto_arc_anchor_type_prop(Self) -> AlignmentProto_ArcAnchorTypeProp
}

///|
pub impl IsAlignmentProto_ArcAnchorTypeProp for AlignmentProto_ArcAnchorTypeProp with fn as_alignment_proto_arc_anchor_type_prop(
  self,
) {
  self
}

///|
pub extend AlignmentProto_ArcAnchorTypeProp with IsAlignmentProto_ArcAnchorTypeProp::{
  as_alignment_proto_arc_anchor_type_prop,
}

///|
pub impl IsAlignmentProto_ArcAnchorTypePropOrBuilder for AlignmentProto_ArcAnchorTypeProp with fn as_alignment_proto_arc_anchor_type_prop_or_builder(
  self,
) {
  AlignmentProto_ArcAnchorTypePropOrBuilder::from_jobject(self.0)
}

///|
pub extend AlignmentProto_ArcAnchorTypeProp with IsAlignmentProto_ArcAnchorTypePropOrBuilder::{
  as_alignment_proto_arc_anchor_type_prop_or_builder,
}
