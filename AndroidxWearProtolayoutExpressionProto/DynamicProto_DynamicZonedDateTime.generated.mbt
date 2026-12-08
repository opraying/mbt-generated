///|
/// java: androidx.wear.protolayout.expression.proto.DynamicProto$DynamicZonedDateTime
/// shell: name only
pub struct DynamicProto_DynamicZonedDateTime(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DynamicProto_DynamicZonedDateTime with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DynamicProto_DynamicZonedDateTime with fn from_jobject(
  obj,
) {
  DynamicProto_DynamicZonedDateTime(obj)
}

///|
pub impl @JniRuntime.JavaObject for DynamicProto_DynamicZonedDateTime with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/expression/proto/DynamicProto$DynamicZonedDateTime",
  )
}

///|
pub impl Eq for DynamicProto_DynamicZonedDateTime with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DynamicProto_DynamicZonedDateTime with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DynamicProto_DynamicZonedDateTime with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DynamicProto_DynamicZonedDateTime with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DynamicProto_DynamicZonedDateTime with Eq::{equal, not_equal}

///|
pub extend DynamicProto_DynamicZonedDateTime with Hash::{hash_combine, hash}

///|
pub extend DynamicProto_DynamicZonedDateTime with Show::{output, to_string}

///|
pub impl @debug.Debug for DynamicProto_DynamicZonedDateTime with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "DynamicProto_DynamicZonedDateTime",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DynamicProto_DynamicZonedDateTime with @debug.Debug::{to_repr}

///|
pub(open) trait IsDynamicProto_DynamicZonedDateTime {
  fn as_dynamic_proto_dynamic_zoned_date_time(Self) -> DynamicProto_DynamicZonedDateTime
}

///|
pub impl IsDynamicProto_DynamicZonedDateTime for DynamicProto_DynamicZonedDateTime with fn as_dynamic_proto_dynamic_zoned_date_time(
  self,
) {
  self
}

///|
pub extend DynamicProto_DynamicZonedDateTime with IsDynamicProto_DynamicZonedDateTime::{
  as_dynamic_proto_dynamic_zoned_date_time,
}

///|
pub impl IsDynamicProto_DynamicZonedDateTimeOrBuilder for DynamicProto_DynamicZonedDateTime with fn as_dynamic_proto_dynamic_zoned_date_time_or_builder(
  self,
) {
  DynamicProto_DynamicZonedDateTimeOrBuilder::from_jobject(self.0)
}

///|
pub extend DynamicProto_DynamicZonedDateTime with IsDynamicProto_DynamicZonedDateTimeOrBuilder::{
  as_dynamic_proto_dynamic_zoned_date_time_or_builder,
}
