///|
/// java: androidx.wear.protolayout.proto.ColorProto$ColorStopOrBuilder
/// shell: name only
pub struct ColorProto_ColorStopOrBuilder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ColorProto_ColorStopOrBuilder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ColorProto_ColorStopOrBuilder with fn from_jobject(
  obj,
) {
  ColorProto_ColorStopOrBuilder(obj)
}

///|
pub impl @JniRuntime.JavaObject for ColorProto_ColorStopOrBuilder with fn static_class_name() {
  Some(b"androidx/wear/protolayout/proto/ColorProto$ColorStopOrBuilder")
}

///|
pub impl Eq for ColorProto_ColorStopOrBuilder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ColorProto_ColorStopOrBuilder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ColorProto_ColorStopOrBuilder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ColorProto_ColorStopOrBuilder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ColorProto_ColorStopOrBuilder with Eq::{equal, not_equal}

///|
pub extend ColorProto_ColorStopOrBuilder with Hash::{hash_combine, hash}

///|
pub extend ColorProto_ColorStopOrBuilder with Show::{output, to_string}

///|
pub impl @debug.Debug for ColorProto_ColorStopOrBuilder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ColorProto_ColorStopOrBuilder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ColorProto_ColorStopOrBuilder with @debug.Debug::{to_repr}

///|
pub(open) trait IsColorProto_ColorStopOrBuilder {
  fn as_color_proto_color_stop_or_builder(Self) -> ColorProto_ColorStopOrBuilder
}

///|
pub impl IsColorProto_ColorStopOrBuilder for ColorProto_ColorStopOrBuilder with fn as_color_proto_color_stop_or_builder(
  self,
) {
  self
}

///|
pub extend ColorProto_ColorStopOrBuilder with IsColorProto_ColorStopOrBuilder::{
  as_color_proto_color_stop_or_builder,
}
