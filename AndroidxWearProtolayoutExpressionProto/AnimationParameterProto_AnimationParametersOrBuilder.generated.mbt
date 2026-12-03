/// java: androidx.wear.protolayout.expression.proto.AnimationParameterProto$AnimationParametersOrBuilder
/// shell: name only
pub struct AnimationParameterProto_AnimationParametersOrBuilder(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for AnimationParameterProto_AnimationParametersOrBuilder with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for AnimationParameterProto_AnimationParametersOrBuilder with from_jobject(obj) {
  AnimationParameterProto_AnimationParametersOrBuilder(obj)
}

pub impl @JniRuntime.JavaObject for AnimationParameterProto_AnimationParametersOrBuilder with static_class_name() {
  Some(b"androidx/wear/protolayout/expression/proto/AnimationParameterProto$AnimationParametersOrBuilder")
}

pub impl Eq for AnimationParameterProto_AnimationParametersOrBuilder with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for AnimationParameterProto_AnimationParametersOrBuilder with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for AnimationParameterProto_AnimationParametersOrBuilder with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend AnimationParameterProto_AnimationParametersOrBuilder with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend AnimationParameterProto_AnimationParametersOrBuilder with Eq::{equal, not_equal}

pub extend AnimationParameterProto_AnimationParametersOrBuilder with Hash::{hash_combine, hash}

pub extend AnimationParameterProto_AnimationParametersOrBuilder with Show::{output, to_string}

pub impl @debug.Debug for AnimationParameterProto_AnimationParametersOrBuilder with to_repr(self) {
  @debug.Repr::opaque_("AnimationParameterProto_AnimationParametersOrBuilder", @debug.Repr::literal(self.0.to_string()))
}

pub extend AnimationParameterProto_AnimationParametersOrBuilder with @debug.Debug::{to_repr}

pub(open) trait IsAnimationParameterProto_AnimationParametersOrBuilder {
  as_animation_parameter_proto_animation_parameters_or_builder(Self) -> AnimationParameterProto_AnimationParametersOrBuilder
}

pub impl IsAnimationParameterProto_AnimationParametersOrBuilder for AnimationParameterProto_AnimationParametersOrBuilder with as_animation_parameter_proto_animation_parameters_or_builder(self) {
  self
}

pub extend AnimationParameterProto_AnimationParametersOrBuilder with IsAnimationParameterProto_AnimationParametersOrBuilder::{as_animation_parameter_proto_animation_parameters_or_builder}

