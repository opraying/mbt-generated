///|
/// java: androidx.wear.protolayout.expression.proto.DynamicProto$GetZonedDateTimePartOpOrBuilder
/// shell: name only
pub struct DynamicProto_GetZonedDateTimePartOpOrBuilder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DynamicProto_GetZonedDateTimePartOpOrBuilder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DynamicProto_GetZonedDateTimePartOpOrBuilder with fn from_jobject(
  obj,
) {
  DynamicProto_GetZonedDateTimePartOpOrBuilder(obj)
}

///|
pub impl @JniRuntime.JavaObject for DynamicProto_GetZonedDateTimePartOpOrBuilder with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/expression/proto/DynamicProto$GetZonedDateTimePartOpOrBuilder",
  )
}

///|
pub impl Eq for DynamicProto_GetZonedDateTimePartOpOrBuilder with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for DynamicProto_GetZonedDateTimePartOpOrBuilder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DynamicProto_GetZonedDateTimePartOpOrBuilder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DynamicProto_GetZonedDateTimePartOpOrBuilder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DynamicProto_GetZonedDateTimePartOpOrBuilder with Eq::{
  equal,
  not_equal,
}

///|
pub extend DynamicProto_GetZonedDateTimePartOpOrBuilder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend DynamicProto_GetZonedDateTimePartOpOrBuilder with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for DynamicProto_GetZonedDateTimePartOpOrBuilder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "DynamicProto_GetZonedDateTimePartOpOrBuilder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DynamicProto_GetZonedDateTimePartOpOrBuilder with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsDynamicProto_GetZonedDateTimePartOpOrBuilder {
  fn as_dynamic_proto_get_zoned_date_time_part_op_or_builder(Self) -> DynamicProto_GetZonedDateTimePartOpOrBuilder
}

///|
pub impl IsDynamicProto_GetZonedDateTimePartOpOrBuilder for DynamicProto_GetZonedDateTimePartOpOrBuilder with fn as_dynamic_proto_get_zoned_date_time_part_op_or_builder(
  self,
) {
  self
}

///|
pub extend DynamicProto_GetZonedDateTimePartOpOrBuilder with IsDynamicProto_GetZonedDateTimePartOpOrBuilder::{
  as_dynamic_proto_get_zoned_date_time_part_op_or_builder,
}
