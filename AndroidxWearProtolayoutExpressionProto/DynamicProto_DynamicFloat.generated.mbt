/// java: androidx.wear.protolayout.expression.proto.DynamicProto$DynamicFloat
/// shell: name only
pub struct DynamicProto_DynamicFloat(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for DynamicProto_DynamicFloat with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for DynamicProto_DynamicFloat with from_jobject(obj) {
  DynamicProto_DynamicFloat(obj)
}

pub impl @JniRuntime.JavaObject for DynamicProto_DynamicFloat with static_class_name() {
  Some(b"androidx/wear/protolayout/expression/proto/DynamicProto$DynamicFloat")
}

pub impl Eq for DynamicProto_DynamicFloat with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for DynamicProto_DynamicFloat with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for DynamicProto_DynamicFloat with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend DynamicProto_DynamicFloat with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend DynamicProto_DynamicFloat with Eq::{equal, not_equal}

pub extend DynamicProto_DynamicFloat with Hash::{hash_combine, hash}

pub extend DynamicProto_DynamicFloat with Show::{output, to_string}

pub impl @debug.Debug for DynamicProto_DynamicFloat with to_repr(self) {
  @debug.Repr::opaque_("DynamicProto_DynamicFloat", @debug.Repr::literal(self.0.to_string()))
}

pub extend DynamicProto_DynamicFloat with @debug.Debug::{to_repr}

pub(open) trait IsDynamicProto_DynamicFloat {
  as_dynamic_proto_dynamic_float(Self) -> DynamicProto_DynamicFloat
}

pub impl IsDynamicProto_DynamicFloat for DynamicProto_DynamicFloat with as_dynamic_proto_dynamic_float(self) {
  self
}

pub extend DynamicProto_DynamicFloat with IsDynamicProto_DynamicFloat::{as_dynamic_proto_dynamic_float}

pub impl IsDynamicProto_DynamicFloatOrBuilder for DynamicProto_DynamicFloat with as_dynamic_proto_dynamic_float_or_builder(self) {
  DynamicProto_DynamicFloatOrBuilder::from_jobject(self.0)
}

pub extend DynamicProto_DynamicFloat with IsDynamicProto_DynamicFloatOrBuilder::{as_dynamic_proto_dynamic_float_or_builder}

