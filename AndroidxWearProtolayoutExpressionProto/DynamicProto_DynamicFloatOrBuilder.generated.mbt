///|
/// java: androidx.wear.protolayout.expression.proto.DynamicProto$DynamicFloatOrBuilder
/// shell: name only
pub struct DynamicProto_DynamicFloatOrBuilder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DynamicProto_DynamicFloatOrBuilder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DynamicProto_DynamicFloatOrBuilder with fn from_jobject(
  obj,
) {
  DynamicProto_DynamicFloatOrBuilder(obj)
}

///|
pub impl @JniRuntime.JavaObject for DynamicProto_DynamicFloatOrBuilder with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/expression/proto/DynamicProto$DynamicFloatOrBuilder",
  )
}

///|
pub impl Eq for DynamicProto_DynamicFloatOrBuilder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DynamicProto_DynamicFloatOrBuilder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DynamicProto_DynamicFloatOrBuilder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DynamicProto_DynamicFloatOrBuilder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DynamicProto_DynamicFloatOrBuilder with Eq::{equal, not_equal}

///|
pub extend DynamicProto_DynamicFloatOrBuilder with Hash::{hash_combine, hash}

///|
pub extend DynamicProto_DynamicFloatOrBuilder with Show::{output, to_string}

///|
pub impl @debug.Debug for DynamicProto_DynamicFloatOrBuilder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "DynamicProto_DynamicFloatOrBuilder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DynamicProto_DynamicFloatOrBuilder with @debug.Debug::{to_repr}

///|
pub(open) trait IsDynamicProto_DynamicFloatOrBuilder {
  fn as_dynamic_proto_dynamic_float_or_builder(Self) -> DynamicProto_DynamicFloatOrBuilder
}

///|
pub impl IsDynamicProto_DynamicFloatOrBuilder for DynamicProto_DynamicFloatOrBuilder with fn as_dynamic_proto_dynamic_float_or_builder(
  self,
) {
  self
}

///|
pub extend DynamicProto_DynamicFloatOrBuilder with IsDynamicProto_DynamicFloatOrBuilder::{
  as_dynamic_proto_dynamic_float_or_builder,
}
