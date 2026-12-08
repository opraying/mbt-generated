///|
/// java: androidx.wear.protolayout.proto.ColorProto$ColorPropOrBuilder
/// shell: name only
pub struct ColorProto_ColorPropOrBuilder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ColorProto_ColorPropOrBuilder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ColorProto_ColorPropOrBuilder with fn from_jobject(
  obj,
) {
  ColorProto_ColorPropOrBuilder(obj)
}

///|
pub impl @JniRuntime.JavaObject for ColorProto_ColorPropOrBuilder with fn static_class_name() {
  Some(b"androidx/wear/protolayout/proto/ColorProto$ColorPropOrBuilder")
}

///|
pub impl Eq for ColorProto_ColorPropOrBuilder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ColorProto_ColorPropOrBuilder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ColorProto_ColorPropOrBuilder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ColorProto_ColorPropOrBuilder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ColorProto_ColorPropOrBuilder with Eq::{equal, not_equal}

///|
pub extend ColorProto_ColorPropOrBuilder with Hash::{hash_combine, hash}

///|
pub extend ColorProto_ColorPropOrBuilder with Show::{output, to_string}

///|
pub impl @debug.Debug for ColorProto_ColorPropOrBuilder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ColorProto_ColorPropOrBuilder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ColorProto_ColorPropOrBuilder with @debug.Debug::{to_repr}

///|
pub(open) trait IsColorProto_ColorPropOrBuilder {
  fn as_color_proto_color_prop_or_builder(Self) -> ColorProto_ColorPropOrBuilder
}

///|
pub impl IsColorProto_ColorPropOrBuilder for ColorProto_ColorPropOrBuilder with fn as_color_proto_color_prop_or_builder(
  self,
) {
  self
}

///|
pub extend ColorProto_ColorPropOrBuilder with IsColorProto_ColorPropOrBuilder::{
  as_color_proto_color_prop_or_builder,
}
