///|
/// java: androidx.wear.protolayout.expression.proto.DynamicProto$ConditionalStringOpOrBuilder
/// shell: name only
pub struct DynamicProto_ConditionalStringOpOrBuilder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DynamicProto_ConditionalStringOpOrBuilder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DynamicProto_ConditionalStringOpOrBuilder with fn from_jobject(
  obj,
) {
  DynamicProto_ConditionalStringOpOrBuilder(obj)
}

///|
pub impl @JniRuntime.JavaObject for DynamicProto_ConditionalStringOpOrBuilder with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/expression/proto/DynamicProto$ConditionalStringOpOrBuilder",
  )
}

///|
pub impl Eq for DynamicProto_ConditionalStringOpOrBuilder with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for DynamicProto_ConditionalStringOpOrBuilder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DynamicProto_ConditionalStringOpOrBuilder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DynamicProto_ConditionalStringOpOrBuilder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DynamicProto_ConditionalStringOpOrBuilder with Eq::{equal, not_equal}

///|
pub extend DynamicProto_ConditionalStringOpOrBuilder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend DynamicProto_ConditionalStringOpOrBuilder with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for DynamicProto_ConditionalStringOpOrBuilder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "DynamicProto_ConditionalStringOpOrBuilder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DynamicProto_ConditionalStringOpOrBuilder with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsDynamicProto_ConditionalStringOpOrBuilder {
  fn as_dynamic_proto_conditional_string_op_or_builder(Self) -> DynamicProto_ConditionalStringOpOrBuilder
}

///|
pub impl IsDynamicProto_ConditionalStringOpOrBuilder for DynamicProto_ConditionalStringOpOrBuilder with fn as_dynamic_proto_conditional_string_op_or_builder(
  self,
) {
  self
}

///|
pub extend DynamicProto_ConditionalStringOpOrBuilder with IsDynamicProto_ConditionalStringOpOrBuilder::{
  as_dynamic_proto_conditional_string_op_or_builder,
}
