///|
/// java: androidx.wear.protolayout.expression.proto.DynamicProto$GetDurationPartOpOrBuilder
/// shell: name only
pub struct DynamicProto_GetDurationPartOpOrBuilder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DynamicProto_GetDurationPartOpOrBuilder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DynamicProto_GetDurationPartOpOrBuilder with fn from_jobject(
  obj,
) {
  DynamicProto_GetDurationPartOpOrBuilder(obj)
}

///|
pub impl @JniRuntime.JavaObject for DynamicProto_GetDurationPartOpOrBuilder with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/expression/proto/DynamicProto$GetDurationPartOpOrBuilder",
  )
}

///|
pub impl Eq for DynamicProto_GetDurationPartOpOrBuilder with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for DynamicProto_GetDurationPartOpOrBuilder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DynamicProto_GetDurationPartOpOrBuilder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DynamicProto_GetDurationPartOpOrBuilder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DynamicProto_GetDurationPartOpOrBuilder with Eq::{equal, not_equal}

///|
pub extend DynamicProto_GetDurationPartOpOrBuilder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend DynamicProto_GetDurationPartOpOrBuilder with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for DynamicProto_GetDurationPartOpOrBuilder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "DynamicProto_GetDurationPartOpOrBuilder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DynamicProto_GetDurationPartOpOrBuilder with @debug.Debug::{to_repr}

///|
pub(open) trait IsDynamicProto_GetDurationPartOpOrBuilder {
  fn as_dynamic_proto_get_duration_part_op_or_builder(Self) -> DynamicProto_GetDurationPartOpOrBuilder
}

///|
pub impl IsDynamicProto_GetDurationPartOpOrBuilder for DynamicProto_GetDurationPartOpOrBuilder with fn as_dynamic_proto_get_duration_part_op_or_builder(
  self,
) {
  self
}

///|
pub extend DynamicProto_GetDurationPartOpOrBuilder with IsDynamicProto_GetDurationPartOpOrBuilder::{
  as_dynamic_proto_get_duration_part_op_or_builder,
}
