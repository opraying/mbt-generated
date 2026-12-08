///|
/// java: androidx.wear.protolayout.proto.ModifiersProto$SlideOutTransition
/// shell: name only
pub struct ModifiersProto_SlideOutTransition(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ModifiersProto_SlideOutTransition with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ModifiersProto_SlideOutTransition with fn from_jobject(
  obj,
) {
  ModifiersProto_SlideOutTransition(obj)
}

///|
pub impl @JniRuntime.JavaObject for ModifiersProto_SlideOutTransition with fn static_class_name() {
  Some(b"androidx/wear/protolayout/proto/ModifiersProto$SlideOutTransition")
}

///|
pub impl Eq for ModifiersProto_SlideOutTransition with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ModifiersProto_SlideOutTransition with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ModifiersProto_SlideOutTransition with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ModifiersProto_SlideOutTransition with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ModifiersProto_SlideOutTransition with Eq::{equal, not_equal}

///|
pub extend ModifiersProto_SlideOutTransition with Hash::{hash_combine, hash}

///|
pub extend ModifiersProto_SlideOutTransition with Show::{output, to_string}

///|
pub impl @debug.Debug for ModifiersProto_SlideOutTransition with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ModifiersProto_SlideOutTransition",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ModifiersProto_SlideOutTransition with @debug.Debug::{to_repr}

///|
pub(open) trait IsModifiersProto_SlideOutTransition {
  fn as_modifiers_proto_slide_out_transition(Self) -> ModifiersProto_SlideOutTransition
}

///|
pub impl IsModifiersProto_SlideOutTransition for ModifiersProto_SlideOutTransition with fn as_modifiers_proto_slide_out_transition(
  self,
) {
  self
}

///|
pub extend ModifiersProto_SlideOutTransition with IsModifiersProto_SlideOutTransition::{
  as_modifiers_proto_slide_out_transition,
}

///|
pub impl IsModifiersProto_SlideOutTransitionOrBuilder for ModifiersProto_SlideOutTransition with fn as_modifiers_proto_slide_out_transition_or_builder(
  self,
) {
  ModifiersProto_SlideOutTransitionOrBuilder::from_jobject(self.0)
}

///|
pub extend ModifiersProto_SlideOutTransition with IsModifiersProto_SlideOutTransitionOrBuilder::{
  as_modifiers_proto_slide_out_transition_or_builder,
}
