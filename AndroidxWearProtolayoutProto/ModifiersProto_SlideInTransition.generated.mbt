///|
/// java: androidx.wear.protolayout.proto.ModifiersProto$SlideInTransition
/// shell: name only
pub struct ModifiersProto_SlideInTransition(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ModifiersProto_SlideInTransition with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ModifiersProto_SlideInTransition with fn from_jobject(
  obj,
) {
  ModifiersProto_SlideInTransition(obj)
}

///|
pub impl @JniRuntime.JavaObject for ModifiersProto_SlideInTransition with fn static_class_name() {
  Some(b"androidx/wear/protolayout/proto/ModifiersProto$SlideInTransition")
}

///|
pub impl Eq for ModifiersProto_SlideInTransition with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ModifiersProto_SlideInTransition with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ModifiersProto_SlideInTransition with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ModifiersProto_SlideInTransition with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ModifiersProto_SlideInTransition with Eq::{equal, not_equal}

///|
pub extend ModifiersProto_SlideInTransition with Hash::{hash_combine, hash}

///|
pub extend ModifiersProto_SlideInTransition with Show::{output, to_string}

///|
pub impl @debug.Debug for ModifiersProto_SlideInTransition with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ModifiersProto_SlideInTransition",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ModifiersProto_SlideInTransition with @debug.Debug::{to_repr}

///|
pub(open) trait IsModifiersProto_SlideInTransition {
  fn as_modifiers_proto_slide_in_transition(Self) -> ModifiersProto_SlideInTransition
}

///|
pub impl IsModifiersProto_SlideInTransition for ModifiersProto_SlideInTransition with fn as_modifiers_proto_slide_in_transition(
  self,
) {
  self
}

///|
pub extend ModifiersProto_SlideInTransition with IsModifiersProto_SlideInTransition::{
  as_modifiers_proto_slide_in_transition,
}

///|
pub impl IsModifiersProto_SlideInTransitionOrBuilder for ModifiersProto_SlideInTransition with fn as_modifiers_proto_slide_in_transition_or_builder(
  self,
) {
  ModifiersProto_SlideInTransitionOrBuilder::from_jobject(self.0)
}

///|
pub extend ModifiersProto_SlideInTransition with IsModifiersProto_SlideInTransitionOrBuilder::{
  as_modifiers_proto_slide_in_transition_or_builder,
}
