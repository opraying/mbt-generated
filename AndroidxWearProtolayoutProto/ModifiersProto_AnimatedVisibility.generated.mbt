///|
/// java: androidx.wear.protolayout.proto.ModifiersProto$AnimatedVisibility
/// shell: name only
pub struct ModifiersProto_AnimatedVisibility(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ModifiersProto_AnimatedVisibility with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ModifiersProto_AnimatedVisibility with fn from_jobject(
  obj,
) {
  ModifiersProto_AnimatedVisibility(obj)
}

///|
pub impl @JniRuntime.JavaObject for ModifiersProto_AnimatedVisibility with fn static_class_name() {
  Some(b"androidx/wear/protolayout/proto/ModifiersProto$AnimatedVisibility")
}

///|
pub impl Eq for ModifiersProto_AnimatedVisibility with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ModifiersProto_AnimatedVisibility with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ModifiersProto_AnimatedVisibility with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ModifiersProto_AnimatedVisibility with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ModifiersProto_AnimatedVisibility with Eq::{equal, not_equal}

///|
pub extend ModifiersProto_AnimatedVisibility with Hash::{hash_combine, hash}

///|
pub extend ModifiersProto_AnimatedVisibility with Show::{output, to_string}

///|
pub impl @debug.Debug for ModifiersProto_AnimatedVisibility with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ModifiersProto_AnimatedVisibility",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ModifiersProto_AnimatedVisibility with @debug.Debug::{to_repr}

///|
pub(open) trait IsModifiersProto_AnimatedVisibility {
  fn as_modifiers_proto_animated_visibility(Self) -> ModifiersProto_AnimatedVisibility
}

///|
pub impl IsModifiersProto_AnimatedVisibility for ModifiersProto_AnimatedVisibility with fn as_modifiers_proto_animated_visibility(
  self,
) {
  self
}

///|
pub extend ModifiersProto_AnimatedVisibility with IsModifiersProto_AnimatedVisibility::{
  as_modifiers_proto_animated_visibility,
}

///|
pub impl IsModifiersProto_AnimatedVisibilityOrBuilder for ModifiersProto_AnimatedVisibility with fn as_modifiers_proto_animated_visibility_or_builder(
  self,
) {
  ModifiersProto_AnimatedVisibilityOrBuilder::from_jobject(self.0)
}

///|
pub extend ModifiersProto_AnimatedVisibility with IsModifiersProto_AnimatedVisibilityOrBuilder::{
  as_modifiers_proto_animated_visibility_or_builder,
}
