/// java: androidx.wear.protolayout.expression.proto.DynamicProto$LogicalBoolOpOrBuilder
/// shell: name only
pub struct DynamicProto_LogicalBoolOpOrBuilder(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for DynamicProto_LogicalBoolOpOrBuilder with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for DynamicProto_LogicalBoolOpOrBuilder with from_jobject(obj) {
  DynamicProto_LogicalBoolOpOrBuilder(obj)
}

pub impl @JniRuntime.JavaObject for DynamicProto_LogicalBoolOpOrBuilder with static_class_name() {
  Some(b"androidx/wear/protolayout/expression/proto/DynamicProto$LogicalBoolOpOrBuilder")
}

pub impl Eq for DynamicProto_LogicalBoolOpOrBuilder with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for DynamicProto_LogicalBoolOpOrBuilder with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for DynamicProto_LogicalBoolOpOrBuilder with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend DynamicProto_LogicalBoolOpOrBuilder with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend DynamicProto_LogicalBoolOpOrBuilder with Eq::{equal, not_equal}

pub extend DynamicProto_LogicalBoolOpOrBuilder with Hash::{hash_combine, hash}

pub extend DynamicProto_LogicalBoolOpOrBuilder with Show::{output, to_string}

pub impl @debug.Debug for DynamicProto_LogicalBoolOpOrBuilder with to_repr(self) {
  @debug.Repr::opaque_("DynamicProto_LogicalBoolOpOrBuilder", @debug.Repr::literal(self.0.to_string()))
}

pub extend DynamicProto_LogicalBoolOpOrBuilder with @debug.Debug::{to_repr}

pub(open) trait IsDynamicProto_LogicalBoolOpOrBuilder {
  as_dynamic_proto_logical_bool_op_or_builder(Self) -> DynamicProto_LogicalBoolOpOrBuilder
}

pub impl IsDynamicProto_LogicalBoolOpOrBuilder for DynamicProto_LogicalBoolOpOrBuilder with as_dynamic_proto_logical_bool_op_or_builder(self) {
  self
}

pub extend DynamicProto_LogicalBoolOpOrBuilder with IsDynamicProto_LogicalBoolOpOrBuilder::{as_dynamic_proto_logical_bool_op_or_builder}

