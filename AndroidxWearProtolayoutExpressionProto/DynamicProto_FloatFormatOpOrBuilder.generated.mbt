/// java: androidx.wear.protolayout.expression.proto.DynamicProto$FloatFormatOpOrBuilder
/// shell: name only
pub struct DynamicProto_FloatFormatOpOrBuilder(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for DynamicProto_FloatFormatOpOrBuilder with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for DynamicProto_FloatFormatOpOrBuilder with from_jobject(obj) {
  DynamicProto_FloatFormatOpOrBuilder(obj)
}

pub impl @JniRuntime.JavaObject for DynamicProto_FloatFormatOpOrBuilder with static_class_name() {
  Some(b"androidx/wear/protolayout/expression/proto/DynamicProto$FloatFormatOpOrBuilder")
}

pub impl Eq for DynamicProto_FloatFormatOpOrBuilder with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for DynamicProto_FloatFormatOpOrBuilder with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for DynamicProto_FloatFormatOpOrBuilder with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend DynamicProto_FloatFormatOpOrBuilder with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend DynamicProto_FloatFormatOpOrBuilder with Eq::{equal, not_equal}

pub extend DynamicProto_FloatFormatOpOrBuilder with Hash::{hash_combine, hash}

pub extend DynamicProto_FloatFormatOpOrBuilder with Show::{output, to_string}

pub impl @debug.Debug for DynamicProto_FloatFormatOpOrBuilder with to_repr(self) {
  @debug.Repr::opaque_("DynamicProto_FloatFormatOpOrBuilder", @debug.Repr::literal(self.0.to_string()))
}

pub extend DynamicProto_FloatFormatOpOrBuilder with @debug.Debug::{to_repr}

pub(open) trait IsDynamicProto_FloatFormatOpOrBuilder {
  as_dynamic_proto_float_format_op_or_builder(Self) -> DynamicProto_FloatFormatOpOrBuilder
}

pub impl IsDynamicProto_FloatFormatOpOrBuilder for DynamicProto_FloatFormatOpOrBuilder with as_dynamic_proto_float_format_op_or_builder(self) {
  self
}

pub extend DynamicProto_FloatFormatOpOrBuilder with IsDynamicProto_FloatFormatOpOrBuilder::{as_dynamic_proto_float_format_op_or_builder}

