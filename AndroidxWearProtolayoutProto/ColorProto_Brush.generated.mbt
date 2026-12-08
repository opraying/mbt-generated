///|
/// java: androidx.wear.protolayout.proto.ColorProto$Brush
/// shell: name only
pub struct ColorProto_Brush(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ColorProto_Brush with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ColorProto_Brush with fn from_jobject(obj) {
  ColorProto_Brush(obj)
}

///|
pub impl @JniRuntime.JavaObject for ColorProto_Brush with fn static_class_name() {
  Some(b"androidx/wear/protolayout/proto/ColorProto$Brush")
}

///|
pub impl Eq for ColorProto_Brush with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ColorProto_Brush with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ColorProto_Brush with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ColorProto_Brush with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ColorProto_Brush with Eq::{equal, not_equal}

///|
pub extend ColorProto_Brush with Hash::{hash_combine, hash}

///|
pub extend ColorProto_Brush with Show::{output, to_string}

///|
pub impl @debug.Debug for ColorProto_Brush with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ColorProto_Brush",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ColorProto_Brush with @debug.Debug::{to_repr}

///|
pub(open) trait IsColorProto_Brush {
  fn as_color_proto_brush(Self) -> ColorProto_Brush
}

///|
pub impl IsColorProto_Brush for ColorProto_Brush with fn as_color_proto_brush(
  self,
) {
  self
}

///|
pub extend ColorProto_Brush with IsColorProto_Brush::{as_color_proto_brush}

///|
pub impl IsColorProto_BrushOrBuilder for ColorProto_Brush with fn as_color_proto_brush_or_builder(
  self,
) {
  ColorProto_BrushOrBuilder::from_jobject(self.0)
}

///|
pub extend ColorProto_Brush with IsColorProto_BrushOrBuilder::{
  as_color_proto_brush_or_builder,
}
