///|
/// java: androidx.wear.protolayout.expression.proto.AnimationParameterProto$AnimationSpec$Builder
/// shell: name only
pub struct AnimationParameterProto_AnimationSpec_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AnimationParameterProto_AnimationSpec_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AnimationParameterProto_AnimationSpec_Builder with fn from_jobject(
  obj,
) {
  AnimationParameterProto_AnimationSpec_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for AnimationParameterProto_AnimationSpec_Builder with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/expression/proto/AnimationParameterProto$AnimationSpec$Builder",
  )
}

///|
pub impl Eq for AnimationParameterProto_AnimationSpec_Builder with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for AnimationParameterProto_AnimationSpec_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AnimationParameterProto_AnimationSpec_Builder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AnimationParameterProto_AnimationSpec_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AnimationParameterProto_AnimationSpec_Builder with Eq::{
  equal,
  not_equal,
}

///|
pub extend AnimationParameterProto_AnimationSpec_Builder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend AnimationParameterProto_AnimationSpec_Builder with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for AnimationParameterProto_AnimationSpec_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "AnimationParameterProto_AnimationSpec_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AnimationParameterProto_AnimationSpec_Builder with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsAnimationParameterProto_AnimationSpec_Builder {
  fn as_animation_parameter_proto_animation_spec_builder(Self) -> AnimationParameterProto_AnimationSpec_Builder
}

///|
pub impl IsAnimationParameterProto_AnimationSpec_Builder for AnimationParameterProto_AnimationSpec_Builder with fn as_animation_parameter_proto_animation_spec_builder(
  self,
) {
  self
}

///|
pub extend AnimationParameterProto_AnimationSpec_Builder with IsAnimationParameterProto_AnimationSpec_Builder::{
  as_animation_parameter_proto_animation_spec_builder,
}

///|
pub impl IsAnimationParameterProto_AnimationSpecOrBuilder for AnimationParameterProto_AnimationSpec_Builder with fn as_animation_parameter_proto_animation_spec_or_builder(
  self,
) {
  AnimationParameterProto_AnimationSpecOrBuilder::from_jobject(self.0)
}

///|
pub extend AnimationParameterProto_AnimationSpec_Builder with IsAnimationParameterProto_AnimationSpecOrBuilder::{
  as_animation_parameter_proto_animation_spec_or_builder,
}
