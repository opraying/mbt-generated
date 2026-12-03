/// java: androidx.wear.protolayout.proto.ModifiersProto$SemanticsOrBuilder
/// shell: name only
pub struct ModifiersProto_SemanticsOrBuilder(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for ModifiersProto_SemanticsOrBuilder with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for ModifiersProto_SemanticsOrBuilder with from_jobject(obj) {
  ModifiersProto_SemanticsOrBuilder(obj)
}

pub impl @JniRuntime.JavaObject for ModifiersProto_SemanticsOrBuilder with static_class_name() {
  Some(b"androidx/wear/protolayout/proto/ModifiersProto$SemanticsOrBuilder")
}

pub impl Eq for ModifiersProto_SemanticsOrBuilder with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for ModifiersProto_SemanticsOrBuilder with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for ModifiersProto_SemanticsOrBuilder with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend ModifiersProto_SemanticsOrBuilder with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend ModifiersProto_SemanticsOrBuilder with Eq::{equal, not_equal}

pub extend ModifiersProto_SemanticsOrBuilder with Hash::{hash_combine, hash}

pub extend ModifiersProto_SemanticsOrBuilder with Show::{output, to_string}

pub impl @debug.Debug for ModifiersProto_SemanticsOrBuilder with to_repr(self) {
  @debug.Repr::opaque_("ModifiersProto_SemanticsOrBuilder", @debug.Repr::literal(self.0.to_string()))
}

pub extend ModifiersProto_SemanticsOrBuilder with @debug.Debug::{to_repr}

pub(open) trait IsModifiersProto_SemanticsOrBuilder {
  as_modifiers_proto_semantics_or_builder(Self) -> ModifiersProto_SemanticsOrBuilder
}

pub impl IsModifiersProto_SemanticsOrBuilder for ModifiersProto_SemanticsOrBuilder with as_modifiers_proto_semantics_or_builder(self) {
  self
}

pub extend ModifiersProto_SemanticsOrBuilder with IsModifiersProto_SemanticsOrBuilder::{as_modifiers_proto_semantics_or_builder}

