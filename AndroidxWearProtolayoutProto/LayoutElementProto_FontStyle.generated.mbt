///|
/// java: androidx.wear.protolayout.proto.LayoutElementProto$FontStyle
/// shell: name only
pub struct LayoutElementProto_FontStyle(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LayoutElementProto_FontStyle with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementProto_FontStyle with fn from_jobject(
  obj,
) {
  LayoutElementProto_FontStyle(obj)
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementProto_FontStyle with fn static_class_name() {
  Some(b"androidx/wear/protolayout/proto/LayoutElementProto$FontStyle")
}

///|
pub impl Eq for LayoutElementProto_FontStyle with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LayoutElementProto_FontStyle with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LayoutElementProto_FontStyle with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LayoutElementProto_FontStyle with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LayoutElementProto_FontStyle with Eq::{equal, not_equal}

///|
pub extend LayoutElementProto_FontStyle with Hash::{hash_combine, hash}

///|
pub extend LayoutElementProto_FontStyle with Show::{output, to_string}

///|
pub impl @debug.Debug for LayoutElementProto_FontStyle with fn to_repr(self) {
  @debug.Repr::opaque_(
    "LayoutElementProto_FontStyle",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LayoutElementProto_FontStyle with @debug.Debug::{to_repr}

///|
pub(open) trait IsLayoutElementProto_FontStyle {
  fn as_layout_element_proto_font_style(Self) -> LayoutElementProto_FontStyle
}

///|
pub impl IsLayoutElementProto_FontStyle for LayoutElementProto_FontStyle with fn as_layout_element_proto_font_style(
  self,
) {
  self
}

///|
pub extend LayoutElementProto_FontStyle with IsLayoutElementProto_FontStyle::{
  as_layout_element_proto_font_style,
}

///|
pub impl IsLayoutElementProto_FontStyleOrBuilder for LayoutElementProto_FontStyle with fn as_layout_element_proto_font_style_or_builder(
  self,
) {
  LayoutElementProto_FontStyleOrBuilder::from_jobject(self.0)
}

///|
pub extend LayoutElementProto_FontStyle with IsLayoutElementProto_FontStyleOrBuilder::{
  as_layout_element_proto_font_style_or_builder,
}
