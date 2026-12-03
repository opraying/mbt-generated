/// java: androidx.wear.protolayout.proto.ModifiersProto$Shadow
/// shell: name only
pub struct ModifiersProto_Shadow(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for ModifiersProto_Shadow with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for ModifiersProto_Shadow with from_jobject(obj) {
  ModifiersProto_Shadow(obj)
}

pub impl @JniRuntime.JavaObject for ModifiersProto_Shadow with static_class_name() {
  Some(b"androidx/wear/protolayout/proto/ModifiersProto$Shadow")
}

pub impl Eq for ModifiersProto_Shadow with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for ModifiersProto_Shadow with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for ModifiersProto_Shadow with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend ModifiersProto_Shadow with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend ModifiersProto_Shadow with Eq::{equal, not_equal}

pub extend ModifiersProto_Shadow with Hash::{hash_combine, hash}

pub extend ModifiersProto_Shadow with Show::{output, to_string}

pub impl @debug.Debug for ModifiersProto_Shadow with to_repr(self) {
  @debug.Repr::opaque_("ModifiersProto_Shadow", @debug.Repr::literal(self.0.to_string()))
}

pub extend ModifiersProto_Shadow with @debug.Debug::{to_repr}

pub(open) trait IsModifiersProto_Shadow {
  as_modifiers_proto_shadow(Self) -> ModifiersProto_Shadow
}

pub impl IsModifiersProto_Shadow for ModifiersProto_Shadow with as_modifiers_proto_shadow(self) {
  self
}

pub extend ModifiersProto_Shadow with IsModifiersProto_Shadow::{as_modifiers_proto_shadow}

pub impl IsModifiersProto_ShadowOrBuilder for ModifiersProto_Shadow with as_modifiers_proto_shadow_or_builder(self) {
  ModifiersProto_ShadowOrBuilder::from_jobject(self.0)
}

pub extend ModifiersProto_Shadow with IsModifiersProto_ShadowOrBuilder::{as_modifiers_proto_shadow_or_builder}

