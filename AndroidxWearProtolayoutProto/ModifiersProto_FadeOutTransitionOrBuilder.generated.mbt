///|
/// java: androidx.wear.protolayout.proto.ModifiersProto$FadeOutTransitionOrBuilder
/// shell: name only
pub struct ModifiersProto_FadeOutTransitionOrBuilder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ModifiersProto_FadeOutTransitionOrBuilder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ModifiersProto_FadeOutTransitionOrBuilder with fn from_jobject(
  obj,
) {
  ModifiersProto_FadeOutTransitionOrBuilder(obj)
}

///|
pub impl @JniRuntime.JavaObject for ModifiersProto_FadeOutTransitionOrBuilder with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/proto/ModifiersProto$FadeOutTransitionOrBuilder",
  )
}

///|
pub impl Eq for ModifiersProto_FadeOutTransitionOrBuilder with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for ModifiersProto_FadeOutTransitionOrBuilder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ModifiersProto_FadeOutTransitionOrBuilder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ModifiersProto_FadeOutTransitionOrBuilder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ModifiersProto_FadeOutTransitionOrBuilder with Eq::{equal, not_equal}

///|
pub extend ModifiersProto_FadeOutTransitionOrBuilder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend ModifiersProto_FadeOutTransitionOrBuilder with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for ModifiersProto_FadeOutTransitionOrBuilder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ModifiersProto_FadeOutTransitionOrBuilder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ModifiersProto_FadeOutTransitionOrBuilder with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsModifiersProto_FadeOutTransitionOrBuilder {
  fn as_modifiers_proto_fade_out_transition_or_builder(Self) -> ModifiersProto_FadeOutTransitionOrBuilder
}

///|
pub impl IsModifiersProto_FadeOutTransitionOrBuilder for ModifiersProto_FadeOutTransitionOrBuilder with fn as_modifiers_proto_fade_out_transition_or_builder(
  self,
) {
  self
}

///|
pub extend ModifiersProto_FadeOutTransitionOrBuilder with IsModifiersProto_FadeOutTransitionOrBuilder::{
  as_modifiers_proto_fade_out_transition_or_builder,
}
