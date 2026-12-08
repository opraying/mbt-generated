///|
/// java: androidx.wear.protolayout.expression.proto.FixedProto$FixedDuration$Builder
/// shell: name only
pub struct FixedProto_FixedDuration_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for FixedProto_FixedDuration_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for FixedProto_FixedDuration_Builder with fn from_jobject(
  obj,
) {
  FixedProto_FixedDuration_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for FixedProto_FixedDuration_Builder with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/expression/proto/FixedProto$FixedDuration$Builder",
  )
}

///|
pub impl Eq for FixedProto_FixedDuration_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for FixedProto_FixedDuration_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for FixedProto_FixedDuration_Builder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend FixedProto_FixedDuration_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend FixedProto_FixedDuration_Builder with Eq::{equal, not_equal}

///|
pub extend FixedProto_FixedDuration_Builder with Hash::{hash_combine, hash}

///|
pub extend FixedProto_FixedDuration_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for FixedProto_FixedDuration_Builder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "FixedProto_FixedDuration_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend FixedProto_FixedDuration_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsFixedProto_FixedDuration_Builder {
  fn as_fixed_proto_fixed_duration_builder(Self) -> FixedProto_FixedDuration_Builder
}

///|
pub impl IsFixedProto_FixedDuration_Builder for FixedProto_FixedDuration_Builder with fn as_fixed_proto_fixed_duration_builder(
  self,
) {
  self
}

///|
pub extend FixedProto_FixedDuration_Builder with IsFixedProto_FixedDuration_Builder::{
  as_fixed_proto_fixed_duration_builder,
}

///|
pub impl IsFixedProto_FixedDurationOrBuilder for FixedProto_FixedDuration_Builder with fn as_fixed_proto_fixed_duration_or_builder(
  self,
) {
  FixedProto_FixedDurationOrBuilder::from_jobject(self.0)
}

///|
pub extend FixedProto_FixedDuration_Builder with IsFixedProto_FixedDurationOrBuilder::{
  as_fixed_proto_fixed_duration_or_builder,
}
