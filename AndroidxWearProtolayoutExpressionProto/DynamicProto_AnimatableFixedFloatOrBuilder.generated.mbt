///|
/// java: androidx.wear.protolayout.expression.proto.DynamicProto$AnimatableFixedFloatOrBuilder
/// shell: name only
pub struct DynamicProto_AnimatableFixedFloatOrBuilder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DynamicProto_AnimatableFixedFloatOrBuilder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DynamicProto_AnimatableFixedFloatOrBuilder with fn from_jobject(
  obj,
) {
  DynamicProto_AnimatableFixedFloatOrBuilder(obj)
}

///|
pub impl @JniRuntime.JavaObject for DynamicProto_AnimatableFixedFloatOrBuilder with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/expression/proto/DynamicProto$AnimatableFixedFloatOrBuilder",
  )
}

///|
pub impl Eq for DynamicProto_AnimatableFixedFloatOrBuilder with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for DynamicProto_AnimatableFixedFloatOrBuilder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DynamicProto_AnimatableFixedFloatOrBuilder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DynamicProto_AnimatableFixedFloatOrBuilder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DynamicProto_AnimatableFixedFloatOrBuilder with Eq::{
  equal,
  not_equal,
}

///|
pub extend DynamicProto_AnimatableFixedFloatOrBuilder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend DynamicProto_AnimatableFixedFloatOrBuilder with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for DynamicProto_AnimatableFixedFloatOrBuilder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "DynamicProto_AnimatableFixedFloatOrBuilder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DynamicProto_AnimatableFixedFloatOrBuilder with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsDynamicProto_AnimatableFixedFloatOrBuilder {
  fn as_dynamic_proto_animatable_fixed_float_or_builder(Self) -> DynamicProto_AnimatableFixedFloatOrBuilder
}

///|
pub impl IsDynamicProto_AnimatableFixedFloatOrBuilder for DynamicProto_AnimatableFixedFloatOrBuilder with fn as_dynamic_proto_animatable_fixed_float_or_builder(
  self,
) {
  self
}

///|
pub extend DynamicProto_AnimatableFixedFloatOrBuilder with IsDynamicProto_AnimatableFixedFloatOrBuilder::{
  as_dynamic_proto_animatable_fixed_float_or_builder,
}
