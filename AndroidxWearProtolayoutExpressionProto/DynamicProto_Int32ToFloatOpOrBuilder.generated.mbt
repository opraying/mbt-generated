///|
/// java: androidx.wear.protolayout.expression.proto.DynamicProto$Int32ToFloatOpOrBuilder
/// shell: name only
pub struct DynamicProto_Int32ToFloatOpOrBuilder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DynamicProto_Int32ToFloatOpOrBuilder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DynamicProto_Int32ToFloatOpOrBuilder with fn from_jobject(
  obj,
) {
  DynamicProto_Int32ToFloatOpOrBuilder(obj)
}

///|
pub impl @JniRuntime.JavaObject for DynamicProto_Int32ToFloatOpOrBuilder with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/expression/proto/DynamicProto$Int32ToFloatOpOrBuilder",
  )
}

///|
pub impl Eq for DynamicProto_Int32ToFloatOpOrBuilder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DynamicProto_Int32ToFloatOpOrBuilder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DynamicProto_Int32ToFloatOpOrBuilder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DynamicProto_Int32ToFloatOpOrBuilder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DynamicProto_Int32ToFloatOpOrBuilder with Eq::{equal, not_equal}

///|
pub extend DynamicProto_Int32ToFloatOpOrBuilder with Hash::{hash_combine, hash}

///|
pub extend DynamicProto_Int32ToFloatOpOrBuilder with Show::{output, to_string}

///|
pub impl @debug.Debug for DynamicProto_Int32ToFloatOpOrBuilder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "DynamicProto_Int32ToFloatOpOrBuilder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DynamicProto_Int32ToFloatOpOrBuilder with @debug.Debug::{to_repr}

///|
pub(open) trait IsDynamicProto_Int32ToFloatOpOrBuilder {
  fn as_dynamic_proto_int32to_float_op_or_builder(Self) -> DynamicProto_Int32ToFloatOpOrBuilder
}

///|
pub impl IsDynamicProto_Int32ToFloatOpOrBuilder for DynamicProto_Int32ToFloatOpOrBuilder with fn as_dynamic_proto_int32to_float_op_or_builder(
  self,
) {
  self
}

///|
pub extend DynamicProto_Int32ToFloatOpOrBuilder with IsDynamicProto_Int32ToFloatOpOrBuilder::{
  as_dynamic_proto_int32to_float_op_or_builder,
}
