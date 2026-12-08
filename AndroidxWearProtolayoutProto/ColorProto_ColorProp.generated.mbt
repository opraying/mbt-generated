///|
/// java: androidx.wear.protolayout.proto.ColorProto$ColorProp
/// shell: name only
pub struct ColorProto_ColorProp(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ColorProto_ColorProp with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ColorProto_ColorProp with fn from_jobject(
  obj,
) {
  ColorProto_ColorProp(obj)
}

///|
pub impl @JniRuntime.JavaObject for ColorProto_ColorProp with fn static_class_name() {
  Some(b"androidx/wear/protolayout/proto/ColorProto$ColorProp")
}

///|
pub impl Eq for ColorProto_ColorProp with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ColorProto_ColorProp with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ColorProto_ColorProp with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ColorProto_ColorProp with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ColorProto_ColorProp with Eq::{equal, not_equal}

///|
pub extend ColorProto_ColorProp with Hash::{hash_combine, hash}

///|
pub extend ColorProto_ColorProp with Show::{output, to_string}

///|
pub impl @debug.Debug for ColorProto_ColorProp with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ColorProto_ColorProp",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ColorProto_ColorProp with @debug.Debug::{to_repr}

///|
pub(open) trait IsColorProto_ColorProp {
  fn as_color_proto_color_prop(Self) -> ColorProto_ColorProp
}

///|
pub impl IsColorProto_ColorProp for ColorProto_ColorProp with fn as_color_proto_color_prop(
  self,
) {
  self
}

///|
pub extend ColorProto_ColorProp with IsColorProto_ColorProp::{
  as_color_proto_color_prop,
}

///|
pub impl IsColorProto_ColorPropOrBuilder for ColorProto_ColorProp with fn as_color_proto_color_prop_or_builder(
  self,
) {
  ColorProto_ColorPropOrBuilder::from_jobject(self.0)
}

///|
pub extend ColorProto_ColorProp with IsColorProto_ColorPropOrBuilder::{
  as_color_proto_color_prop_or_builder,
}
