///|
/// java: androidx.wear.protolayout.expression.proto.FixedProto$FixedDurationOrBuilder
/// shell: name only
pub struct FixedProto_FixedDurationOrBuilder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for FixedProto_FixedDurationOrBuilder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for FixedProto_FixedDurationOrBuilder with fn from_jobject(
  obj,
) {
  FixedProto_FixedDurationOrBuilder(obj)
}

///|
pub impl @JniRuntime.JavaObject for FixedProto_FixedDurationOrBuilder with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/expression/proto/FixedProto$FixedDurationOrBuilder",
  )
}

///|
pub impl Eq for FixedProto_FixedDurationOrBuilder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for FixedProto_FixedDurationOrBuilder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for FixedProto_FixedDurationOrBuilder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend FixedProto_FixedDurationOrBuilder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend FixedProto_FixedDurationOrBuilder with Eq::{equal, not_equal}

///|
pub extend FixedProto_FixedDurationOrBuilder with Hash::{hash_combine, hash}

///|
pub extend FixedProto_FixedDurationOrBuilder with Show::{output, to_string}

///|
pub impl @debug.Debug for FixedProto_FixedDurationOrBuilder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "FixedProto_FixedDurationOrBuilder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend FixedProto_FixedDurationOrBuilder with @debug.Debug::{to_repr}

///|
pub(open) trait IsFixedProto_FixedDurationOrBuilder {
  fn as_fixed_proto_fixed_duration_or_builder(Self) -> FixedProto_FixedDurationOrBuilder
}

///|
pub impl IsFixedProto_FixedDurationOrBuilder for FixedProto_FixedDurationOrBuilder with fn as_fixed_proto_fixed_duration_or_builder(
  self,
) {
  self
}

///|
pub extend FixedProto_FixedDurationOrBuilder with IsFixedProto_FixedDurationOrBuilder::{
  as_fixed_proto_fixed_duration_or_builder,
}
