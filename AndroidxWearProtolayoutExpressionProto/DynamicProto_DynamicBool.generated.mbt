///|
/// java: androidx.wear.protolayout.expression.proto.DynamicProto$DynamicBool
/// shell: name only
pub struct DynamicProto_DynamicBool(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DynamicProto_DynamicBool with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DynamicProto_DynamicBool with fn from_jobject(
  obj,
) {
  DynamicProto_DynamicBool(obj)
}

///|
pub impl @JniRuntime.JavaObject for DynamicProto_DynamicBool with fn static_class_name() {
  Some(b"androidx/wear/protolayout/expression/proto/DynamicProto$DynamicBool")
}

///|
pub impl Eq for DynamicProto_DynamicBool with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DynamicProto_DynamicBool with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DynamicProto_DynamicBool with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DynamicProto_DynamicBool with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DynamicProto_DynamicBool with Eq::{equal, not_equal}

///|
pub extend DynamicProto_DynamicBool with Hash::{hash_combine, hash}

///|
pub extend DynamicProto_DynamicBool with Show::{output, to_string}

///|
pub impl @debug.Debug for DynamicProto_DynamicBool with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DynamicProto_DynamicBool",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DynamicProto_DynamicBool with @debug.Debug::{to_repr}

///|
pub(open) trait IsDynamicProto_DynamicBool {
  fn as_dynamic_proto_dynamic_bool(Self) -> DynamicProto_DynamicBool
}

///|
pub impl IsDynamicProto_DynamicBool for DynamicProto_DynamicBool with fn as_dynamic_proto_dynamic_bool(
  self,
) {
  self
}

///|
pub extend DynamicProto_DynamicBool with IsDynamicProto_DynamicBool::{
  as_dynamic_proto_dynamic_bool,
}

///|
pub impl IsDynamicProto_DynamicBoolOrBuilder for DynamicProto_DynamicBool with fn as_dynamic_proto_dynamic_bool_or_builder(
  self,
) {
  DynamicProto_DynamicBoolOrBuilder::from_jobject(self.0)
}

///|
pub extend DynamicProto_DynamicBool with IsDynamicProto_DynamicBoolOrBuilder::{
  as_dynamic_proto_dynamic_bool_or_builder,
}
