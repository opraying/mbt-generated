/// java: androidx.wear.protolayout.expression.proto.DynamicProto$Int32FormatOpOrBuilder
/// shell: name only
pub struct DynamicProto_Int32FormatOpOrBuilder(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for DynamicProto_Int32FormatOpOrBuilder with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for DynamicProto_Int32FormatOpOrBuilder with from_jobject(obj) {
  DynamicProto_Int32FormatOpOrBuilder(obj)
}

pub impl @JniRuntime.JavaObject for DynamicProto_Int32FormatOpOrBuilder with static_class_name() {
  Some(b"androidx/wear/protolayout/expression/proto/DynamicProto$Int32FormatOpOrBuilder")
}

pub impl Eq for DynamicProto_Int32FormatOpOrBuilder with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for DynamicProto_Int32FormatOpOrBuilder with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for DynamicProto_Int32FormatOpOrBuilder with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend DynamicProto_Int32FormatOpOrBuilder with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend DynamicProto_Int32FormatOpOrBuilder with Eq::{equal, not_equal}

pub extend DynamicProto_Int32FormatOpOrBuilder with Hash::{hash_combine, hash}

pub extend DynamicProto_Int32FormatOpOrBuilder with Show::{output, to_string}

pub impl @debug.Debug for DynamicProto_Int32FormatOpOrBuilder with to_repr(self) {
  @debug.Repr::opaque_("DynamicProto_Int32FormatOpOrBuilder", @debug.Repr::literal(self.0.to_string()))
}

pub extend DynamicProto_Int32FormatOpOrBuilder with @debug.Debug::{to_repr}

pub(open) trait IsDynamicProto_Int32FormatOpOrBuilder {
  as_dynamic_proto_int32format_op_or_builder(Self) -> DynamicProto_Int32FormatOpOrBuilder
}

pub impl IsDynamicProto_Int32FormatOpOrBuilder for DynamicProto_Int32FormatOpOrBuilder with as_dynamic_proto_int32format_op_or_builder(self) {
  self
}

pub extend DynamicProto_Int32FormatOpOrBuilder with IsDynamicProto_Int32FormatOpOrBuilder::{as_dynamic_proto_int32format_op_or_builder}

