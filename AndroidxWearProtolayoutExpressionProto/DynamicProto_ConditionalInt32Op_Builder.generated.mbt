///|
/// java: androidx.wear.protolayout.expression.proto.DynamicProto$ConditionalInt32Op$Builder
/// shell: name only
pub struct DynamicProto_ConditionalInt32Op_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DynamicProto_ConditionalInt32Op_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DynamicProto_ConditionalInt32Op_Builder with fn from_jobject(
  obj,
) {
  DynamicProto_ConditionalInt32Op_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for DynamicProto_ConditionalInt32Op_Builder with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/expression/proto/DynamicProto$ConditionalInt32Op$Builder",
  )
}

///|
pub impl Eq for DynamicProto_ConditionalInt32Op_Builder with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for DynamicProto_ConditionalInt32Op_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DynamicProto_ConditionalInt32Op_Builder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DynamicProto_ConditionalInt32Op_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DynamicProto_ConditionalInt32Op_Builder with Eq::{equal, not_equal}

///|
pub extend DynamicProto_ConditionalInt32Op_Builder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend DynamicProto_ConditionalInt32Op_Builder with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for DynamicProto_ConditionalInt32Op_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "DynamicProto_ConditionalInt32Op_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DynamicProto_ConditionalInt32Op_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsDynamicProto_ConditionalInt32Op_Builder {
  fn as_dynamic_proto_conditional_int32op_builder(Self) -> DynamicProto_ConditionalInt32Op_Builder
}

///|
pub impl IsDynamicProto_ConditionalInt32Op_Builder for DynamicProto_ConditionalInt32Op_Builder with fn as_dynamic_proto_conditional_int32op_builder(
  self,
) {
  self
}

///|
pub extend DynamicProto_ConditionalInt32Op_Builder with IsDynamicProto_ConditionalInt32Op_Builder::{
  as_dynamic_proto_conditional_int32op_builder,
}

///|
pub impl IsDynamicProto_ConditionalInt32OpOrBuilder for DynamicProto_ConditionalInt32Op_Builder with fn as_dynamic_proto_conditional_int32op_or_builder(
  self,
) {
  DynamicProto_ConditionalInt32OpOrBuilder::from_jobject(self.0)
}

///|
pub extend DynamicProto_ConditionalInt32Op_Builder with IsDynamicProto_ConditionalInt32OpOrBuilder::{
  as_dynamic_proto_conditional_int32op_or_builder,
}
