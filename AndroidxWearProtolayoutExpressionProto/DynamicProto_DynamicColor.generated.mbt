/// java: androidx.wear.protolayout.expression.proto.DynamicProto$DynamicColor
/// shell: name only
pub struct DynamicProto_DynamicColor(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for DynamicProto_DynamicColor with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for DynamicProto_DynamicColor with from_jobject(obj) {
  DynamicProto_DynamicColor(obj)
}

pub impl @JniRuntime.JavaObject for DynamicProto_DynamicColor with static_class_name() {
  Some(b"androidx/wear/protolayout/expression/proto/DynamicProto$DynamicColor")
}

pub impl Eq for DynamicProto_DynamicColor with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for DynamicProto_DynamicColor with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for DynamicProto_DynamicColor with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend DynamicProto_DynamicColor with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend DynamicProto_DynamicColor with Eq::{equal, not_equal}

pub extend DynamicProto_DynamicColor with Hash::{hash_combine, hash}

pub extend DynamicProto_DynamicColor with Show::{output, to_string}

pub impl @debug.Debug for DynamicProto_DynamicColor with to_repr(self) {
  @debug.Repr::opaque_("DynamicProto_DynamicColor", @debug.Repr::literal(self.0.to_string()))
}

pub extend DynamicProto_DynamicColor with @debug.Debug::{to_repr}

pub(open) trait IsDynamicProto_DynamicColor {
  as_dynamic_proto_dynamic_color(Self) -> DynamicProto_DynamicColor
}

pub impl IsDynamicProto_DynamicColor for DynamicProto_DynamicColor with as_dynamic_proto_dynamic_color(self) {
  self
}

pub extend DynamicProto_DynamicColor with IsDynamicProto_DynamicColor::{as_dynamic_proto_dynamic_color}

pub impl IsDynamicProto_DynamicColorOrBuilder for DynamicProto_DynamicColor with as_dynamic_proto_dynamic_color_or_builder(self) {
  DynamicProto_DynamicColorOrBuilder::from_jobject(self.0)
}

pub extend DynamicProto_DynamicColor with IsDynamicProto_DynamicColorOrBuilder::{as_dynamic_proto_dynamic_color_or_builder}

