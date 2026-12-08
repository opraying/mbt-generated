///|
/// java: androidx.wear.protolayout.expression.proto.AnimationParameterProto$EasingOrBuilder
/// shell: name only
pub struct AnimationParameterProto_EasingOrBuilder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AnimationParameterProto_EasingOrBuilder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AnimationParameterProto_EasingOrBuilder with fn from_jobject(
  obj,
) {
  AnimationParameterProto_EasingOrBuilder(obj)
}

///|
pub impl @JniRuntime.JavaObject for AnimationParameterProto_EasingOrBuilder with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/expression/proto/AnimationParameterProto$EasingOrBuilder",
  )
}

///|
pub impl Eq for AnimationParameterProto_EasingOrBuilder with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for AnimationParameterProto_EasingOrBuilder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AnimationParameterProto_EasingOrBuilder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AnimationParameterProto_EasingOrBuilder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AnimationParameterProto_EasingOrBuilder with Eq::{equal, not_equal}

///|
pub extend AnimationParameterProto_EasingOrBuilder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend AnimationParameterProto_EasingOrBuilder with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for AnimationParameterProto_EasingOrBuilder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "AnimationParameterProto_EasingOrBuilder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AnimationParameterProto_EasingOrBuilder with @debug.Debug::{to_repr}

///|
pub(open) trait IsAnimationParameterProto_EasingOrBuilder {
  fn as_animation_parameter_proto_easing_or_builder(Self) -> AnimationParameterProto_EasingOrBuilder
}

///|
pub impl IsAnimationParameterProto_EasingOrBuilder for AnimationParameterProto_EasingOrBuilder with fn as_animation_parameter_proto_easing_or_builder(
  self,
) {
  self
}

///|
pub extend AnimationParameterProto_EasingOrBuilder with IsAnimationParameterProto_EasingOrBuilder::{
  as_animation_parameter_proto_easing_or_builder,
}
