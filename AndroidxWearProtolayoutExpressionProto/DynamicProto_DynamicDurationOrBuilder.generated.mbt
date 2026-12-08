///|
/// java: androidx.wear.protolayout.expression.proto.DynamicProto$DynamicDurationOrBuilder
/// shell: name only
pub struct DynamicProto_DynamicDurationOrBuilder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DynamicProto_DynamicDurationOrBuilder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DynamicProto_DynamicDurationOrBuilder with fn from_jobject(
  obj,
) {
  DynamicProto_DynamicDurationOrBuilder(obj)
}

///|
pub impl @JniRuntime.JavaObject for DynamicProto_DynamicDurationOrBuilder with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/expression/proto/DynamicProto$DynamicDurationOrBuilder",
  )
}

///|
pub impl Eq for DynamicProto_DynamicDurationOrBuilder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DynamicProto_DynamicDurationOrBuilder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DynamicProto_DynamicDurationOrBuilder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DynamicProto_DynamicDurationOrBuilder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DynamicProto_DynamicDurationOrBuilder with Eq::{equal, not_equal}

///|
pub extend DynamicProto_DynamicDurationOrBuilder with Hash::{hash_combine, hash}

///|
pub extend DynamicProto_DynamicDurationOrBuilder with Show::{output, to_string}

///|
pub impl @debug.Debug for DynamicProto_DynamicDurationOrBuilder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "DynamicProto_DynamicDurationOrBuilder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DynamicProto_DynamicDurationOrBuilder with @debug.Debug::{to_repr}

///|
pub(open) trait IsDynamicProto_DynamicDurationOrBuilder {
  fn as_dynamic_proto_dynamic_duration_or_builder(Self) -> DynamicProto_DynamicDurationOrBuilder
}

///|
pub impl IsDynamicProto_DynamicDurationOrBuilder for DynamicProto_DynamicDurationOrBuilder with fn as_dynamic_proto_dynamic_duration_or_builder(
  self,
) {
  self
}

///|
pub extend DynamicProto_DynamicDurationOrBuilder with IsDynamicProto_DynamicDurationOrBuilder::{
  as_dynamic_proto_dynamic_duration_or_builder,
}
