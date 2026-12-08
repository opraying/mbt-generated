///|
/// java: androidx.wear.protolayout.expression.proto.DynamicProto$ComparisonFloatOpOrBuilder
/// shell: name only
pub struct DynamicProto_ComparisonFloatOpOrBuilder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DynamicProto_ComparisonFloatOpOrBuilder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DynamicProto_ComparisonFloatOpOrBuilder with fn from_jobject(
  obj,
) {
  DynamicProto_ComparisonFloatOpOrBuilder(obj)
}

///|
pub impl @JniRuntime.JavaObject for DynamicProto_ComparisonFloatOpOrBuilder with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/expression/proto/DynamicProto$ComparisonFloatOpOrBuilder",
  )
}

///|
pub impl Eq for DynamicProto_ComparisonFloatOpOrBuilder with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for DynamicProto_ComparisonFloatOpOrBuilder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DynamicProto_ComparisonFloatOpOrBuilder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DynamicProto_ComparisonFloatOpOrBuilder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DynamicProto_ComparisonFloatOpOrBuilder with Eq::{equal, not_equal}

///|
pub extend DynamicProto_ComparisonFloatOpOrBuilder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend DynamicProto_ComparisonFloatOpOrBuilder with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for DynamicProto_ComparisonFloatOpOrBuilder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "DynamicProto_ComparisonFloatOpOrBuilder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DynamicProto_ComparisonFloatOpOrBuilder with @debug.Debug::{to_repr}

///|
pub(open) trait IsDynamicProto_ComparisonFloatOpOrBuilder {
  fn as_dynamic_proto_comparison_float_op_or_builder(Self) -> DynamicProto_ComparisonFloatOpOrBuilder
}

///|
pub impl IsDynamicProto_ComparisonFloatOpOrBuilder for DynamicProto_ComparisonFloatOpOrBuilder with fn as_dynamic_proto_comparison_float_op_or_builder(
  self,
) {
  self
}

///|
pub extend DynamicProto_ComparisonFloatOpOrBuilder with IsDynamicProto_ComparisonFloatOpOrBuilder::{
  as_dynamic_proto_comparison_float_op_or_builder,
}
