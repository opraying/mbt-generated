///|
/// java: androidx.wear.protolayout.expression.proto.DynamicDataProto$DynamicDataValueOrBuilder
/// shell: name only
pub struct DynamicDataProto_DynamicDataValueOrBuilder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DynamicDataProto_DynamicDataValueOrBuilder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DynamicDataProto_DynamicDataValueOrBuilder with fn from_jobject(
  obj,
) {
  DynamicDataProto_DynamicDataValueOrBuilder(obj)
}

///|
pub impl @JniRuntime.JavaObject for DynamicDataProto_DynamicDataValueOrBuilder with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/expression/proto/DynamicDataProto$DynamicDataValueOrBuilder",
  )
}

///|
pub impl Eq for DynamicDataProto_DynamicDataValueOrBuilder with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for DynamicDataProto_DynamicDataValueOrBuilder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DynamicDataProto_DynamicDataValueOrBuilder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DynamicDataProto_DynamicDataValueOrBuilder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DynamicDataProto_DynamicDataValueOrBuilder with Eq::{
  equal,
  not_equal,
}

///|
pub extend DynamicDataProto_DynamicDataValueOrBuilder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend DynamicDataProto_DynamicDataValueOrBuilder with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for DynamicDataProto_DynamicDataValueOrBuilder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "DynamicDataProto_DynamicDataValueOrBuilder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DynamicDataProto_DynamicDataValueOrBuilder with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsDynamicDataProto_DynamicDataValueOrBuilder {
  fn as_dynamic_data_proto_dynamic_data_value_or_builder(Self) -> DynamicDataProto_DynamicDataValueOrBuilder
}

///|
pub impl IsDynamicDataProto_DynamicDataValueOrBuilder for DynamicDataProto_DynamicDataValueOrBuilder with fn as_dynamic_data_proto_dynamic_data_value_or_builder(
  self,
) {
  self
}

///|
pub extend DynamicDataProto_DynamicDataValueOrBuilder with IsDynamicDataProto_DynamicDataValueOrBuilder::{
  as_dynamic_data_proto_dynamic_data_value_or_builder,
}
