///|
/// java: androidx.wear.protolayout.expression.proto.DynamicProto$InstantToZonedDateTimeOpOrBuilder
/// shell: name only
pub struct DynamicProto_InstantToZonedDateTimeOpOrBuilder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DynamicProto_InstantToZonedDateTimeOpOrBuilder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DynamicProto_InstantToZonedDateTimeOpOrBuilder with fn from_jobject(
  obj,
) {
  DynamicProto_InstantToZonedDateTimeOpOrBuilder(obj)
}

///|
pub impl @JniRuntime.JavaObject for DynamicProto_InstantToZonedDateTimeOpOrBuilder with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/expression/proto/DynamicProto$InstantToZonedDateTimeOpOrBuilder",
  )
}

///|
pub impl Eq for DynamicProto_InstantToZonedDateTimeOpOrBuilder with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for DynamicProto_InstantToZonedDateTimeOpOrBuilder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DynamicProto_InstantToZonedDateTimeOpOrBuilder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DynamicProto_InstantToZonedDateTimeOpOrBuilder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DynamicProto_InstantToZonedDateTimeOpOrBuilder with Eq::{
  equal,
  not_equal,
}

///|
pub extend DynamicProto_InstantToZonedDateTimeOpOrBuilder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend DynamicProto_InstantToZonedDateTimeOpOrBuilder with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for DynamicProto_InstantToZonedDateTimeOpOrBuilder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "DynamicProto_InstantToZonedDateTimeOpOrBuilder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DynamicProto_InstantToZonedDateTimeOpOrBuilder with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsDynamicProto_InstantToZonedDateTimeOpOrBuilder {
  fn as_dynamic_proto_instant_to_zoned_date_time_op_or_builder(Self) -> DynamicProto_InstantToZonedDateTimeOpOrBuilder
}

///|
pub impl IsDynamicProto_InstantToZonedDateTimeOpOrBuilder for DynamicProto_InstantToZonedDateTimeOpOrBuilder with fn as_dynamic_proto_instant_to_zoned_date_time_op_or_builder(
  self,
) {
  self
}

///|
pub extend DynamicProto_InstantToZonedDateTimeOpOrBuilder with IsDynamicProto_InstantToZonedDateTimeOpOrBuilder::{
  as_dynamic_proto_instant_to_zoned_date_time_op_or_builder,
}
