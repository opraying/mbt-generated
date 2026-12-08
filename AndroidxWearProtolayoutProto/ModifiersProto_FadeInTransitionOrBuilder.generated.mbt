///|
/// java: androidx.wear.protolayout.proto.ModifiersProto$FadeInTransitionOrBuilder
/// shell: name only
pub struct ModifiersProto_FadeInTransitionOrBuilder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ModifiersProto_FadeInTransitionOrBuilder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ModifiersProto_FadeInTransitionOrBuilder with fn from_jobject(
  obj,
) {
  ModifiersProto_FadeInTransitionOrBuilder(obj)
}

///|
pub impl @JniRuntime.JavaObject for ModifiersProto_FadeInTransitionOrBuilder with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/proto/ModifiersProto$FadeInTransitionOrBuilder",
  )
}

///|
pub impl Eq for ModifiersProto_FadeInTransitionOrBuilder with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for ModifiersProto_FadeInTransitionOrBuilder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ModifiersProto_FadeInTransitionOrBuilder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ModifiersProto_FadeInTransitionOrBuilder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ModifiersProto_FadeInTransitionOrBuilder with Eq::{equal, not_equal}

///|
pub extend ModifiersProto_FadeInTransitionOrBuilder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend ModifiersProto_FadeInTransitionOrBuilder with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for ModifiersProto_FadeInTransitionOrBuilder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ModifiersProto_FadeInTransitionOrBuilder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ModifiersProto_FadeInTransitionOrBuilder with @debug.Debug::{to_repr}

///|
pub(open) trait IsModifiersProto_FadeInTransitionOrBuilder {
  fn as_modifiers_proto_fade_in_transition_or_builder(Self) -> ModifiersProto_FadeInTransitionOrBuilder
}

///|
pub impl IsModifiersProto_FadeInTransitionOrBuilder for ModifiersProto_FadeInTransitionOrBuilder with fn as_modifiers_proto_fade_in_transition_or_builder(
  self,
) {
  self
}

///|
pub extend ModifiersProto_FadeInTransitionOrBuilder with IsModifiersProto_FadeInTransitionOrBuilder::{
  as_modifiers_proto_fade_in_transition_or_builder,
}
