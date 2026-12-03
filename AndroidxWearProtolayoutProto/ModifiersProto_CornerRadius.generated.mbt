/// java: androidx.wear.protolayout.proto.ModifiersProto$CornerRadius
/// shell: name only
pub struct ModifiersProto_CornerRadius(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for ModifiersProto_CornerRadius with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for ModifiersProto_CornerRadius with from_jobject(obj) {
  ModifiersProto_CornerRadius(obj)
}

pub impl @JniRuntime.JavaObject for ModifiersProto_CornerRadius with static_class_name() {
  Some(b"androidx/wear/protolayout/proto/ModifiersProto$CornerRadius")
}

pub impl Eq for ModifiersProto_CornerRadius with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for ModifiersProto_CornerRadius with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for ModifiersProto_CornerRadius with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend ModifiersProto_CornerRadius with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend ModifiersProto_CornerRadius with Eq::{equal, not_equal}

pub extend ModifiersProto_CornerRadius with Hash::{hash_combine, hash}

pub extend ModifiersProto_CornerRadius with Show::{output, to_string}

pub impl @debug.Debug for ModifiersProto_CornerRadius with to_repr(self) {
  @debug.Repr::opaque_("ModifiersProto_CornerRadius", @debug.Repr::literal(self.0.to_string()))
}

pub extend ModifiersProto_CornerRadius with @debug.Debug::{to_repr}

pub(open) trait IsModifiersProto_CornerRadius {
  as_modifiers_proto_corner_radius(Self) -> ModifiersProto_CornerRadius
}

pub impl IsModifiersProto_CornerRadius for ModifiersProto_CornerRadius with as_modifiers_proto_corner_radius(self) {
  self
}

pub extend ModifiersProto_CornerRadius with IsModifiersProto_CornerRadius::{as_modifiers_proto_corner_radius}

pub impl IsModifiersProto_CornerRadiusOrBuilder for ModifiersProto_CornerRadius with as_modifiers_proto_corner_radius_or_builder(self) {
  ModifiersProto_CornerRadiusOrBuilder::from_jobject(self.0)
}

pub extend ModifiersProto_CornerRadius with IsModifiersProto_CornerRadiusOrBuilder::{as_modifiers_proto_corner_radius_or_builder}

