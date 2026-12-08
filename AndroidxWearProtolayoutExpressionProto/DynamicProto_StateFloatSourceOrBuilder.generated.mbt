///|
/// java: androidx.wear.protolayout.expression.proto.DynamicProto$StateFloatSourceOrBuilder
/// shell: name only
pub struct DynamicProto_StateFloatSourceOrBuilder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DynamicProto_StateFloatSourceOrBuilder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DynamicProto_StateFloatSourceOrBuilder with fn from_jobject(
  obj,
) {
  DynamicProto_StateFloatSourceOrBuilder(obj)
}

///|
pub impl @JniRuntime.JavaObject for DynamicProto_StateFloatSourceOrBuilder with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/expression/proto/DynamicProto$StateFloatSourceOrBuilder",
  )
}

///|
pub impl Eq for DynamicProto_StateFloatSourceOrBuilder with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for DynamicProto_StateFloatSourceOrBuilder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DynamicProto_StateFloatSourceOrBuilder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DynamicProto_StateFloatSourceOrBuilder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DynamicProto_StateFloatSourceOrBuilder with Eq::{equal, not_equal}

///|
pub extend DynamicProto_StateFloatSourceOrBuilder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend DynamicProto_StateFloatSourceOrBuilder with Show::{output, to_string}

///|
pub impl @debug.Debug for DynamicProto_StateFloatSourceOrBuilder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "DynamicProto_StateFloatSourceOrBuilder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DynamicProto_StateFloatSourceOrBuilder with @debug.Debug::{to_repr}

///|
pub(open) trait IsDynamicProto_StateFloatSourceOrBuilder {
  fn as_dynamic_proto_state_float_source_or_builder(Self) -> DynamicProto_StateFloatSourceOrBuilder
}

///|
pub impl IsDynamicProto_StateFloatSourceOrBuilder for DynamicProto_StateFloatSourceOrBuilder with fn as_dynamic_proto_state_float_source_or_builder(
  self,
) {
  self
}

///|
pub extend DynamicProto_StateFloatSourceOrBuilder with IsDynamicProto_StateFloatSourceOrBuilder::{
  as_dynamic_proto_state_float_source_or_builder,
}
