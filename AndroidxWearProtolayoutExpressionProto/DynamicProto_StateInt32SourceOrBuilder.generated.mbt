///|
/// java: androidx.wear.protolayout.expression.proto.DynamicProto$StateInt32SourceOrBuilder
/// shell: name only
pub struct DynamicProto_StateInt32SourceOrBuilder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DynamicProto_StateInt32SourceOrBuilder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DynamicProto_StateInt32SourceOrBuilder with fn from_jobject(
  obj,
) {
  DynamicProto_StateInt32SourceOrBuilder(obj)
}

///|
pub impl @JniRuntime.JavaObject for DynamicProto_StateInt32SourceOrBuilder with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/expression/proto/DynamicProto$StateInt32SourceOrBuilder",
  )
}

///|
pub impl Eq for DynamicProto_StateInt32SourceOrBuilder with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for DynamicProto_StateInt32SourceOrBuilder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DynamicProto_StateInt32SourceOrBuilder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DynamicProto_StateInt32SourceOrBuilder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DynamicProto_StateInt32SourceOrBuilder with Eq::{equal, not_equal}

///|
pub extend DynamicProto_StateInt32SourceOrBuilder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend DynamicProto_StateInt32SourceOrBuilder with Show::{output, to_string}

///|
pub impl @debug.Debug for DynamicProto_StateInt32SourceOrBuilder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "DynamicProto_StateInt32SourceOrBuilder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DynamicProto_StateInt32SourceOrBuilder with @debug.Debug::{to_repr}

///|
pub(open) trait IsDynamicProto_StateInt32SourceOrBuilder {
  fn as_dynamic_proto_state_int32source_or_builder(Self) -> DynamicProto_StateInt32SourceOrBuilder
}

///|
pub impl IsDynamicProto_StateInt32SourceOrBuilder for DynamicProto_StateInt32SourceOrBuilder with fn as_dynamic_proto_state_int32source_or_builder(
  self,
) {
  self
}

///|
pub extend DynamicProto_StateInt32SourceOrBuilder with IsDynamicProto_StateInt32SourceOrBuilder::{
  as_dynamic_proto_state_int32source_or_builder,
}
