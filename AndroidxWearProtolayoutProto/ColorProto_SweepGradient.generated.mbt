///|
/// java: androidx.wear.protolayout.proto.ColorProto$SweepGradient
/// shell: name only
pub struct ColorProto_SweepGradient(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ColorProto_SweepGradient with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ColorProto_SweepGradient with fn from_jobject(
  obj,
) {
  ColorProto_SweepGradient(obj)
}

///|
pub impl @JniRuntime.JavaObject for ColorProto_SweepGradient with fn static_class_name() {
  Some(b"androidx/wear/protolayout/proto/ColorProto$SweepGradient")
}

///|
pub impl Eq for ColorProto_SweepGradient with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ColorProto_SweepGradient with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ColorProto_SweepGradient with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ColorProto_SweepGradient with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ColorProto_SweepGradient with Eq::{equal, not_equal}

///|
pub extend ColorProto_SweepGradient with Hash::{hash_combine, hash}

///|
pub extend ColorProto_SweepGradient with Show::{output, to_string}

///|
pub impl @debug.Debug for ColorProto_SweepGradient with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ColorProto_SweepGradient",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ColorProto_SweepGradient with @debug.Debug::{to_repr}

///|
pub(open) trait IsColorProto_SweepGradient {
  fn as_color_proto_sweep_gradient(Self) -> ColorProto_SweepGradient
}

///|
pub impl IsColorProto_SweepGradient for ColorProto_SweepGradient with fn as_color_proto_sweep_gradient(
  self,
) {
  self
}

///|
pub extend ColorProto_SweepGradient with IsColorProto_SweepGradient::{
  as_color_proto_sweep_gradient,
}

///|
pub impl IsColorProto_SweepGradientOrBuilder for ColorProto_SweepGradient with fn as_color_proto_sweep_gradient_or_builder(
  self,
) {
  ColorProto_SweepGradientOrBuilder::from_jobject(self.0)
}

///|
pub extend ColorProto_SweepGradient with IsColorProto_SweepGradientOrBuilder::{
  as_color_proto_sweep_gradient_or_builder,
}
