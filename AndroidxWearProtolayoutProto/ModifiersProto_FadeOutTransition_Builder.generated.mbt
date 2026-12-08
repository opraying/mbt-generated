///|
/// java: androidx.wear.protolayout.proto.ModifiersProto$FadeOutTransition$Builder
/// shell: name only
pub struct ModifiersProto_FadeOutTransition_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ModifiersProto_FadeOutTransition_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ModifiersProto_FadeOutTransition_Builder with fn from_jobject(
  obj,
) {
  ModifiersProto_FadeOutTransition_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for ModifiersProto_FadeOutTransition_Builder with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/proto/ModifiersProto$FadeOutTransition$Builder",
  )
}

///|
pub impl Eq for ModifiersProto_FadeOutTransition_Builder with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for ModifiersProto_FadeOutTransition_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ModifiersProto_FadeOutTransition_Builder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ModifiersProto_FadeOutTransition_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ModifiersProto_FadeOutTransition_Builder with Eq::{equal, not_equal}

///|
pub extend ModifiersProto_FadeOutTransition_Builder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend ModifiersProto_FadeOutTransition_Builder with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for ModifiersProto_FadeOutTransition_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ModifiersProto_FadeOutTransition_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ModifiersProto_FadeOutTransition_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsModifiersProto_FadeOutTransition_Builder {
  fn as_modifiers_proto_fade_out_transition_builder(Self) -> ModifiersProto_FadeOutTransition_Builder
}

///|
pub impl IsModifiersProto_FadeOutTransition_Builder for ModifiersProto_FadeOutTransition_Builder with fn as_modifiers_proto_fade_out_transition_builder(
  self,
) {
  self
}

///|
pub extend ModifiersProto_FadeOutTransition_Builder with IsModifiersProto_FadeOutTransition_Builder::{
  as_modifiers_proto_fade_out_transition_builder,
}

///|
pub impl IsModifiersProto_FadeOutTransitionOrBuilder for ModifiersProto_FadeOutTransition_Builder with fn as_modifiers_proto_fade_out_transition_or_builder(
  self,
) {
  ModifiersProto_FadeOutTransitionOrBuilder::from_jobject(self.0)
}

///|
pub extend ModifiersProto_FadeOutTransition_Builder with IsModifiersProto_FadeOutTransitionOrBuilder::{
  as_modifiers_proto_fade_out_transition_or_builder,
}
