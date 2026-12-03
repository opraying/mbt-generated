/// java: androidx.wear.protolayout.expression.proto.DynamicProto$AnimatableDynamicFloatOrBuilder
/// shell: name only
pub struct DynamicProto_AnimatableDynamicFloatOrBuilder(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for DynamicProto_AnimatableDynamicFloatOrBuilder with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for DynamicProto_AnimatableDynamicFloatOrBuilder with from_jobject(obj) {
  DynamicProto_AnimatableDynamicFloatOrBuilder(obj)
}

pub impl @JniRuntime.JavaObject for DynamicProto_AnimatableDynamicFloatOrBuilder with static_class_name() {
  Some(b"androidx/wear/protolayout/expression/proto/DynamicProto$AnimatableDynamicFloatOrBuilder")
}

pub impl Eq for DynamicProto_AnimatableDynamicFloatOrBuilder with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for DynamicProto_AnimatableDynamicFloatOrBuilder with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for DynamicProto_AnimatableDynamicFloatOrBuilder with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend DynamicProto_AnimatableDynamicFloatOrBuilder with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend DynamicProto_AnimatableDynamicFloatOrBuilder with Eq::{equal, not_equal}

pub extend DynamicProto_AnimatableDynamicFloatOrBuilder with Hash::{hash_combine, hash}

pub extend DynamicProto_AnimatableDynamicFloatOrBuilder with Show::{output, to_string}

pub impl @debug.Debug for DynamicProto_AnimatableDynamicFloatOrBuilder with to_repr(self) {
  @debug.Repr::opaque_("DynamicProto_AnimatableDynamicFloatOrBuilder", @debug.Repr::literal(self.0.to_string()))
}

pub extend DynamicProto_AnimatableDynamicFloatOrBuilder with @debug.Debug::{to_repr}

pub(open) trait IsDynamicProto_AnimatableDynamicFloatOrBuilder {
  as_dynamic_proto_animatable_dynamic_float_or_builder(Self) -> DynamicProto_AnimatableDynamicFloatOrBuilder
}

pub impl IsDynamicProto_AnimatableDynamicFloatOrBuilder for DynamicProto_AnimatableDynamicFloatOrBuilder with as_dynamic_proto_animatable_dynamic_float_or_builder(self) {
  self
}

pub extend DynamicProto_AnimatableDynamicFloatOrBuilder with IsDynamicProto_AnimatableDynamicFloatOrBuilder::{as_dynamic_proto_animatable_dynamic_float_or_builder}

