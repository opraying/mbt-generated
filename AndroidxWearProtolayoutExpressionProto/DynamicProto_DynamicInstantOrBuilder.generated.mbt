///|
/// java: androidx.wear.protolayout.expression.proto.DynamicProto$DynamicInstantOrBuilder
/// shell: name only
pub struct DynamicProto_DynamicInstantOrBuilder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DynamicProto_DynamicInstantOrBuilder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DynamicProto_DynamicInstantOrBuilder with fn from_jobject(
  obj,
) {
  DynamicProto_DynamicInstantOrBuilder(obj)
}

///|
pub impl @JniRuntime.JavaObject for DynamicProto_DynamicInstantOrBuilder with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/expression/proto/DynamicProto$DynamicInstantOrBuilder",
  )
}

///|
pub impl Eq for DynamicProto_DynamicInstantOrBuilder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DynamicProto_DynamicInstantOrBuilder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DynamicProto_DynamicInstantOrBuilder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DynamicProto_DynamicInstantOrBuilder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DynamicProto_DynamicInstantOrBuilder with Eq::{equal, not_equal}

///|
pub extend DynamicProto_DynamicInstantOrBuilder with Hash::{hash_combine, hash}

///|
pub extend DynamicProto_DynamicInstantOrBuilder with Show::{output, to_string}

///|
pub impl @debug.Debug for DynamicProto_DynamicInstantOrBuilder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "DynamicProto_DynamicInstantOrBuilder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DynamicProto_DynamicInstantOrBuilder with @debug.Debug::{to_repr}

///|
pub(open) trait IsDynamicProto_DynamicInstantOrBuilder {
  fn as_dynamic_proto_dynamic_instant_or_builder(Self) -> DynamicProto_DynamicInstantOrBuilder
}

///|
pub impl IsDynamicProto_DynamicInstantOrBuilder for DynamicProto_DynamicInstantOrBuilder with fn as_dynamic_proto_dynamic_instant_or_builder(
  self,
) {
  self
}

///|
pub extend DynamicProto_DynamicInstantOrBuilder with IsDynamicProto_DynamicInstantOrBuilder::{
  as_dynamic_proto_dynamic_instant_or_builder,
}
