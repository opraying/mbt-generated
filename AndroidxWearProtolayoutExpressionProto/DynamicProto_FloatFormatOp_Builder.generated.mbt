///|
/// java: androidx.wear.protolayout.expression.proto.DynamicProto$FloatFormatOp$Builder
/// shell: name only
pub struct DynamicProto_FloatFormatOp_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DynamicProto_FloatFormatOp_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DynamicProto_FloatFormatOp_Builder with fn from_jobject(
  obj,
) {
  DynamicProto_FloatFormatOp_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for DynamicProto_FloatFormatOp_Builder with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/expression/proto/DynamicProto$FloatFormatOp$Builder",
  )
}

///|
pub impl Eq for DynamicProto_FloatFormatOp_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DynamicProto_FloatFormatOp_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DynamicProto_FloatFormatOp_Builder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DynamicProto_FloatFormatOp_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DynamicProto_FloatFormatOp_Builder with Eq::{equal, not_equal}

///|
pub extend DynamicProto_FloatFormatOp_Builder with Hash::{hash_combine, hash}

///|
pub extend DynamicProto_FloatFormatOp_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for DynamicProto_FloatFormatOp_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "DynamicProto_FloatFormatOp_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DynamicProto_FloatFormatOp_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsDynamicProto_FloatFormatOp_Builder {
  fn as_dynamic_proto_float_format_op_builder(Self) -> DynamicProto_FloatFormatOp_Builder
}

///|
pub impl IsDynamicProto_FloatFormatOp_Builder for DynamicProto_FloatFormatOp_Builder with fn as_dynamic_proto_float_format_op_builder(
  self,
) {
  self
}

///|
pub extend DynamicProto_FloatFormatOp_Builder with IsDynamicProto_FloatFormatOp_Builder::{
  as_dynamic_proto_float_format_op_builder,
}

///|
pub impl IsDynamicProto_FloatFormatOpOrBuilder for DynamicProto_FloatFormatOp_Builder with fn as_dynamic_proto_float_format_op_or_builder(
  self,
) {
  DynamicProto_FloatFormatOpOrBuilder::from_jobject(self.0)
}

///|
pub extend DynamicProto_FloatFormatOp_Builder with IsDynamicProto_FloatFormatOpOrBuilder::{
  as_dynamic_proto_float_format_op_or_builder,
}
