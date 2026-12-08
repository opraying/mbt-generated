///|
/// java: androidx.wear.protolayout.expression.proto.DynamicProto$AnimatableDynamicInt32OrBuilder
/// shell: name only
pub struct DynamicProto_AnimatableDynamicInt32OrBuilder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DynamicProto_AnimatableDynamicInt32OrBuilder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DynamicProto_AnimatableDynamicInt32OrBuilder with fn from_jobject(
  obj,
) {
  DynamicProto_AnimatableDynamicInt32OrBuilder(obj)
}

///|
pub impl @JniRuntime.JavaObject for DynamicProto_AnimatableDynamicInt32OrBuilder with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/expression/proto/DynamicProto$AnimatableDynamicInt32OrBuilder",
  )
}

///|
pub impl Eq for DynamicProto_AnimatableDynamicInt32OrBuilder with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for DynamicProto_AnimatableDynamicInt32OrBuilder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DynamicProto_AnimatableDynamicInt32OrBuilder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DynamicProto_AnimatableDynamicInt32OrBuilder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DynamicProto_AnimatableDynamicInt32OrBuilder with Eq::{
  equal,
  not_equal,
}

///|
pub extend DynamicProto_AnimatableDynamicInt32OrBuilder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend DynamicProto_AnimatableDynamicInt32OrBuilder with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for DynamicProto_AnimatableDynamicInt32OrBuilder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "DynamicProto_AnimatableDynamicInt32OrBuilder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DynamicProto_AnimatableDynamicInt32OrBuilder with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsDynamicProto_AnimatableDynamicInt32OrBuilder {
  fn as_dynamic_proto_animatable_dynamic_int32or_builder(Self) -> DynamicProto_AnimatableDynamicInt32OrBuilder
}

///|
pub impl IsDynamicProto_AnimatableDynamicInt32OrBuilder for DynamicProto_AnimatableDynamicInt32OrBuilder with fn as_dynamic_proto_animatable_dynamic_int32or_builder(
  self,
) {
  self
}

///|
pub extend DynamicProto_AnimatableDynamicInt32OrBuilder with IsDynamicProto_AnimatableDynamicInt32OrBuilder::{
  as_dynamic_proto_animatable_dynamic_int32or_builder,
}
