///|
/// java: androidx.wear.protolayout.proto.ModifiersProto$SlideInTransitionOrBuilder
/// shell: name only
pub struct ModifiersProto_SlideInTransitionOrBuilder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ModifiersProto_SlideInTransitionOrBuilder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ModifiersProto_SlideInTransitionOrBuilder with fn from_jobject(
  obj,
) {
  ModifiersProto_SlideInTransitionOrBuilder(obj)
}

///|
pub impl @JniRuntime.JavaObject for ModifiersProto_SlideInTransitionOrBuilder with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/proto/ModifiersProto$SlideInTransitionOrBuilder",
  )
}

///|
pub impl Eq for ModifiersProto_SlideInTransitionOrBuilder with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for ModifiersProto_SlideInTransitionOrBuilder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ModifiersProto_SlideInTransitionOrBuilder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ModifiersProto_SlideInTransitionOrBuilder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ModifiersProto_SlideInTransitionOrBuilder with Eq::{equal, not_equal}

///|
pub extend ModifiersProto_SlideInTransitionOrBuilder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend ModifiersProto_SlideInTransitionOrBuilder with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for ModifiersProto_SlideInTransitionOrBuilder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ModifiersProto_SlideInTransitionOrBuilder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ModifiersProto_SlideInTransitionOrBuilder with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsModifiersProto_SlideInTransitionOrBuilder {
  fn as_modifiers_proto_slide_in_transition_or_builder(Self) -> ModifiersProto_SlideInTransitionOrBuilder
}

///|
pub impl IsModifiersProto_SlideInTransitionOrBuilder for ModifiersProto_SlideInTransitionOrBuilder with fn as_modifiers_proto_slide_in_transition_or_builder(
  self,
) {
  self
}

///|
pub extend ModifiersProto_SlideInTransitionOrBuilder with IsModifiersProto_SlideInTransitionOrBuilder::{
  as_modifiers_proto_slide_in_transition_or_builder,
}
