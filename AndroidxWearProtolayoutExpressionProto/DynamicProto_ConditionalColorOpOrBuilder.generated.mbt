///|
/// java: androidx.wear.protolayout.expression.proto.DynamicProto$ConditionalColorOpOrBuilder
/// shell: name only
pub struct DynamicProto_ConditionalColorOpOrBuilder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DynamicProto_ConditionalColorOpOrBuilder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DynamicProto_ConditionalColorOpOrBuilder with fn from_jobject(
  obj,
) {
  DynamicProto_ConditionalColorOpOrBuilder(obj)
}

///|
pub impl @JniRuntime.JavaObject for DynamicProto_ConditionalColorOpOrBuilder with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/expression/proto/DynamicProto$ConditionalColorOpOrBuilder",
  )
}

///|
pub impl Eq for DynamicProto_ConditionalColorOpOrBuilder with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for DynamicProto_ConditionalColorOpOrBuilder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DynamicProto_ConditionalColorOpOrBuilder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DynamicProto_ConditionalColorOpOrBuilder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DynamicProto_ConditionalColorOpOrBuilder with Eq::{equal, not_equal}

///|
pub extend DynamicProto_ConditionalColorOpOrBuilder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend DynamicProto_ConditionalColorOpOrBuilder with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for DynamicProto_ConditionalColorOpOrBuilder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "DynamicProto_ConditionalColorOpOrBuilder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DynamicProto_ConditionalColorOpOrBuilder with @debug.Debug::{to_repr}

///|
pub(open) trait IsDynamicProto_ConditionalColorOpOrBuilder {
  fn as_dynamic_proto_conditional_color_op_or_builder(Self) -> DynamicProto_ConditionalColorOpOrBuilder
}

///|
pub impl IsDynamicProto_ConditionalColorOpOrBuilder for DynamicProto_ConditionalColorOpOrBuilder with fn as_dynamic_proto_conditional_color_op_or_builder(
  self,
) {
  self
}

///|
pub extend DynamicProto_ConditionalColorOpOrBuilder with IsDynamicProto_ConditionalColorOpOrBuilder::{
  as_dynamic_proto_conditional_color_op_or_builder,
}
