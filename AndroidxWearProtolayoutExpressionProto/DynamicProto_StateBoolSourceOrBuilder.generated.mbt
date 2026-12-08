///|
/// java: androidx.wear.protolayout.expression.proto.DynamicProto$StateBoolSourceOrBuilder
/// shell: name only
pub struct DynamicProto_StateBoolSourceOrBuilder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DynamicProto_StateBoolSourceOrBuilder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DynamicProto_StateBoolSourceOrBuilder with fn from_jobject(
  obj,
) {
  DynamicProto_StateBoolSourceOrBuilder(obj)
}

///|
pub impl @JniRuntime.JavaObject for DynamicProto_StateBoolSourceOrBuilder with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/expression/proto/DynamicProto$StateBoolSourceOrBuilder",
  )
}

///|
pub impl Eq for DynamicProto_StateBoolSourceOrBuilder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DynamicProto_StateBoolSourceOrBuilder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DynamicProto_StateBoolSourceOrBuilder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DynamicProto_StateBoolSourceOrBuilder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DynamicProto_StateBoolSourceOrBuilder with Eq::{equal, not_equal}

///|
pub extend DynamicProto_StateBoolSourceOrBuilder with Hash::{hash_combine, hash}

///|
pub extend DynamicProto_StateBoolSourceOrBuilder with Show::{output, to_string}

///|
pub impl @debug.Debug for DynamicProto_StateBoolSourceOrBuilder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "DynamicProto_StateBoolSourceOrBuilder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DynamicProto_StateBoolSourceOrBuilder with @debug.Debug::{to_repr}

///|
pub(open) trait IsDynamicProto_StateBoolSourceOrBuilder {
  fn as_dynamic_proto_state_bool_source_or_builder(Self) -> DynamicProto_StateBoolSourceOrBuilder
}

///|
pub impl IsDynamicProto_StateBoolSourceOrBuilder for DynamicProto_StateBoolSourceOrBuilder with fn as_dynamic_proto_state_bool_source_or_builder(
  self,
) {
  self
}

///|
pub extend DynamicProto_StateBoolSourceOrBuilder with IsDynamicProto_StateBoolSourceOrBuilder::{
  as_dynamic_proto_state_bool_source_or_builder,
}
