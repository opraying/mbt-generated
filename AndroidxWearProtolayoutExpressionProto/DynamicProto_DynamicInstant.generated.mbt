///|
/// java: androidx.wear.protolayout.expression.proto.DynamicProto$DynamicInstant
/// shell: name only
pub struct DynamicProto_DynamicInstant(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DynamicProto_DynamicInstant with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DynamicProto_DynamicInstant with fn from_jobject(
  obj,
) {
  DynamicProto_DynamicInstant(obj)
}

///|
pub impl @JniRuntime.JavaObject for DynamicProto_DynamicInstant with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/expression/proto/DynamicProto$DynamicInstant",
  )
}

///|
pub impl Eq for DynamicProto_DynamicInstant with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DynamicProto_DynamicInstant with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DynamicProto_DynamicInstant with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DynamicProto_DynamicInstant with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DynamicProto_DynamicInstant with Eq::{equal, not_equal}

///|
pub extend DynamicProto_DynamicInstant with Hash::{hash_combine, hash}

///|
pub extend DynamicProto_DynamicInstant with Show::{output, to_string}

///|
pub impl @debug.Debug for DynamicProto_DynamicInstant with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DynamicProto_DynamicInstant",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DynamicProto_DynamicInstant with @debug.Debug::{to_repr}

///|
pub(open) trait IsDynamicProto_DynamicInstant {
  fn as_dynamic_proto_dynamic_instant(Self) -> DynamicProto_DynamicInstant
}

///|
pub impl IsDynamicProto_DynamicInstant for DynamicProto_DynamicInstant with fn as_dynamic_proto_dynamic_instant(
  self,
) {
  self
}

///|
pub extend DynamicProto_DynamicInstant with IsDynamicProto_DynamicInstant::{
  as_dynamic_proto_dynamic_instant,
}

///|
pub impl IsDynamicProto_DynamicInstantOrBuilder for DynamicProto_DynamicInstant with fn as_dynamic_proto_dynamic_instant_or_builder(
  self,
) {
  DynamicProto_DynamicInstantOrBuilder::from_jobject(self.0)
}

///|
pub extend DynamicProto_DynamicInstant with IsDynamicProto_DynamicInstantOrBuilder::{
  as_dynamic_proto_dynamic_instant_or_builder,
}
