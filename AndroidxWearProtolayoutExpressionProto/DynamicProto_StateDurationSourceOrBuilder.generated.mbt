///|
/// java: androidx.wear.protolayout.expression.proto.DynamicProto$StateDurationSourceOrBuilder
/// shell: name only
pub struct DynamicProto_StateDurationSourceOrBuilder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DynamicProto_StateDurationSourceOrBuilder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DynamicProto_StateDurationSourceOrBuilder with fn from_jobject(
  obj,
) {
  DynamicProto_StateDurationSourceOrBuilder(obj)
}

///|
pub impl @JniRuntime.JavaObject for DynamicProto_StateDurationSourceOrBuilder with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/expression/proto/DynamicProto$StateDurationSourceOrBuilder",
  )
}

///|
pub impl Eq for DynamicProto_StateDurationSourceOrBuilder with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for DynamicProto_StateDurationSourceOrBuilder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DynamicProto_StateDurationSourceOrBuilder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DynamicProto_StateDurationSourceOrBuilder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DynamicProto_StateDurationSourceOrBuilder with Eq::{equal, not_equal}

///|
pub extend DynamicProto_StateDurationSourceOrBuilder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend DynamicProto_StateDurationSourceOrBuilder with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for DynamicProto_StateDurationSourceOrBuilder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "DynamicProto_StateDurationSourceOrBuilder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DynamicProto_StateDurationSourceOrBuilder with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsDynamicProto_StateDurationSourceOrBuilder {
  fn as_dynamic_proto_state_duration_source_or_builder(Self) -> DynamicProto_StateDurationSourceOrBuilder
}

///|
pub impl IsDynamicProto_StateDurationSourceOrBuilder for DynamicProto_StateDurationSourceOrBuilder with fn as_dynamic_proto_state_duration_source_or_builder(
  self,
) {
  self
}

///|
pub extend DynamicProto_StateDurationSourceOrBuilder with IsDynamicProto_StateDurationSourceOrBuilder::{
  as_dynamic_proto_state_duration_source_or_builder,
}
