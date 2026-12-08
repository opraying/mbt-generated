///|
/// java: androidx.wear.protolayout.expression.proto.AnimationParameterProto$Repeatable$Builder
/// shell: name only
pub struct AnimationParameterProto_Repeatable_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AnimationParameterProto_Repeatable_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AnimationParameterProto_Repeatable_Builder with fn from_jobject(
  obj,
) {
  AnimationParameterProto_Repeatable_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for AnimationParameterProto_Repeatable_Builder with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/expression/proto/AnimationParameterProto$Repeatable$Builder",
  )
}

///|
pub impl Eq for AnimationParameterProto_Repeatable_Builder with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for AnimationParameterProto_Repeatable_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AnimationParameterProto_Repeatable_Builder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AnimationParameterProto_Repeatable_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AnimationParameterProto_Repeatable_Builder with Eq::{
  equal,
  not_equal,
}

///|
pub extend AnimationParameterProto_Repeatable_Builder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend AnimationParameterProto_Repeatable_Builder with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for AnimationParameterProto_Repeatable_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "AnimationParameterProto_Repeatable_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AnimationParameterProto_Repeatable_Builder with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsAnimationParameterProto_Repeatable_Builder {
  fn as_animation_parameter_proto_repeatable_builder(Self) -> AnimationParameterProto_Repeatable_Builder
}

///|
pub impl IsAnimationParameterProto_Repeatable_Builder for AnimationParameterProto_Repeatable_Builder with fn as_animation_parameter_proto_repeatable_builder(
  self,
) {
  self
}

///|
pub extend AnimationParameterProto_Repeatable_Builder with IsAnimationParameterProto_Repeatable_Builder::{
  as_animation_parameter_proto_repeatable_builder,
}

///|
pub impl IsAnimationParameterProto_RepeatableOrBuilder for AnimationParameterProto_Repeatable_Builder with fn as_animation_parameter_proto_repeatable_or_builder(
  self,
) {
  AnimationParameterProto_RepeatableOrBuilder::from_jobject(self.0)
}

///|
pub extend AnimationParameterProto_Repeatable_Builder with IsAnimationParameterProto_RepeatableOrBuilder::{
  as_animation_parameter_proto_repeatable_or_builder,
}
