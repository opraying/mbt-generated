///|
/// java: androidx.wear.protolayout.expression.proto.DynamicProto$InstantToZonedDateTimeOp$Builder
/// shell: name only
pub struct DynamicProto_InstantToZonedDateTimeOp_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DynamicProto_InstantToZonedDateTimeOp_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DynamicProto_InstantToZonedDateTimeOp_Builder with fn from_jobject(
  obj,
) {
  DynamicProto_InstantToZonedDateTimeOp_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for DynamicProto_InstantToZonedDateTimeOp_Builder with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/expression/proto/DynamicProto$InstantToZonedDateTimeOp$Builder",
  )
}

///|
pub impl Eq for DynamicProto_InstantToZonedDateTimeOp_Builder with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for DynamicProto_InstantToZonedDateTimeOp_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DynamicProto_InstantToZonedDateTimeOp_Builder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DynamicProto_InstantToZonedDateTimeOp_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DynamicProto_InstantToZonedDateTimeOp_Builder with Eq::{
  equal,
  not_equal,
}

///|
pub extend DynamicProto_InstantToZonedDateTimeOp_Builder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend DynamicProto_InstantToZonedDateTimeOp_Builder with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for DynamicProto_InstantToZonedDateTimeOp_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "DynamicProto_InstantToZonedDateTimeOp_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DynamicProto_InstantToZonedDateTimeOp_Builder with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsDynamicProto_InstantToZonedDateTimeOp_Builder {
  fn as_dynamic_proto_instant_to_zoned_date_time_op_builder(Self) -> DynamicProto_InstantToZonedDateTimeOp_Builder
}

///|
pub impl IsDynamicProto_InstantToZonedDateTimeOp_Builder for DynamicProto_InstantToZonedDateTimeOp_Builder with fn as_dynamic_proto_instant_to_zoned_date_time_op_builder(
  self,
) {
  self
}

///|
pub extend DynamicProto_InstantToZonedDateTimeOp_Builder with IsDynamicProto_InstantToZonedDateTimeOp_Builder::{
  as_dynamic_proto_instant_to_zoned_date_time_op_builder,
}

///|
pub impl IsDynamicProto_InstantToZonedDateTimeOpOrBuilder for DynamicProto_InstantToZonedDateTimeOp_Builder with fn as_dynamic_proto_instant_to_zoned_date_time_op_or_builder(
  self,
) {
  DynamicProto_InstantToZonedDateTimeOpOrBuilder::from_jobject(self.0)
}

///|
pub extend DynamicProto_InstantToZonedDateTimeOp_Builder with IsDynamicProto_InstantToZonedDateTimeOpOrBuilder::{
  as_dynamic_proto_instant_to_zoned_date_time_op_or_builder,
}
