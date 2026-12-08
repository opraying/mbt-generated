///|
/// java: androidx.wear.protolayout.proto.ModifiersProto$SlideParentBound$Builder
/// shell: name only
pub struct ModifiersProto_SlideParentBound_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ModifiersProto_SlideParentBound_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ModifiersProto_SlideParentBound_Builder with fn from_jobject(
  obj,
) {
  ModifiersProto_SlideParentBound_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for ModifiersProto_SlideParentBound_Builder with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/proto/ModifiersProto$SlideParentBound$Builder",
  )
}

///|
pub impl Eq for ModifiersProto_SlideParentBound_Builder with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for ModifiersProto_SlideParentBound_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ModifiersProto_SlideParentBound_Builder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ModifiersProto_SlideParentBound_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ModifiersProto_SlideParentBound_Builder with Eq::{equal, not_equal}

///|
pub extend ModifiersProto_SlideParentBound_Builder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend ModifiersProto_SlideParentBound_Builder with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for ModifiersProto_SlideParentBound_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ModifiersProto_SlideParentBound_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ModifiersProto_SlideParentBound_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsModifiersProto_SlideParentBound_Builder {
  fn as_modifiers_proto_slide_parent_bound_builder(Self) -> ModifiersProto_SlideParentBound_Builder
}

///|
pub impl IsModifiersProto_SlideParentBound_Builder for ModifiersProto_SlideParentBound_Builder with fn as_modifiers_proto_slide_parent_bound_builder(
  self,
) {
  self
}

///|
pub extend ModifiersProto_SlideParentBound_Builder with IsModifiersProto_SlideParentBound_Builder::{
  as_modifiers_proto_slide_parent_bound_builder,
}

///|
pub impl IsModifiersProto_SlideParentBoundOrBuilder for ModifiersProto_SlideParentBound_Builder with fn as_modifiers_proto_slide_parent_bound_or_builder(
  self,
) {
  ModifiersProto_SlideParentBoundOrBuilder::from_jobject(self.0)
}

///|
pub extend ModifiersProto_SlideParentBound_Builder with IsModifiersProto_SlideParentBoundOrBuilder::{
  as_modifiers_proto_slide_parent_bound_or_builder,
}
