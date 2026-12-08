///|
/// java: androidx.wear.protolayout.expression.proto.AnimationParameterProto$AnimationParameters
/// shell: name only
pub struct AnimationParameterProto_AnimationParameters(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AnimationParameterProto_AnimationParameters with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AnimationParameterProto_AnimationParameters with fn from_jobject(
  obj,
) {
  AnimationParameterProto_AnimationParameters(obj)
}

///|
pub impl @JniRuntime.JavaObject for AnimationParameterProto_AnimationParameters with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/expression/proto/AnimationParameterProto$AnimationParameters",
  )
}

///|
pub impl Eq for AnimationParameterProto_AnimationParameters with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for AnimationParameterProto_AnimationParameters with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AnimationParameterProto_AnimationParameters with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AnimationParameterProto_AnimationParameters with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AnimationParameterProto_AnimationParameters with Eq::{
  equal,
  not_equal,
}

///|
pub extend AnimationParameterProto_AnimationParameters with Hash::{
  hash_combine,
  hash,
}

///|
pub extend AnimationParameterProto_AnimationParameters with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for AnimationParameterProto_AnimationParameters with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "AnimationParameterProto_AnimationParameters",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AnimationParameterProto_AnimationParameters with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsAnimationParameterProto_AnimationParameters {
  fn as_animation_parameter_proto_animation_parameters(Self) -> AnimationParameterProto_AnimationParameters
}

///|
pub impl IsAnimationParameterProto_AnimationParameters for AnimationParameterProto_AnimationParameters with fn as_animation_parameter_proto_animation_parameters(
  self,
) {
  self
}

///|
pub extend AnimationParameterProto_AnimationParameters with IsAnimationParameterProto_AnimationParameters::{
  as_animation_parameter_proto_animation_parameters,
}

///|
pub impl IsAnimationParameterProto_AnimationParametersOrBuilder for AnimationParameterProto_AnimationParameters with fn as_animation_parameter_proto_animation_parameters_or_builder(
  self,
) {
  AnimationParameterProto_AnimationParametersOrBuilder::from_jobject(self.0)
}

///|
pub extend AnimationParameterProto_AnimationParameters with IsAnimationParameterProto_AnimationParametersOrBuilder::{
  as_animation_parameter_proto_animation_parameters_or_builder,
}
