/// java: androidx.wear.protolayout.proto.AlignmentProto$TextAlignmentProp
/// shell: name only
pub struct AlignmentProto_TextAlignmentProp(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for AlignmentProto_TextAlignmentProp with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for AlignmentProto_TextAlignmentProp with from_jobject(obj) {
  AlignmentProto_TextAlignmentProp(obj)
}

pub impl @JniRuntime.JavaObject for AlignmentProto_TextAlignmentProp with static_class_name() {
  Some(b"androidx/wear/protolayout/proto/AlignmentProto$TextAlignmentProp")
}

pub impl Eq for AlignmentProto_TextAlignmentProp with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for AlignmentProto_TextAlignmentProp with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for AlignmentProto_TextAlignmentProp with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend AlignmentProto_TextAlignmentProp with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend AlignmentProto_TextAlignmentProp with Eq::{equal, not_equal}

pub extend AlignmentProto_TextAlignmentProp with Hash::{hash_combine, hash}

pub extend AlignmentProto_TextAlignmentProp with Show::{output, to_string}

pub impl @debug.Debug for AlignmentProto_TextAlignmentProp with to_repr(self) {
  @debug.Repr::opaque_("AlignmentProto_TextAlignmentProp", @debug.Repr::literal(self.0.to_string()))
}

pub extend AlignmentProto_TextAlignmentProp with @debug.Debug::{to_repr}

pub(open) trait IsAlignmentProto_TextAlignmentProp {
  as_alignment_proto_text_alignment_prop(Self) -> AlignmentProto_TextAlignmentProp
}

pub impl IsAlignmentProto_TextAlignmentProp for AlignmentProto_TextAlignmentProp with as_alignment_proto_text_alignment_prop(self) {
  self
}

pub extend AlignmentProto_TextAlignmentProp with IsAlignmentProto_TextAlignmentProp::{as_alignment_proto_text_alignment_prop}

pub impl IsAlignmentProto_TextAlignmentPropOrBuilder for AlignmentProto_TextAlignmentProp with as_alignment_proto_text_alignment_prop_or_builder(self) {
  AlignmentProto_TextAlignmentPropOrBuilder::from_jobject(self.0)
}

pub extend AlignmentProto_TextAlignmentProp with IsAlignmentProto_TextAlignmentPropOrBuilder::{as_alignment_proto_text_alignment_prop_or_builder}

