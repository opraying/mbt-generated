///|
/// java: androidx.wear.protolayout.expression.proto.DynamicProto$ArithmeticFloatOp$Builder
/// shell: name only
pub struct DynamicProto_ArithmeticFloatOp_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DynamicProto_ArithmeticFloatOp_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DynamicProto_ArithmeticFloatOp_Builder with fn from_jobject(
  obj,
) {
  DynamicProto_ArithmeticFloatOp_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for DynamicProto_ArithmeticFloatOp_Builder with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/expression/proto/DynamicProto$ArithmeticFloatOp$Builder",
  )
}

///|
pub impl Eq for DynamicProto_ArithmeticFloatOp_Builder with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for DynamicProto_ArithmeticFloatOp_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DynamicProto_ArithmeticFloatOp_Builder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DynamicProto_ArithmeticFloatOp_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DynamicProto_ArithmeticFloatOp_Builder with Eq::{equal, not_equal}

///|
pub extend DynamicProto_ArithmeticFloatOp_Builder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend DynamicProto_ArithmeticFloatOp_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for DynamicProto_ArithmeticFloatOp_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "DynamicProto_ArithmeticFloatOp_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DynamicProto_ArithmeticFloatOp_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsDynamicProto_ArithmeticFloatOp_Builder {
  fn as_dynamic_proto_arithmetic_float_op_builder(Self) -> DynamicProto_ArithmeticFloatOp_Builder
}

///|
pub impl IsDynamicProto_ArithmeticFloatOp_Builder for DynamicProto_ArithmeticFloatOp_Builder with fn as_dynamic_proto_arithmetic_float_op_builder(
  self,
) {
  self
}

///|
pub extend DynamicProto_ArithmeticFloatOp_Builder with IsDynamicProto_ArithmeticFloatOp_Builder::{
  as_dynamic_proto_arithmetic_float_op_builder,
}

///|
pub impl IsDynamicProto_ArithmeticFloatOpOrBuilder for DynamicProto_ArithmeticFloatOp_Builder with fn as_dynamic_proto_arithmetic_float_op_or_builder(
  self,
) {
  DynamicProto_ArithmeticFloatOpOrBuilder::from_jobject(self.0)
}

///|
pub extend DynamicProto_ArithmeticFloatOp_Builder with IsDynamicProto_ArithmeticFloatOpOrBuilder::{
  as_dynamic_proto_arithmetic_float_op_or_builder,
}
