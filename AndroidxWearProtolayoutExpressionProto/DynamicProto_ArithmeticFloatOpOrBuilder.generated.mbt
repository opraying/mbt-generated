///|
/// java: androidx.wear.protolayout.expression.proto.DynamicProto$ArithmeticFloatOpOrBuilder
/// shell: name only
pub struct DynamicProto_ArithmeticFloatOpOrBuilder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DynamicProto_ArithmeticFloatOpOrBuilder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DynamicProto_ArithmeticFloatOpOrBuilder with fn from_jobject(
  obj,
) {
  DynamicProto_ArithmeticFloatOpOrBuilder(obj)
}

///|
pub impl @JniRuntime.JavaObject for DynamicProto_ArithmeticFloatOpOrBuilder with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/expression/proto/DynamicProto$ArithmeticFloatOpOrBuilder",
  )
}

///|
pub impl Eq for DynamicProto_ArithmeticFloatOpOrBuilder with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for DynamicProto_ArithmeticFloatOpOrBuilder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DynamicProto_ArithmeticFloatOpOrBuilder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DynamicProto_ArithmeticFloatOpOrBuilder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DynamicProto_ArithmeticFloatOpOrBuilder with Eq::{equal, not_equal}

///|
pub extend DynamicProto_ArithmeticFloatOpOrBuilder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend DynamicProto_ArithmeticFloatOpOrBuilder with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for DynamicProto_ArithmeticFloatOpOrBuilder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "DynamicProto_ArithmeticFloatOpOrBuilder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DynamicProto_ArithmeticFloatOpOrBuilder with @debug.Debug::{to_repr}

///|
pub(open) trait IsDynamicProto_ArithmeticFloatOpOrBuilder {
  fn as_dynamic_proto_arithmetic_float_op_or_builder(Self) -> DynamicProto_ArithmeticFloatOpOrBuilder
}

///|
pub impl IsDynamicProto_ArithmeticFloatOpOrBuilder for DynamicProto_ArithmeticFloatOpOrBuilder with fn as_dynamic_proto_arithmetic_float_op_or_builder(
  self,
) {
  self
}

///|
pub extend DynamicProto_ArithmeticFloatOpOrBuilder with IsDynamicProto_ArithmeticFloatOpOrBuilder::{
  as_dynamic_proto_arithmetic_float_op_or_builder,
}
