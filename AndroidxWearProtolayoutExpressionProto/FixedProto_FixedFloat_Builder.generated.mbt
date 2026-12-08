///|
/// java: androidx.wear.protolayout.expression.proto.FixedProto$FixedFloat$Builder
/// shell: name only
pub struct FixedProto_FixedFloat_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for FixedProto_FixedFloat_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for FixedProto_FixedFloat_Builder with fn from_jobject(
  obj,
) {
  FixedProto_FixedFloat_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for FixedProto_FixedFloat_Builder with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/expression/proto/FixedProto$FixedFloat$Builder",
  )
}

///|
pub impl Eq for FixedProto_FixedFloat_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for FixedProto_FixedFloat_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for FixedProto_FixedFloat_Builder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend FixedProto_FixedFloat_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend FixedProto_FixedFloat_Builder with Eq::{equal, not_equal}

///|
pub extend FixedProto_FixedFloat_Builder with Hash::{hash_combine, hash}

///|
pub extend FixedProto_FixedFloat_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for FixedProto_FixedFloat_Builder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "FixedProto_FixedFloat_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend FixedProto_FixedFloat_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsFixedProto_FixedFloat_Builder {
  fn as_fixed_proto_fixed_float_builder(Self) -> FixedProto_FixedFloat_Builder
}

///|
pub impl IsFixedProto_FixedFloat_Builder for FixedProto_FixedFloat_Builder with fn as_fixed_proto_fixed_float_builder(
  self,
) {
  self
}

///|
pub extend FixedProto_FixedFloat_Builder with IsFixedProto_FixedFloat_Builder::{
  as_fixed_proto_fixed_float_builder,
}

///|
pub impl IsFixedProto_FixedFloatOrBuilder for FixedProto_FixedFloat_Builder with fn as_fixed_proto_fixed_float_or_builder(
  self,
) {
  FixedProto_FixedFloatOrBuilder::from_jobject(self.0)
}

///|
pub extend FixedProto_FixedFloat_Builder with IsFixedProto_FixedFloatOrBuilder::{
  as_fixed_proto_fixed_float_or_builder,
}
