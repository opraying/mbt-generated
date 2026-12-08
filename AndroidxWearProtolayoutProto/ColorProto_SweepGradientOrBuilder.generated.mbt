///|
/// java: androidx.wear.protolayout.proto.ColorProto$SweepGradientOrBuilder
/// shell: name only
pub struct ColorProto_SweepGradientOrBuilder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ColorProto_SweepGradientOrBuilder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ColorProto_SweepGradientOrBuilder with fn from_jobject(
  obj,
) {
  ColorProto_SweepGradientOrBuilder(obj)
}

///|
pub impl @JniRuntime.JavaObject for ColorProto_SweepGradientOrBuilder with fn static_class_name() {
  Some(b"androidx/wear/protolayout/proto/ColorProto$SweepGradientOrBuilder")
}

///|
pub impl Eq for ColorProto_SweepGradientOrBuilder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ColorProto_SweepGradientOrBuilder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ColorProto_SweepGradientOrBuilder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ColorProto_SweepGradientOrBuilder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ColorProto_SweepGradientOrBuilder with Eq::{equal, not_equal}

///|
pub extend ColorProto_SweepGradientOrBuilder with Hash::{hash_combine, hash}

///|
pub extend ColorProto_SweepGradientOrBuilder with Show::{output, to_string}

///|
pub impl @debug.Debug for ColorProto_SweepGradientOrBuilder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ColorProto_SweepGradientOrBuilder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ColorProto_SweepGradientOrBuilder with @debug.Debug::{to_repr}

///|
pub(open) trait IsColorProto_SweepGradientOrBuilder {
  fn as_color_proto_sweep_gradient_or_builder(Self) -> ColorProto_SweepGradientOrBuilder
}

///|
pub impl IsColorProto_SweepGradientOrBuilder for ColorProto_SweepGradientOrBuilder with fn as_color_proto_sweep_gradient_or_builder(
  self,
) {
  self
}

///|
pub extend ColorProto_SweepGradientOrBuilder with IsColorProto_SweepGradientOrBuilder::{
  as_color_proto_sweep_gradient_or_builder,
}
