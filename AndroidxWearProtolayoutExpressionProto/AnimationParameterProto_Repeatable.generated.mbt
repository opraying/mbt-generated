///|
/// java: androidx.wear.protolayout.expression.proto.AnimationParameterProto$Repeatable
/// shell: name only
pub struct AnimationParameterProto_Repeatable(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AnimationParameterProto_Repeatable with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AnimationParameterProto_Repeatable with fn from_jobject(
  obj,
) {
  AnimationParameterProto_Repeatable(obj)
}

///|
pub impl @JniRuntime.JavaObject for AnimationParameterProto_Repeatable with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/expression/proto/AnimationParameterProto$Repeatable",
  )
}

///|
pub impl Eq for AnimationParameterProto_Repeatable with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AnimationParameterProto_Repeatable with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AnimationParameterProto_Repeatable with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AnimationParameterProto_Repeatable with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AnimationParameterProto_Repeatable with Eq::{equal, not_equal}

///|
pub extend AnimationParameterProto_Repeatable with Hash::{hash_combine, hash}

///|
pub extend AnimationParameterProto_Repeatable with Show::{output, to_string}

///|
pub impl @debug.Debug for AnimationParameterProto_Repeatable with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "AnimationParameterProto_Repeatable",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AnimationParameterProto_Repeatable with @debug.Debug::{to_repr}

///|
pub(open) trait IsAnimationParameterProto_Repeatable {
  fn as_animation_parameter_proto_repeatable(Self) -> AnimationParameterProto_Repeatable
}

///|
pub impl IsAnimationParameterProto_Repeatable for AnimationParameterProto_Repeatable with fn as_animation_parameter_proto_repeatable(
  self,
) {
  self
}

///|
pub extend AnimationParameterProto_Repeatable with IsAnimationParameterProto_Repeatable::{
  as_animation_parameter_proto_repeatable,
}

///|
pub impl IsAnimationParameterProto_RepeatableOrBuilder for AnimationParameterProto_Repeatable with fn as_animation_parameter_proto_repeatable_or_builder(
  self,
) {
  AnimationParameterProto_RepeatableOrBuilder::from_jobject(self.0)
}

///|
pub extend AnimationParameterProto_Repeatable with IsAnimationParameterProto_RepeatableOrBuilder::{
  as_animation_parameter_proto_repeatable_or_builder,
}
