/// java: androidx.wear.protolayout.proto.ModifiersProto$ExitTransition
/// shell: name only
pub struct ModifiersProto_ExitTransition(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for ModifiersProto_ExitTransition with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for ModifiersProto_ExitTransition with from_jobject(obj) {
  ModifiersProto_ExitTransition(obj)
}

pub impl @JniRuntime.JavaObject for ModifiersProto_ExitTransition with static_class_name() {
  Some(b"androidx/wear/protolayout/proto/ModifiersProto$ExitTransition")
}

pub impl Eq for ModifiersProto_ExitTransition with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for ModifiersProto_ExitTransition with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for ModifiersProto_ExitTransition with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend ModifiersProto_ExitTransition with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend ModifiersProto_ExitTransition with Eq::{equal, not_equal}

pub extend ModifiersProto_ExitTransition with Hash::{hash_combine, hash}

pub extend ModifiersProto_ExitTransition with Show::{output, to_string}

pub impl @debug.Debug for ModifiersProto_ExitTransition with to_repr(self) {
  @debug.Repr::opaque_("ModifiersProto_ExitTransition", @debug.Repr::literal(self.0.to_string()))
}

pub extend ModifiersProto_ExitTransition with @debug.Debug::{to_repr}

pub(open) trait IsModifiersProto_ExitTransition {
  as_modifiers_proto_exit_transition(Self) -> ModifiersProto_ExitTransition
}

pub impl IsModifiersProto_ExitTransition for ModifiersProto_ExitTransition with as_modifiers_proto_exit_transition(self) {
  self
}

pub extend ModifiersProto_ExitTransition with IsModifiersProto_ExitTransition::{as_modifiers_proto_exit_transition}

pub impl IsModifiersProto_ExitTransitionOrBuilder for ModifiersProto_ExitTransition with as_modifiers_proto_exit_transition_or_builder(self) {
  ModifiersProto_ExitTransitionOrBuilder::from_jobject(self.0)
}

pub extend ModifiersProto_ExitTransition with IsModifiersProto_ExitTransitionOrBuilder::{as_modifiers_proto_exit_transition_or_builder}

