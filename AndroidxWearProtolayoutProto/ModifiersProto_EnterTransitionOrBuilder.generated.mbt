///|
/// java: androidx.wear.protolayout.proto.ModifiersProto$EnterTransitionOrBuilder
/// shell: name only
pub struct ModifiersProto_EnterTransitionOrBuilder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ModifiersProto_EnterTransitionOrBuilder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ModifiersProto_EnterTransitionOrBuilder with fn from_jobject(
  obj,
) {
  ModifiersProto_EnterTransitionOrBuilder(obj)
}

///|
pub impl @JniRuntime.JavaObject for ModifiersProto_EnterTransitionOrBuilder with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/proto/ModifiersProto$EnterTransitionOrBuilder",
  )
}

///|
pub impl Eq for ModifiersProto_EnterTransitionOrBuilder with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for ModifiersProto_EnterTransitionOrBuilder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ModifiersProto_EnterTransitionOrBuilder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ModifiersProto_EnterTransitionOrBuilder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ModifiersProto_EnterTransitionOrBuilder with Eq::{equal, not_equal}

///|
pub extend ModifiersProto_EnterTransitionOrBuilder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend ModifiersProto_EnterTransitionOrBuilder with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for ModifiersProto_EnterTransitionOrBuilder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ModifiersProto_EnterTransitionOrBuilder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ModifiersProto_EnterTransitionOrBuilder with @debug.Debug::{to_repr}

///|
pub(open) trait IsModifiersProto_EnterTransitionOrBuilder {
  fn as_modifiers_proto_enter_transition_or_builder(Self) -> ModifiersProto_EnterTransitionOrBuilder
}

///|
pub impl IsModifiersProto_EnterTransitionOrBuilder for ModifiersProto_EnterTransitionOrBuilder with fn as_modifiers_proto_enter_transition_or_builder(
  self,
) {
  self
}

///|
pub extend ModifiersProto_EnterTransitionOrBuilder with IsModifiersProto_EnterTransitionOrBuilder::{
  as_modifiers_proto_enter_transition_or_builder,
}
