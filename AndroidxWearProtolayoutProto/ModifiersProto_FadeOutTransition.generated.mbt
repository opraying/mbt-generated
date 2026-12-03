/// java: androidx.wear.protolayout.proto.ModifiersProto$FadeOutTransition
/// shell: name only
pub struct ModifiersProto_FadeOutTransition(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for ModifiersProto_FadeOutTransition with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for ModifiersProto_FadeOutTransition with from_jobject(obj) {
  ModifiersProto_FadeOutTransition(obj)
}

pub impl @JniRuntime.JavaObject for ModifiersProto_FadeOutTransition with static_class_name() {
  Some(b"androidx/wear/protolayout/proto/ModifiersProto$FadeOutTransition")
}

pub impl Eq for ModifiersProto_FadeOutTransition with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for ModifiersProto_FadeOutTransition with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for ModifiersProto_FadeOutTransition with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend ModifiersProto_FadeOutTransition with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend ModifiersProto_FadeOutTransition with Eq::{equal, not_equal}

pub extend ModifiersProto_FadeOutTransition with Hash::{hash_combine, hash}

pub extend ModifiersProto_FadeOutTransition with Show::{output, to_string}

pub impl @debug.Debug for ModifiersProto_FadeOutTransition with to_repr(self) {
  @debug.Repr::opaque_("ModifiersProto_FadeOutTransition", @debug.Repr::literal(self.0.to_string()))
}

pub extend ModifiersProto_FadeOutTransition with @debug.Debug::{to_repr}

pub(open) trait IsModifiersProto_FadeOutTransition {
  as_modifiers_proto_fade_out_transition(Self) -> ModifiersProto_FadeOutTransition
}

pub impl IsModifiersProto_FadeOutTransition for ModifiersProto_FadeOutTransition with as_modifiers_proto_fade_out_transition(self) {
  self
}

pub extend ModifiersProto_FadeOutTransition with IsModifiersProto_FadeOutTransition::{as_modifiers_proto_fade_out_transition}

pub impl IsModifiersProto_FadeOutTransitionOrBuilder for ModifiersProto_FadeOutTransition with as_modifiers_proto_fade_out_transition_or_builder(self) {
  ModifiersProto_FadeOutTransitionOrBuilder::from_jobject(self.0)
}

pub extend ModifiersProto_FadeOutTransition with IsModifiersProto_FadeOutTransitionOrBuilder::{as_modifiers_proto_fade_out_transition_or_builder}

