///|
/// java: androidx.wear.protolayout.expression.proto.DynamicProto$DynamicZonedDateTimeOrBuilder
/// shell: name only
pub struct DynamicProto_DynamicZonedDateTimeOrBuilder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DynamicProto_DynamicZonedDateTimeOrBuilder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DynamicProto_DynamicZonedDateTimeOrBuilder with fn from_jobject(
  obj,
) {
  DynamicProto_DynamicZonedDateTimeOrBuilder(obj)
}

///|
pub impl @JniRuntime.JavaObject for DynamicProto_DynamicZonedDateTimeOrBuilder with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/expression/proto/DynamicProto$DynamicZonedDateTimeOrBuilder",
  )
}

///|
pub impl Eq for DynamicProto_DynamicZonedDateTimeOrBuilder with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for DynamicProto_DynamicZonedDateTimeOrBuilder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DynamicProto_DynamicZonedDateTimeOrBuilder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DynamicProto_DynamicZonedDateTimeOrBuilder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DynamicProto_DynamicZonedDateTimeOrBuilder with Eq::{
  equal,
  not_equal,
}

///|
pub extend DynamicProto_DynamicZonedDateTimeOrBuilder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend DynamicProto_DynamicZonedDateTimeOrBuilder with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for DynamicProto_DynamicZonedDateTimeOrBuilder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "DynamicProto_DynamicZonedDateTimeOrBuilder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DynamicProto_DynamicZonedDateTimeOrBuilder with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsDynamicProto_DynamicZonedDateTimeOrBuilder {
  fn as_dynamic_proto_dynamic_zoned_date_time_or_builder(Self) -> DynamicProto_DynamicZonedDateTimeOrBuilder
}

///|
pub impl IsDynamicProto_DynamicZonedDateTimeOrBuilder for DynamicProto_DynamicZonedDateTimeOrBuilder with fn as_dynamic_proto_dynamic_zoned_date_time_or_builder(
  self,
) {
  self
}

///|
pub extend DynamicProto_DynamicZonedDateTimeOrBuilder with IsDynamicProto_DynamicZonedDateTimeOrBuilder::{
  as_dynamic_proto_dynamic_zoned_date_time_or_builder,
}
