/// java: androidx.wear.protolayout.proto.ModifiersProto$ExitTransitionOrBuilder
/// shell: name only
pub struct ModifiersProto_ExitTransitionOrBuilder(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for ModifiersProto_ExitTransitionOrBuilder with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for ModifiersProto_ExitTransitionOrBuilder with from_jobject(obj) {
  ModifiersProto_ExitTransitionOrBuilder(obj)
}

pub impl @JniRuntime.JavaObject for ModifiersProto_ExitTransitionOrBuilder with static_class_name() {
  Some(b"androidx/wear/protolayout/proto/ModifiersProto$ExitTransitionOrBuilder")
}

pub impl Eq for ModifiersProto_ExitTransitionOrBuilder with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for ModifiersProto_ExitTransitionOrBuilder with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for ModifiersProto_ExitTransitionOrBuilder with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend ModifiersProto_ExitTransitionOrBuilder with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend ModifiersProto_ExitTransitionOrBuilder with Eq::{equal, not_equal}

pub extend ModifiersProto_ExitTransitionOrBuilder with Hash::{hash_combine, hash}

pub extend ModifiersProto_ExitTransitionOrBuilder with Show::{output, to_string}

pub impl @debug.Debug for ModifiersProto_ExitTransitionOrBuilder with to_repr(self) {
  @debug.Repr::opaque_("ModifiersProto_ExitTransitionOrBuilder", @debug.Repr::literal(self.0.to_string()))
}

pub extend ModifiersProto_ExitTransitionOrBuilder with @debug.Debug::{to_repr}

pub(open) trait IsModifiersProto_ExitTransitionOrBuilder {
  as_modifiers_proto_exit_transition_or_builder(Self) -> ModifiersProto_ExitTransitionOrBuilder
}

pub impl IsModifiersProto_ExitTransitionOrBuilder for ModifiersProto_ExitTransitionOrBuilder with as_modifiers_proto_exit_transition_or_builder(self) {
  self
}

pub extend ModifiersProto_ExitTransitionOrBuilder with IsModifiersProto_ExitTransitionOrBuilder::{as_modifiers_proto_exit_transition_or_builder}

