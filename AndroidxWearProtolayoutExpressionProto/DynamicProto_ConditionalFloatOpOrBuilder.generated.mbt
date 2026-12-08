///|
/// java: androidx.wear.protolayout.expression.proto.DynamicProto$ConditionalFloatOpOrBuilder
/// shell: name only
pub struct DynamicProto_ConditionalFloatOpOrBuilder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DynamicProto_ConditionalFloatOpOrBuilder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DynamicProto_ConditionalFloatOpOrBuilder with fn from_jobject(
  obj,
) {
  DynamicProto_ConditionalFloatOpOrBuilder(obj)
}

///|
pub impl @JniRuntime.JavaObject for DynamicProto_ConditionalFloatOpOrBuilder with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/expression/proto/DynamicProto$ConditionalFloatOpOrBuilder",
  )
}

///|
pub impl Eq for DynamicProto_ConditionalFloatOpOrBuilder with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for DynamicProto_ConditionalFloatOpOrBuilder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DynamicProto_ConditionalFloatOpOrBuilder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DynamicProto_ConditionalFloatOpOrBuilder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DynamicProto_ConditionalFloatOpOrBuilder with Eq::{equal, not_equal}

///|
pub extend DynamicProto_ConditionalFloatOpOrBuilder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend DynamicProto_ConditionalFloatOpOrBuilder with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for DynamicProto_ConditionalFloatOpOrBuilder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "DynamicProto_ConditionalFloatOpOrBuilder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DynamicProto_ConditionalFloatOpOrBuilder with @debug.Debug::{to_repr}

///|
pub(open) trait IsDynamicProto_ConditionalFloatOpOrBuilder {
  fn as_dynamic_proto_conditional_float_op_or_builder(Self) -> DynamicProto_ConditionalFloatOpOrBuilder
}

///|
pub impl IsDynamicProto_ConditionalFloatOpOrBuilder for DynamicProto_ConditionalFloatOpOrBuilder with fn as_dynamic_proto_conditional_float_op_or_builder(
  self,
) {
  self
}

///|
pub extend DynamicProto_ConditionalFloatOpOrBuilder with IsDynamicProto_ConditionalFloatOpOrBuilder::{
  as_dynamic_proto_conditional_float_op_or_builder,
}
