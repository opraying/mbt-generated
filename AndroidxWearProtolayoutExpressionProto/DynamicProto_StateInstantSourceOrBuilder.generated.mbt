/// java: androidx.wear.protolayout.expression.proto.DynamicProto$StateInstantSourceOrBuilder
/// shell: name only
pub struct DynamicProto_StateInstantSourceOrBuilder(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for DynamicProto_StateInstantSourceOrBuilder with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for DynamicProto_StateInstantSourceOrBuilder with from_jobject(obj) {
  DynamicProto_StateInstantSourceOrBuilder(obj)
}

pub impl @JniRuntime.JavaObject for DynamicProto_StateInstantSourceOrBuilder with static_class_name() {
  Some(b"androidx/wear/protolayout/expression/proto/DynamicProto$StateInstantSourceOrBuilder")
}

pub impl Eq for DynamicProto_StateInstantSourceOrBuilder with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for DynamicProto_StateInstantSourceOrBuilder with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for DynamicProto_StateInstantSourceOrBuilder with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend DynamicProto_StateInstantSourceOrBuilder with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend DynamicProto_StateInstantSourceOrBuilder with Eq::{equal, not_equal}

pub extend DynamicProto_StateInstantSourceOrBuilder with Hash::{hash_combine, hash}

pub extend DynamicProto_StateInstantSourceOrBuilder with Show::{output, to_string}

pub impl @debug.Debug for DynamicProto_StateInstantSourceOrBuilder with to_repr(self) {
  @debug.Repr::opaque_("DynamicProto_StateInstantSourceOrBuilder", @debug.Repr::literal(self.0.to_string()))
}

pub extend DynamicProto_StateInstantSourceOrBuilder with @debug.Debug::{to_repr}

pub(open) trait IsDynamicProto_StateInstantSourceOrBuilder {
  as_dynamic_proto_state_instant_source_or_builder(Self) -> DynamicProto_StateInstantSourceOrBuilder
}

pub impl IsDynamicProto_StateInstantSourceOrBuilder for DynamicProto_StateInstantSourceOrBuilder with as_dynamic_proto_state_instant_source_or_builder(self) {
  self
}

pub extend DynamicProto_StateInstantSourceOrBuilder with IsDynamicProto_StateInstantSourceOrBuilder::{as_dynamic_proto_state_instant_source_or_builder}

