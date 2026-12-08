///|
/// java: androidx.wear.protolayout.proto.LayoutElementProto$ArcText
/// shell: name only
pub struct LayoutElementProto_ArcText(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LayoutElementProto_ArcText with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementProto_ArcText with fn from_jobject(
  obj,
) {
  LayoutElementProto_ArcText(obj)
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementProto_ArcText with fn static_class_name() {
  Some(b"androidx/wear/protolayout/proto/LayoutElementProto$ArcText")
}

///|
pub impl Eq for LayoutElementProto_ArcText with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LayoutElementProto_ArcText with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LayoutElementProto_ArcText with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LayoutElementProto_ArcText with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LayoutElementProto_ArcText with Eq::{equal, not_equal}

///|
pub extend LayoutElementProto_ArcText with Hash::{hash_combine, hash}

///|
pub extend LayoutElementProto_ArcText with Show::{output, to_string}

///|
pub impl @debug.Debug for LayoutElementProto_ArcText with fn to_repr(self) {
  @debug.Repr::opaque_(
    "LayoutElementProto_ArcText",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LayoutElementProto_ArcText with @debug.Debug::{to_repr}

///|
pub(open) trait IsLayoutElementProto_ArcText {
  fn as_layout_element_proto_arc_text(Self) -> LayoutElementProto_ArcText
}

///|
pub impl IsLayoutElementProto_ArcText for LayoutElementProto_ArcText with fn as_layout_element_proto_arc_text(
  self,
) {
  self
}

///|
pub extend LayoutElementProto_ArcText with IsLayoutElementProto_ArcText::{
  as_layout_element_proto_arc_text,
}

///|
pub impl IsLayoutElementProto_ArcTextOrBuilder for LayoutElementProto_ArcText with fn as_layout_element_proto_arc_text_or_builder(
  self,
) {
  LayoutElementProto_ArcTextOrBuilder::from_jobject(self.0)
}

///|
pub extend LayoutElementProto_ArcText with IsLayoutElementProto_ArcTextOrBuilder::{
  as_layout_element_proto_arc_text_or_builder,
}
