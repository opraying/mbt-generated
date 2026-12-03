/// java: androidx.wear.protolayout.expression.proto.DynamicProto$ConditionalStringOp$Builder
/// shell: name only
pub struct DynamicProto_ConditionalStringOp_Builder(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for DynamicProto_ConditionalStringOp_Builder with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for DynamicProto_ConditionalStringOp_Builder with from_jobject(obj) {
  DynamicProto_ConditionalStringOp_Builder(obj)
}

pub impl @JniRuntime.JavaObject for DynamicProto_ConditionalStringOp_Builder with static_class_name() {
  Some(b"androidx/wear/protolayout/expression/proto/DynamicProto$ConditionalStringOp$Builder")
}

pub impl Eq for DynamicProto_ConditionalStringOp_Builder with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for DynamicProto_ConditionalStringOp_Builder with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for DynamicProto_ConditionalStringOp_Builder with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend DynamicProto_ConditionalStringOp_Builder with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend DynamicProto_ConditionalStringOp_Builder with Eq::{equal, not_equal}

pub extend DynamicProto_ConditionalStringOp_Builder with Hash::{hash_combine, hash}

pub extend DynamicProto_ConditionalStringOp_Builder with Show::{output, to_string}

pub impl @debug.Debug for DynamicProto_ConditionalStringOp_Builder with to_repr(self) {
  @debug.Repr::opaque_("DynamicProto_ConditionalStringOp_Builder", @debug.Repr::literal(self.0.to_string()))
}

pub extend DynamicProto_ConditionalStringOp_Builder with @debug.Debug::{to_repr}

pub(open) trait IsDynamicProto_ConditionalStringOp_Builder {
  as_dynamic_proto_conditional_string_op_builder(Self) -> DynamicProto_ConditionalStringOp_Builder
}

pub impl IsDynamicProto_ConditionalStringOp_Builder for DynamicProto_ConditionalStringOp_Builder with as_dynamic_proto_conditional_string_op_builder(self) {
  self
}

pub extend DynamicProto_ConditionalStringOp_Builder with IsDynamicProto_ConditionalStringOp_Builder::{as_dynamic_proto_conditional_string_op_builder}

pub impl IsDynamicProto_ConditionalStringOpOrBuilder for DynamicProto_ConditionalStringOp_Builder with as_dynamic_proto_conditional_string_op_or_builder(self) {
  DynamicProto_ConditionalStringOpOrBuilder::from_jobject(self.0)
}

pub extend DynamicProto_ConditionalStringOp_Builder with IsDynamicProto_ConditionalStringOpOrBuilder::{as_dynamic_proto_conditional_string_op_or_builder}

