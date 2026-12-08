///|
/// java: androidx.wear.protolayout.expression.proto.DynamicProto$BetweenDurationOrBuilder
/// shell: name only
pub struct DynamicProto_BetweenDurationOrBuilder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DynamicProto_BetweenDurationOrBuilder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DynamicProto_BetweenDurationOrBuilder with fn from_jobject(
  obj,
) {
  DynamicProto_BetweenDurationOrBuilder(obj)
}

///|
pub impl @JniRuntime.JavaObject for DynamicProto_BetweenDurationOrBuilder with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/expression/proto/DynamicProto$BetweenDurationOrBuilder",
  )
}

///|
pub impl Eq for DynamicProto_BetweenDurationOrBuilder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DynamicProto_BetweenDurationOrBuilder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DynamicProto_BetweenDurationOrBuilder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DynamicProto_BetweenDurationOrBuilder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DynamicProto_BetweenDurationOrBuilder with Eq::{equal, not_equal}

///|
pub extend DynamicProto_BetweenDurationOrBuilder with Hash::{hash_combine, hash}

///|
pub extend DynamicProto_BetweenDurationOrBuilder with Show::{output, to_string}

///|
pub impl @debug.Debug for DynamicProto_BetweenDurationOrBuilder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "DynamicProto_BetweenDurationOrBuilder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DynamicProto_BetweenDurationOrBuilder with @debug.Debug::{to_repr}

///|
pub(open) trait IsDynamicProto_BetweenDurationOrBuilder {
  fn as_dynamic_proto_between_duration_or_builder(Self) -> DynamicProto_BetweenDurationOrBuilder
}

///|
pub impl IsDynamicProto_BetweenDurationOrBuilder for DynamicProto_BetweenDurationOrBuilder with fn as_dynamic_proto_between_duration_or_builder(
  self,
) {
  self
}

///|
pub extend DynamicProto_BetweenDurationOrBuilder with IsDynamicProto_BetweenDurationOrBuilder::{
  as_dynamic_proto_between_duration_or_builder,
}
