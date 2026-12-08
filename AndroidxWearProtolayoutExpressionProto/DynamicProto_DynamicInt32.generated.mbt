///|
/// java: androidx.wear.protolayout.expression.proto.DynamicProto$DynamicInt32
/// shell: name only
pub struct DynamicProto_DynamicInt32(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DynamicProto_DynamicInt32 with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DynamicProto_DynamicInt32 with fn from_jobject(
  obj,
) {
  DynamicProto_DynamicInt32(obj)
}

///|
pub impl @JniRuntime.JavaObject for DynamicProto_DynamicInt32 with fn static_class_name() {
  Some(b"androidx/wear/protolayout/expression/proto/DynamicProto$DynamicInt32")
}

///|
pub impl Eq for DynamicProto_DynamicInt32 with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DynamicProto_DynamicInt32 with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DynamicProto_DynamicInt32 with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DynamicProto_DynamicInt32 with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DynamicProto_DynamicInt32 with Eq::{equal, not_equal}

///|
pub extend DynamicProto_DynamicInt32 with Hash::{hash_combine, hash}

///|
pub extend DynamicProto_DynamicInt32 with Show::{output, to_string}

///|
pub impl @debug.Debug for DynamicProto_DynamicInt32 with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DynamicProto_DynamicInt32",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DynamicProto_DynamicInt32 with @debug.Debug::{to_repr}

///|
pub(open) trait IsDynamicProto_DynamicInt32 {
  fn as_dynamic_proto_dynamic_int32(Self) -> DynamicProto_DynamicInt32
}

///|
pub impl IsDynamicProto_DynamicInt32 for DynamicProto_DynamicInt32 with fn as_dynamic_proto_dynamic_int32(
  self,
) {
  self
}

///|
pub extend DynamicProto_DynamicInt32 with IsDynamicProto_DynamicInt32::{
  as_dynamic_proto_dynamic_int32,
}

///|
pub impl IsDynamicProto_DynamicInt32OrBuilder for DynamicProto_DynamicInt32 with fn as_dynamic_proto_dynamic_int32or_builder(
  self,
) {
  DynamicProto_DynamicInt32OrBuilder::from_jobject(self.0)
}

///|
pub extend DynamicProto_DynamicInt32 with IsDynamicProto_DynamicInt32OrBuilder::{
  as_dynamic_proto_dynamic_int32or_builder,
}
