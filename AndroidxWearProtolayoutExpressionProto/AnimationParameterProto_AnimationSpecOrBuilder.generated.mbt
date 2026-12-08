///|
/// java: androidx.wear.protolayout.expression.proto.AnimationParameterProto$AnimationSpecOrBuilder
/// shell: name only
pub struct AnimationParameterProto_AnimationSpecOrBuilder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AnimationParameterProto_AnimationSpecOrBuilder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AnimationParameterProto_AnimationSpecOrBuilder with fn from_jobject(
  obj,
) {
  AnimationParameterProto_AnimationSpecOrBuilder(obj)
}

///|
pub impl @JniRuntime.JavaObject for AnimationParameterProto_AnimationSpecOrBuilder with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/expression/proto/AnimationParameterProto$AnimationSpecOrBuilder",
  )
}

///|
pub impl Eq for AnimationParameterProto_AnimationSpecOrBuilder with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for AnimationParameterProto_AnimationSpecOrBuilder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AnimationParameterProto_AnimationSpecOrBuilder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AnimationParameterProto_AnimationSpecOrBuilder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AnimationParameterProto_AnimationSpecOrBuilder with Eq::{
  equal,
  not_equal,
}

///|
pub extend AnimationParameterProto_AnimationSpecOrBuilder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend AnimationParameterProto_AnimationSpecOrBuilder with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for AnimationParameterProto_AnimationSpecOrBuilder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "AnimationParameterProto_AnimationSpecOrBuilder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AnimationParameterProto_AnimationSpecOrBuilder with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsAnimationParameterProto_AnimationSpecOrBuilder {
  fn as_animation_parameter_proto_animation_spec_or_builder(Self) -> AnimationParameterProto_AnimationSpecOrBuilder
}

///|
pub impl IsAnimationParameterProto_AnimationSpecOrBuilder for AnimationParameterProto_AnimationSpecOrBuilder with fn as_animation_parameter_proto_animation_spec_or_builder(
  self,
) {
  self
}

///|
pub extend AnimationParameterProto_AnimationSpecOrBuilder with IsAnimationParameterProto_AnimationSpecOrBuilder::{
  as_animation_parameter_proto_animation_spec_or_builder,
}
