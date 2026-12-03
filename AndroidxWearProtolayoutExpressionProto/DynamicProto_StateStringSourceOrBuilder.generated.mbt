/// java: androidx.wear.protolayout.expression.proto.DynamicProto$StateStringSourceOrBuilder
/// shell: name only
pub struct DynamicProto_StateStringSourceOrBuilder(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for DynamicProto_StateStringSourceOrBuilder with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for DynamicProto_StateStringSourceOrBuilder with from_jobject(obj) {
  DynamicProto_StateStringSourceOrBuilder(obj)
}

pub impl @JniRuntime.JavaObject for DynamicProto_StateStringSourceOrBuilder with static_class_name() {
  Some(b"androidx/wear/protolayout/expression/proto/DynamicProto$StateStringSourceOrBuilder")
}

pub impl Eq for DynamicProto_StateStringSourceOrBuilder with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for DynamicProto_StateStringSourceOrBuilder with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for DynamicProto_StateStringSourceOrBuilder with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend DynamicProto_StateStringSourceOrBuilder with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend DynamicProto_StateStringSourceOrBuilder with Eq::{equal, not_equal}

pub extend DynamicProto_StateStringSourceOrBuilder with Hash::{hash_combine, hash}

pub extend DynamicProto_StateStringSourceOrBuilder with Show::{output, to_string}

pub impl @debug.Debug for DynamicProto_StateStringSourceOrBuilder with to_repr(self) {
  @debug.Repr::opaque_("DynamicProto_StateStringSourceOrBuilder", @debug.Repr::literal(self.0.to_string()))
}

pub extend DynamicProto_StateStringSourceOrBuilder with @debug.Debug::{to_repr}

pub(open) trait IsDynamicProto_StateStringSourceOrBuilder {
  as_dynamic_proto_state_string_source_or_builder(Self) -> DynamicProto_StateStringSourceOrBuilder
}

pub impl IsDynamicProto_StateStringSourceOrBuilder for DynamicProto_StateStringSourceOrBuilder with as_dynamic_proto_state_string_source_or_builder(self) {
  self
}

pub extend DynamicProto_StateStringSourceOrBuilder with IsDynamicProto_StateStringSourceOrBuilder::{as_dynamic_proto_state_string_source_or_builder}

