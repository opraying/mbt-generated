///|
/// java: androidx.wear.protolayout.expression.proto.DynamicProto$DynamicDuration
/// shell: name only
pub struct DynamicProto_DynamicDuration(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DynamicProto_DynamicDuration with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DynamicProto_DynamicDuration with fn from_jobject(
  obj,
) {
  DynamicProto_DynamicDuration(obj)
}

///|
pub impl @JniRuntime.JavaObject for DynamicProto_DynamicDuration with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/expression/proto/DynamicProto$DynamicDuration",
  )
}

///|
pub impl Eq for DynamicProto_DynamicDuration with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DynamicProto_DynamicDuration with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DynamicProto_DynamicDuration with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DynamicProto_DynamicDuration with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DynamicProto_DynamicDuration with Eq::{equal, not_equal}

///|
pub extend DynamicProto_DynamicDuration with Hash::{hash_combine, hash}

///|
pub extend DynamicProto_DynamicDuration with Show::{output, to_string}

///|
pub impl @debug.Debug for DynamicProto_DynamicDuration with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DynamicProto_DynamicDuration",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DynamicProto_DynamicDuration with @debug.Debug::{to_repr}

///|
pub(open) trait IsDynamicProto_DynamicDuration {
  fn as_dynamic_proto_dynamic_duration(Self) -> DynamicProto_DynamicDuration
}

///|
pub impl IsDynamicProto_DynamicDuration for DynamicProto_DynamicDuration with fn as_dynamic_proto_dynamic_duration(
  self,
) {
  self
}

///|
pub extend DynamicProto_DynamicDuration with IsDynamicProto_DynamicDuration::{
  as_dynamic_proto_dynamic_duration,
}

///|
pub impl IsDynamicProto_DynamicDurationOrBuilder for DynamicProto_DynamicDuration with fn as_dynamic_proto_dynamic_duration_or_builder(
  self,
) {
  DynamicProto_DynamicDurationOrBuilder::from_jobject(self.0)
}

///|
pub extend DynamicProto_DynamicDuration with IsDynamicProto_DynamicDurationOrBuilder::{
  as_dynamic_proto_dynamic_duration_or_builder,
}
