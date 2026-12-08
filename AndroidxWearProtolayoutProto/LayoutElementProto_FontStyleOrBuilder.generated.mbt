///|
/// java: androidx.wear.protolayout.proto.LayoutElementProto$FontStyleOrBuilder
/// shell: name only
pub struct LayoutElementProto_FontStyleOrBuilder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LayoutElementProto_FontStyleOrBuilder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementProto_FontStyleOrBuilder with fn from_jobject(
  obj,
) {
  LayoutElementProto_FontStyleOrBuilder(obj)
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementProto_FontStyleOrBuilder with fn static_class_name() {
  Some(b"androidx/wear/protolayout/proto/LayoutElementProto$FontStyleOrBuilder")
}

///|
pub impl Eq for LayoutElementProto_FontStyleOrBuilder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LayoutElementProto_FontStyleOrBuilder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LayoutElementProto_FontStyleOrBuilder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LayoutElementProto_FontStyleOrBuilder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LayoutElementProto_FontStyleOrBuilder with Eq::{equal, not_equal}

///|
pub extend LayoutElementProto_FontStyleOrBuilder with Hash::{hash_combine, hash}

///|
pub extend LayoutElementProto_FontStyleOrBuilder with Show::{output, to_string}

///|
pub impl @debug.Debug for LayoutElementProto_FontStyleOrBuilder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "LayoutElementProto_FontStyleOrBuilder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LayoutElementProto_FontStyleOrBuilder with @debug.Debug::{to_repr}

///|
pub(open) trait IsLayoutElementProto_FontStyleOrBuilder {
  fn as_layout_element_proto_font_style_or_builder(Self) -> LayoutElementProto_FontStyleOrBuilder
}

///|
pub impl IsLayoutElementProto_FontStyleOrBuilder for LayoutElementProto_FontStyleOrBuilder with fn as_layout_element_proto_font_style_or_builder(
  self,
) {
  self
}

///|
pub extend LayoutElementProto_FontStyleOrBuilder with IsLayoutElementProto_FontStyleOrBuilder::{
  as_layout_element_proto_font_style_or_builder,
}
