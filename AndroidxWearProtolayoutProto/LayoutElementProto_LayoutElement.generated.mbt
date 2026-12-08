///|
/// java: androidx.wear.protolayout.proto.LayoutElementProto$LayoutElement
/// shell: name only
pub struct LayoutElementProto_LayoutElement(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LayoutElementProto_LayoutElement with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementProto_LayoutElement with fn from_jobject(
  obj,
) {
  LayoutElementProto_LayoutElement(obj)
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementProto_LayoutElement with fn static_class_name() {
  Some(b"androidx/wear/protolayout/proto/LayoutElementProto$LayoutElement")
}

///|
pub impl Eq for LayoutElementProto_LayoutElement with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LayoutElementProto_LayoutElement with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LayoutElementProto_LayoutElement with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LayoutElementProto_LayoutElement with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LayoutElementProto_LayoutElement with Eq::{equal, not_equal}

///|
pub extend LayoutElementProto_LayoutElement with Hash::{hash_combine, hash}

///|
pub extend LayoutElementProto_LayoutElement with Show::{output, to_string}

///|
pub impl @debug.Debug for LayoutElementProto_LayoutElement with fn to_repr(self) {
  @debug.Repr::opaque_(
    "LayoutElementProto_LayoutElement",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LayoutElementProto_LayoutElement with @debug.Debug::{to_repr}

///|
pub(open) trait IsLayoutElementProto_LayoutElement {
  fn as_layout_element_proto_layout_element(Self) -> LayoutElementProto_LayoutElement
}

///|
pub impl IsLayoutElementProto_LayoutElement for LayoutElementProto_LayoutElement with fn as_layout_element_proto_layout_element(
  self,
) {
  self
}

///|
pub extend LayoutElementProto_LayoutElement with IsLayoutElementProto_LayoutElement::{
  as_layout_element_proto_layout_element,
}

///|
pub impl IsLayoutElementProto_LayoutElementOrBuilder for LayoutElementProto_LayoutElement with fn as_layout_element_proto_layout_element_or_builder(
  self,
) {
  LayoutElementProto_LayoutElementOrBuilder::from_jobject(self.0)
}

///|
pub extend LayoutElementProto_LayoutElement with IsLayoutElementProto_LayoutElementOrBuilder::{
  as_layout_element_proto_layout_element_or_builder,
}
