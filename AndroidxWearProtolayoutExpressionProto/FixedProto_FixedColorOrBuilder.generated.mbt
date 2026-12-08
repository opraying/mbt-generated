///|
/// java: androidx.wear.protolayout.expression.proto.FixedProto$FixedColorOrBuilder
/// shell: name only
pub struct FixedProto_FixedColorOrBuilder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for FixedProto_FixedColorOrBuilder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for FixedProto_FixedColorOrBuilder with fn from_jobject(
  obj,
) {
  FixedProto_FixedColorOrBuilder(obj)
}

///|
pub impl @JniRuntime.JavaObject for FixedProto_FixedColorOrBuilder with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/expression/proto/FixedProto$FixedColorOrBuilder",
  )
}

///|
pub impl Eq for FixedProto_FixedColorOrBuilder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for FixedProto_FixedColorOrBuilder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for FixedProto_FixedColorOrBuilder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend FixedProto_FixedColorOrBuilder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend FixedProto_FixedColorOrBuilder with Eq::{equal, not_equal}

///|
pub extend FixedProto_FixedColorOrBuilder with Hash::{hash_combine, hash}

///|
pub extend FixedProto_FixedColorOrBuilder with Show::{output, to_string}

///|
pub impl @debug.Debug for FixedProto_FixedColorOrBuilder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "FixedProto_FixedColorOrBuilder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend FixedProto_FixedColorOrBuilder with @debug.Debug::{to_repr}

///|
pub(open) trait IsFixedProto_FixedColorOrBuilder {
  fn as_fixed_proto_fixed_color_or_builder(Self) -> FixedProto_FixedColorOrBuilder
}

///|
pub impl IsFixedProto_FixedColorOrBuilder for FixedProto_FixedColorOrBuilder with fn as_fixed_proto_fixed_color_or_builder(
  self,
) {
  self
}

///|
pub extend FixedProto_FixedColorOrBuilder with IsFixedProto_FixedColorOrBuilder::{
  as_fixed_proto_fixed_color_or_builder,
}
