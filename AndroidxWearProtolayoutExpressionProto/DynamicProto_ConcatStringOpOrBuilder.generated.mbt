///|
/// java: androidx.wear.protolayout.expression.proto.DynamicProto$ConcatStringOpOrBuilder
/// shell: name only
pub struct DynamicProto_ConcatStringOpOrBuilder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DynamicProto_ConcatStringOpOrBuilder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DynamicProto_ConcatStringOpOrBuilder with fn from_jobject(
  obj,
) {
  DynamicProto_ConcatStringOpOrBuilder(obj)
}

///|
pub impl @JniRuntime.JavaObject for DynamicProto_ConcatStringOpOrBuilder with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/expression/proto/DynamicProto$ConcatStringOpOrBuilder",
  )
}

///|
pub impl Eq for DynamicProto_ConcatStringOpOrBuilder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DynamicProto_ConcatStringOpOrBuilder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DynamicProto_ConcatStringOpOrBuilder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DynamicProto_ConcatStringOpOrBuilder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DynamicProto_ConcatStringOpOrBuilder with Eq::{equal, not_equal}

///|
pub extend DynamicProto_ConcatStringOpOrBuilder with Hash::{hash_combine, hash}

///|
pub extend DynamicProto_ConcatStringOpOrBuilder with Show::{output, to_string}

///|
pub impl @debug.Debug for DynamicProto_ConcatStringOpOrBuilder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "DynamicProto_ConcatStringOpOrBuilder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DynamicProto_ConcatStringOpOrBuilder with @debug.Debug::{to_repr}

///|
pub(open) trait IsDynamicProto_ConcatStringOpOrBuilder {
  fn as_dynamic_proto_concat_string_op_or_builder(Self) -> DynamicProto_ConcatStringOpOrBuilder
}

///|
pub impl IsDynamicProto_ConcatStringOpOrBuilder for DynamicProto_ConcatStringOpOrBuilder with fn as_dynamic_proto_concat_string_op_or_builder(
  self,
) {
  self
}

///|
pub extend DynamicProto_ConcatStringOpOrBuilder with IsDynamicProto_ConcatStringOpOrBuilder::{
  as_dynamic_proto_concat_string_op_or_builder,
}
