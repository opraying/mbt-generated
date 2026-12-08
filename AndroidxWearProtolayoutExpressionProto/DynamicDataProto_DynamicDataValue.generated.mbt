///|
/// java: androidx.wear.protolayout.expression.proto.DynamicDataProto$DynamicDataValue
/// shell: name only
pub struct DynamicDataProto_DynamicDataValue(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DynamicDataProto_DynamicDataValue with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DynamicDataProto_DynamicDataValue with fn from_jobject(
  obj,
) {
  DynamicDataProto_DynamicDataValue(obj)
}

///|
pub impl @JniRuntime.JavaObject for DynamicDataProto_DynamicDataValue with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/expression/proto/DynamicDataProto$DynamicDataValue",
  )
}

///|
pub impl Eq for DynamicDataProto_DynamicDataValue with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DynamicDataProto_DynamicDataValue with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DynamicDataProto_DynamicDataValue with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DynamicDataProto_DynamicDataValue with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DynamicDataProto_DynamicDataValue with Eq::{equal, not_equal}

///|
pub extend DynamicDataProto_DynamicDataValue with Hash::{hash_combine, hash}

///|
pub extend DynamicDataProto_DynamicDataValue with Show::{output, to_string}

///|
pub impl @debug.Debug for DynamicDataProto_DynamicDataValue with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "DynamicDataProto_DynamicDataValue",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DynamicDataProto_DynamicDataValue with @debug.Debug::{to_repr}

///|
pub(open) trait IsDynamicDataProto_DynamicDataValue {
  fn as_dynamic_data_proto_dynamic_data_value(Self) -> DynamicDataProto_DynamicDataValue
}

///|
pub impl IsDynamicDataProto_DynamicDataValue for DynamicDataProto_DynamicDataValue with fn as_dynamic_data_proto_dynamic_data_value(
  self,
) {
  self
}

///|
pub extend DynamicDataProto_DynamicDataValue with IsDynamicDataProto_DynamicDataValue::{
  as_dynamic_data_proto_dynamic_data_value,
}

///|
pub impl IsDynamicDataProto_DynamicDataValueOrBuilder for DynamicDataProto_DynamicDataValue with fn as_dynamic_data_proto_dynamic_data_value_or_builder(
  self,
) {
  DynamicDataProto_DynamicDataValueOrBuilder::from_jobject(self.0)
}

///|
pub extend DynamicDataProto_DynamicDataValue with IsDynamicDataProto_DynamicDataValueOrBuilder::{
  as_dynamic_data_proto_dynamic_data_value_or_builder,
}
