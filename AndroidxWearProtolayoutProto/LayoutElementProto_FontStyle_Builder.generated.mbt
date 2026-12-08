///|
/// java: androidx.wear.protolayout.proto.LayoutElementProto$FontStyle$Builder
/// shell: name only
pub struct LayoutElementProto_FontStyle_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LayoutElementProto_FontStyle_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementProto_FontStyle_Builder with fn from_jobject(
  obj,
) {
  LayoutElementProto_FontStyle_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementProto_FontStyle_Builder with fn static_class_name() {
  Some(b"androidx/wear/protolayout/proto/LayoutElementProto$FontStyle$Builder")
}

///|
pub impl Eq for LayoutElementProto_FontStyle_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LayoutElementProto_FontStyle_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LayoutElementProto_FontStyle_Builder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LayoutElementProto_FontStyle_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LayoutElementProto_FontStyle_Builder with Eq::{equal, not_equal}

///|
pub extend LayoutElementProto_FontStyle_Builder with Hash::{hash_combine, hash}

///|
pub extend LayoutElementProto_FontStyle_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for LayoutElementProto_FontStyle_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "LayoutElementProto_FontStyle_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LayoutElementProto_FontStyle_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsLayoutElementProto_FontStyle_Builder {
  fn as_layout_element_proto_font_style_builder(Self) -> LayoutElementProto_FontStyle_Builder
}

///|
pub impl IsLayoutElementProto_FontStyle_Builder for LayoutElementProto_FontStyle_Builder with fn as_layout_element_proto_font_style_builder(
  self,
) {
  self
}

///|
pub extend LayoutElementProto_FontStyle_Builder with IsLayoutElementProto_FontStyle_Builder::{
  as_layout_element_proto_font_style_builder,
}

///|
pub impl IsLayoutElementProto_FontStyleOrBuilder for LayoutElementProto_FontStyle_Builder with fn as_layout_element_proto_font_style_or_builder(
  self,
) {
  LayoutElementProto_FontStyleOrBuilder::from_jobject(self.0)
}

///|
pub extend LayoutElementProto_FontStyle_Builder with IsLayoutElementProto_FontStyleOrBuilder::{
  as_layout_element_proto_font_style_or_builder,
}
