///|
/// java: androidx.wear.protolayout.expression.proto.DynamicProto$StateColorSourceOrBuilder
/// shell: name only
pub struct DynamicProto_StateColorSourceOrBuilder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DynamicProto_StateColorSourceOrBuilder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DynamicProto_StateColorSourceOrBuilder with fn from_jobject(
  obj,
) {
  DynamicProto_StateColorSourceOrBuilder(obj)
}

///|
pub impl @JniRuntime.JavaObject for DynamicProto_StateColorSourceOrBuilder with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/expression/proto/DynamicProto$StateColorSourceOrBuilder",
  )
}

///|
pub impl Eq for DynamicProto_StateColorSourceOrBuilder with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for DynamicProto_StateColorSourceOrBuilder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DynamicProto_StateColorSourceOrBuilder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DynamicProto_StateColorSourceOrBuilder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DynamicProto_StateColorSourceOrBuilder with Eq::{equal, not_equal}

///|
pub extend DynamicProto_StateColorSourceOrBuilder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend DynamicProto_StateColorSourceOrBuilder with Show::{output, to_string}

///|
pub impl @debug.Debug for DynamicProto_StateColorSourceOrBuilder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "DynamicProto_StateColorSourceOrBuilder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DynamicProto_StateColorSourceOrBuilder with @debug.Debug::{to_repr}

///|
pub(open) trait IsDynamicProto_StateColorSourceOrBuilder {
  fn as_dynamic_proto_state_color_source_or_builder(Self) -> DynamicProto_StateColorSourceOrBuilder
}

///|
pub impl IsDynamicProto_StateColorSourceOrBuilder for DynamicProto_StateColorSourceOrBuilder with fn as_dynamic_proto_state_color_source_or_builder(
  self,
) {
  self
}

///|
pub extend DynamicProto_StateColorSourceOrBuilder with IsDynamicProto_StateColorSourceOrBuilder::{
  as_dynamic_proto_state_color_source_or_builder,
}
