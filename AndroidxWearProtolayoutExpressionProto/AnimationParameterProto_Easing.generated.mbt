///|
/// java: androidx.wear.protolayout.expression.proto.AnimationParameterProto$Easing
/// shell: name only
pub struct AnimationParameterProto_Easing(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AnimationParameterProto_Easing with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AnimationParameterProto_Easing with fn from_jobject(
  obj,
) {
  AnimationParameterProto_Easing(obj)
}

///|
pub impl @JniRuntime.JavaObject for AnimationParameterProto_Easing with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/expression/proto/AnimationParameterProto$Easing",
  )
}

///|
pub impl Eq for AnimationParameterProto_Easing with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AnimationParameterProto_Easing with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AnimationParameterProto_Easing with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AnimationParameterProto_Easing with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AnimationParameterProto_Easing with Eq::{equal, not_equal}

///|
pub extend AnimationParameterProto_Easing with Hash::{hash_combine, hash}

///|
pub extend AnimationParameterProto_Easing with Show::{output, to_string}

///|
pub impl @debug.Debug for AnimationParameterProto_Easing with fn to_repr(self) {
  @debug.Repr::opaque_(
    "AnimationParameterProto_Easing",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AnimationParameterProto_Easing with @debug.Debug::{to_repr}

///|
pub(open) trait IsAnimationParameterProto_Easing {
  fn as_animation_parameter_proto_easing(Self) -> AnimationParameterProto_Easing
}

///|
pub impl IsAnimationParameterProto_Easing for AnimationParameterProto_Easing with fn as_animation_parameter_proto_easing(
  self,
) {
  self
}

///|
pub extend AnimationParameterProto_Easing with IsAnimationParameterProto_Easing::{
  as_animation_parameter_proto_easing,
}

///|
pub impl IsAnimationParameterProto_EasingOrBuilder for AnimationParameterProto_Easing with fn as_animation_parameter_proto_easing_or_builder(
  self,
) {
  AnimationParameterProto_EasingOrBuilder::from_jobject(self.0)
}

///|
pub extend AnimationParameterProto_Easing with IsAnimationParameterProto_EasingOrBuilder::{
  as_animation_parameter_proto_easing_or_builder,
}
