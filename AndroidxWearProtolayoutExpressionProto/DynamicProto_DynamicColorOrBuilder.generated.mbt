///|
/// java: androidx.wear.protolayout.expression.proto.DynamicProto$DynamicColorOrBuilder
/// shell: name only
pub struct DynamicProto_DynamicColorOrBuilder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DynamicProto_DynamicColorOrBuilder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DynamicProto_DynamicColorOrBuilder with fn from_jobject(
  obj,
) {
  DynamicProto_DynamicColorOrBuilder(obj)
}

///|
pub impl @JniRuntime.JavaObject for DynamicProto_DynamicColorOrBuilder with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/expression/proto/DynamicProto$DynamicColorOrBuilder",
  )
}

///|
pub impl Eq for DynamicProto_DynamicColorOrBuilder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DynamicProto_DynamicColorOrBuilder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DynamicProto_DynamicColorOrBuilder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DynamicProto_DynamicColorOrBuilder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DynamicProto_DynamicColorOrBuilder with Eq::{equal, not_equal}

///|
pub extend DynamicProto_DynamicColorOrBuilder with Hash::{hash_combine, hash}

///|
pub extend DynamicProto_DynamicColorOrBuilder with Show::{output, to_string}

///|
pub impl @debug.Debug for DynamicProto_DynamicColorOrBuilder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "DynamicProto_DynamicColorOrBuilder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DynamicProto_DynamicColorOrBuilder with @debug.Debug::{to_repr}

///|
pub(open) trait IsDynamicProto_DynamicColorOrBuilder {
  fn as_dynamic_proto_dynamic_color_or_builder(Self) -> DynamicProto_DynamicColorOrBuilder
}

///|
pub impl IsDynamicProto_DynamicColorOrBuilder for DynamicProto_DynamicColorOrBuilder with fn as_dynamic_proto_dynamic_color_or_builder(
  self,
) {
  self
}

///|
pub extend DynamicProto_DynamicColorOrBuilder with IsDynamicProto_DynamicColorOrBuilder::{
  as_dynamic_proto_dynamic_color_or_builder,
}
