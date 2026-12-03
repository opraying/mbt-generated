/// java: androidx.wear.protolayout.proto.ColorProto$BrushOrBuilder
/// shell: name only
pub struct ColorProto_BrushOrBuilder(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for ColorProto_BrushOrBuilder with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for ColorProto_BrushOrBuilder with from_jobject(obj) {
  ColorProto_BrushOrBuilder(obj)
}

pub impl @JniRuntime.JavaObject for ColorProto_BrushOrBuilder with static_class_name() {
  Some(b"androidx/wear/protolayout/proto/ColorProto$BrushOrBuilder")
}

pub impl Eq for ColorProto_BrushOrBuilder with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for ColorProto_BrushOrBuilder with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for ColorProto_BrushOrBuilder with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend ColorProto_BrushOrBuilder with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend ColorProto_BrushOrBuilder with Eq::{equal, not_equal}

pub extend ColorProto_BrushOrBuilder with Hash::{hash_combine, hash}

pub extend ColorProto_BrushOrBuilder with Show::{output, to_string}

pub impl @debug.Debug for ColorProto_BrushOrBuilder with to_repr(self) {
  @debug.Repr::opaque_("ColorProto_BrushOrBuilder", @debug.Repr::literal(self.0.to_string()))
}

pub extend ColorProto_BrushOrBuilder with @debug.Debug::{to_repr}

pub(open) trait IsColorProto_BrushOrBuilder {
  as_color_proto_brush_or_builder(Self) -> ColorProto_BrushOrBuilder
}

pub impl IsColorProto_BrushOrBuilder for ColorProto_BrushOrBuilder with as_color_proto_brush_or_builder(self) {
  self
}

pub extend ColorProto_BrushOrBuilder with IsColorProto_BrushOrBuilder::{as_color_proto_brush_or_builder}

