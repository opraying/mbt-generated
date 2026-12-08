///|
/// java: androidx.wear.protolayout.expression.proto.FixedProto$FixedFloatOrBuilder
/// shell: name only
pub struct FixedProto_FixedFloatOrBuilder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for FixedProto_FixedFloatOrBuilder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for FixedProto_FixedFloatOrBuilder with fn from_jobject(
  obj,
) {
  FixedProto_FixedFloatOrBuilder(obj)
}

///|
pub impl @JniRuntime.JavaObject for FixedProto_FixedFloatOrBuilder with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/expression/proto/FixedProto$FixedFloatOrBuilder",
  )
}

///|
pub impl Eq for FixedProto_FixedFloatOrBuilder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for FixedProto_FixedFloatOrBuilder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for FixedProto_FixedFloatOrBuilder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend FixedProto_FixedFloatOrBuilder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend FixedProto_FixedFloatOrBuilder with Eq::{equal, not_equal}

///|
pub extend FixedProto_FixedFloatOrBuilder with Hash::{hash_combine, hash}

///|
pub extend FixedProto_FixedFloatOrBuilder with Show::{output, to_string}

///|
pub impl @debug.Debug for FixedProto_FixedFloatOrBuilder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "FixedProto_FixedFloatOrBuilder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend FixedProto_FixedFloatOrBuilder with @debug.Debug::{to_repr}

///|
pub(open) trait IsFixedProto_FixedFloatOrBuilder {
  fn as_fixed_proto_fixed_float_or_builder(Self) -> FixedProto_FixedFloatOrBuilder
}

///|
pub impl IsFixedProto_FixedFloatOrBuilder for FixedProto_FixedFloatOrBuilder with fn as_fixed_proto_fixed_float_or_builder(
  self,
) {
  self
}

///|
pub extend FixedProto_FixedFloatOrBuilder with IsFixedProto_FixedFloatOrBuilder::{
  as_fixed_proto_fixed_float_or_builder,
}
