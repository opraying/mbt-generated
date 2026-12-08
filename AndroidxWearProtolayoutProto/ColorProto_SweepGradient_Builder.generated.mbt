///|
/// java: androidx.wear.protolayout.proto.ColorProto$SweepGradient$Builder
/// shell: name only
pub struct ColorProto_SweepGradient_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ColorProto_SweepGradient_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ColorProto_SweepGradient_Builder with fn from_jobject(
  obj,
) {
  ColorProto_SweepGradient_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for ColorProto_SweepGradient_Builder with fn static_class_name() {
  Some(b"androidx/wear/protolayout/proto/ColorProto$SweepGradient$Builder")
}

///|
pub impl Eq for ColorProto_SweepGradient_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ColorProto_SweepGradient_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ColorProto_SweepGradient_Builder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ColorProto_SweepGradient_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ColorProto_SweepGradient_Builder with Eq::{equal, not_equal}

///|
pub extend ColorProto_SweepGradient_Builder with Hash::{hash_combine, hash}

///|
pub extend ColorProto_SweepGradient_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for ColorProto_SweepGradient_Builder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ColorProto_SweepGradient_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ColorProto_SweepGradient_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsColorProto_SweepGradient_Builder {
  fn as_color_proto_sweep_gradient_builder(Self) -> ColorProto_SweepGradient_Builder
}

///|
pub impl IsColorProto_SweepGradient_Builder for ColorProto_SweepGradient_Builder with fn as_color_proto_sweep_gradient_builder(
  self,
) {
  self
}

///|
pub extend ColorProto_SweepGradient_Builder with IsColorProto_SweepGradient_Builder::{
  as_color_proto_sweep_gradient_builder,
}

///|
pub impl IsColorProto_SweepGradientOrBuilder for ColorProto_SweepGradient_Builder with fn as_color_proto_sweep_gradient_or_builder(
  self,
) {
  ColorProto_SweepGradientOrBuilder::from_jobject(self.0)
}

///|
pub extend ColorProto_SweepGradient_Builder with IsColorProto_SweepGradientOrBuilder::{
  as_color_proto_sweep_gradient_or_builder,
}
