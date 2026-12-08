///|
/// java: androidx.wear.protolayout.expression.proto.DynamicProto$NotBoolOpOrBuilder
/// shell: name only
pub struct DynamicProto_NotBoolOpOrBuilder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DynamicProto_NotBoolOpOrBuilder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DynamicProto_NotBoolOpOrBuilder with fn from_jobject(
  obj,
) {
  DynamicProto_NotBoolOpOrBuilder(obj)
}

///|
pub impl @JniRuntime.JavaObject for DynamicProto_NotBoolOpOrBuilder with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/expression/proto/DynamicProto$NotBoolOpOrBuilder",
  )
}

///|
pub impl Eq for DynamicProto_NotBoolOpOrBuilder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DynamicProto_NotBoolOpOrBuilder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DynamicProto_NotBoolOpOrBuilder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DynamicProto_NotBoolOpOrBuilder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DynamicProto_NotBoolOpOrBuilder with Eq::{equal, not_equal}

///|
pub extend DynamicProto_NotBoolOpOrBuilder with Hash::{hash_combine, hash}

///|
pub extend DynamicProto_NotBoolOpOrBuilder with Show::{output, to_string}

///|
pub impl @debug.Debug for DynamicProto_NotBoolOpOrBuilder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DynamicProto_NotBoolOpOrBuilder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DynamicProto_NotBoolOpOrBuilder with @debug.Debug::{to_repr}

///|
pub(open) trait IsDynamicProto_NotBoolOpOrBuilder {
  fn as_dynamic_proto_not_bool_op_or_builder(Self) -> DynamicProto_NotBoolOpOrBuilder
}

///|
pub impl IsDynamicProto_NotBoolOpOrBuilder for DynamicProto_NotBoolOpOrBuilder with fn as_dynamic_proto_not_bool_op_or_builder(
  self,
) {
  self
}

///|
pub extend DynamicProto_NotBoolOpOrBuilder with IsDynamicProto_NotBoolOpOrBuilder::{
  as_dynamic_proto_not_bool_op_or_builder,
}
