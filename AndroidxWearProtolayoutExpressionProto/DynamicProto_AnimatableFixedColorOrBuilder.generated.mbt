///|
/// java: androidx.wear.protolayout.expression.proto.DynamicProto$AnimatableFixedColorOrBuilder
/// shell: name only
pub struct DynamicProto_AnimatableFixedColorOrBuilder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DynamicProto_AnimatableFixedColorOrBuilder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DynamicProto_AnimatableFixedColorOrBuilder with fn from_jobject(
  obj,
) {
  DynamicProto_AnimatableFixedColorOrBuilder(obj)
}

///|
pub impl @JniRuntime.JavaObject for DynamicProto_AnimatableFixedColorOrBuilder with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/expression/proto/DynamicProto$AnimatableFixedColorOrBuilder",
  )
}

///|
pub impl Eq for DynamicProto_AnimatableFixedColorOrBuilder with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for DynamicProto_AnimatableFixedColorOrBuilder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DynamicProto_AnimatableFixedColorOrBuilder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DynamicProto_AnimatableFixedColorOrBuilder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DynamicProto_AnimatableFixedColorOrBuilder with Eq::{
  equal,
  not_equal,
}

///|
pub extend DynamicProto_AnimatableFixedColorOrBuilder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend DynamicProto_AnimatableFixedColorOrBuilder with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for DynamicProto_AnimatableFixedColorOrBuilder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "DynamicProto_AnimatableFixedColorOrBuilder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DynamicProto_AnimatableFixedColorOrBuilder with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsDynamicProto_AnimatableFixedColorOrBuilder {
  fn as_dynamic_proto_animatable_fixed_color_or_builder(Self) -> DynamicProto_AnimatableFixedColorOrBuilder
}

///|
pub impl IsDynamicProto_AnimatableFixedColorOrBuilder for DynamicProto_AnimatableFixedColorOrBuilder with fn as_dynamic_proto_animatable_fixed_color_or_builder(
  self,
) {
  self
}

///|
pub extend DynamicProto_AnimatableFixedColorOrBuilder with IsDynamicProto_AnimatableFixedColorOrBuilder::{
  as_dynamic_proto_animatable_fixed_color_or_builder,
}
