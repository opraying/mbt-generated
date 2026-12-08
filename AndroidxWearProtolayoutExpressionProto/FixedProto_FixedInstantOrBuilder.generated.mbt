///|
/// java: androidx.wear.protolayout.expression.proto.FixedProto$FixedInstantOrBuilder
/// shell: name only
pub struct FixedProto_FixedInstantOrBuilder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for FixedProto_FixedInstantOrBuilder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for FixedProto_FixedInstantOrBuilder with fn from_jobject(
  obj,
) {
  FixedProto_FixedInstantOrBuilder(obj)
}

///|
pub impl @JniRuntime.JavaObject for FixedProto_FixedInstantOrBuilder with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/expression/proto/FixedProto$FixedInstantOrBuilder",
  )
}

///|
pub impl Eq for FixedProto_FixedInstantOrBuilder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for FixedProto_FixedInstantOrBuilder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for FixedProto_FixedInstantOrBuilder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend FixedProto_FixedInstantOrBuilder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend FixedProto_FixedInstantOrBuilder with Eq::{equal, not_equal}

///|
pub extend FixedProto_FixedInstantOrBuilder with Hash::{hash_combine, hash}

///|
pub extend FixedProto_FixedInstantOrBuilder with Show::{output, to_string}

///|
pub impl @debug.Debug for FixedProto_FixedInstantOrBuilder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "FixedProto_FixedInstantOrBuilder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend FixedProto_FixedInstantOrBuilder with @debug.Debug::{to_repr}

///|
pub(open) trait IsFixedProto_FixedInstantOrBuilder {
  fn as_fixed_proto_fixed_instant_or_builder(Self) -> FixedProto_FixedInstantOrBuilder
}

///|
pub impl IsFixedProto_FixedInstantOrBuilder for FixedProto_FixedInstantOrBuilder with fn as_fixed_proto_fixed_instant_or_builder(
  self,
) {
  self
}

///|
pub extend FixedProto_FixedInstantOrBuilder with IsFixedProto_FixedInstantOrBuilder::{
  as_fixed_proto_fixed_instant_or_builder,
}
