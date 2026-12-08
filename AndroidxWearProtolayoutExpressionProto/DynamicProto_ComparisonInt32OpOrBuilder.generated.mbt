///|
/// java: androidx.wear.protolayout.expression.proto.DynamicProto$ComparisonInt32OpOrBuilder
/// shell: name only
pub struct DynamicProto_ComparisonInt32OpOrBuilder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DynamicProto_ComparisonInt32OpOrBuilder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DynamicProto_ComparisonInt32OpOrBuilder with fn from_jobject(
  obj,
) {
  DynamicProto_ComparisonInt32OpOrBuilder(obj)
}

///|
pub impl @JniRuntime.JavaObject for DynamicProto_ComparisonInt32OpOrBuilder with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/expression/proto/DynamicProto$ComparisonInt32OpOrBuilder",
  )
}

///|
pub impl Eq for DynamicProto_ComparisonInt32OpOrBuilder with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for DynamicProto_ComparisonInt32OpOrBuilder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DynamicProto_ComparisonInt32OpOrBuilder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DynamicProto_ComparisonInt32OpOrBuilder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DynamicProto_ComparisonInt32OpOrBuilder with Eq::{equal, not_equal}

///|
pub extend DynamicProto_ComparisonInt32OpOrBuilder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend DynamicProto_ComparisonInt32OpOrBuilder with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for DynamicProto_ComparisonInt32OpOrBuilder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "DynamicProto_ComparisonInt32OpOrBuilder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DynamicProto_ComparisonInt32OpOrBuilder with @debug.Debug::{to_repr}

///|
pub(open) trait IsDynamicProto_ComparisonInt32OpOrBuilder {
  fn as_dynamic_proto_comparison_int32op_or_builder(Self) -> DynamicProto_ComparisonInt32OpOrBuilder
}

///|
pub impl IsDynamicProto_ComparisonInt32OpOrBuilder for DynamicProto_ComparisonInt32OpOrBuilder with fn as_dynamic_proto_comparison_int32op_or_builder(
  self,
) {
  self
}

///|
pub extend DynamicProto_ComparisonInt32OpOrBuilder with IsDynamicProto_ComparisonInt32OpOrBuilder::{
  as_dynamic_proto_comparison_int32op_or_builder,
}
