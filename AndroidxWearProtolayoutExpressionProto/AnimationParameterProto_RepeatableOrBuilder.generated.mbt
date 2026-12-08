///|
/// java: androidx.wear.protolayout.expression.proto.AnimationParameterProto$RepeatableOrBuilder
/// shell: name only
pub struct AnimationParameterProto_RepeatableOrBuilder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AnimationParameterProto_RepeatableOrBuilder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AnimationParameterProto_RepeatableOrBuilder with fn from_jobject(
  obj,
) {
  AnimationParameterProto_RepeatableOrBuilder(obj)
}

///|
pub impl @JniRuntime.JavaObject for AnimationParameterProto_RepeatableOrBuilder with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/expression/proto/AnimationParameterProto$RepeatableOrBuilder",
  )
}

///|
pub impl Eq for AnimationParameterProto_RepeatableOrBuilder with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for AnimationParameterProto_RepeatableOrBuilder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AnimationParameterProto_RepeatableOrBuilder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AnimationParameterProto_RepeatableOrBuilder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AnimationParameterProto_RepeatableOrBuilder with Eq::{
  equal,
  not_equal,
}

///|
pub extend AnimationParameterProto_RepeatableOrBuilder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend AnimationParameterProto_RepeatableOrBuilder with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for AnimationParameterProto_RepeatableOrBuilder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "AnimationParameterProto_RepeatableOrBuilder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AnimationParameterProto_RepeatableOrBuilder with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsAnimationParameterProto_RepeatableOrBuilder {
  fn as_animation_parameter_proto_repeatable_or_builder(Self) -> AnimationParameterProto_RepeatableOrBuilder
}

///|
pub impl IsAnimationParameterProto_RepeatableOrBuilder for AnimationParameterProto_RepeatableOrBuilder with fn as_animation_parameter_proto_repeatable_or_builder(
  self,
) {
  self
}

///|
pub extend AnimationParameterProto_RepeatableOrBuilder with IsAnimationParameterProto_RepeatableOrBuilder::{
  as_animation_parameter_proto_repeatable_or_builder,
}
