///|
/// java: androidx.wear.protolayout.proto.LayoutElementProto$ExtensionLayoutElement
/// shell: name only
pub struct LayoutElementProto_ExtensionLayoutElement(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LayoutElementProto_ExtensionLayoutElement with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementProto_ExtensionLayoutElement with fn from_jobject(
  obj,
) {
  LayoutElementProto_ExtensionLayoutElement(obj)
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementProto_ExtensionLayoutElement with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/proto/LayoutElementProto$ExtensionLayoutElement",
  )
}

///|
pub impl Eq for LayoutElementProto_ExtensionLayoutElement with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for LayoutElementProto_ExtensionLayoutElement with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LayoutElementProto_ExtensionLayoutElement with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LayoutElementProto_ExtensionLayoutElement with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LayoutElementProto_ExtensionLayoutElement with Eq::{equal, not_equal}

///|
pub extend LayoutElementProto_ExtensionLayoutElement with Hash::{
  hash_combine,
  hash,
}

///|
pub extend LayoutElementProto_ExtensionLayoutElement with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for LayoutElementProto_ExtensionLayoutElement with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "LayoutElementProto_ExtensionLayoutElement",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LayoutElementProto_ExtensionLayoutElement with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsLayoutElementProto_ExtensionLayoutElement {
  fn as_layout_element_proto_extension_layout_element(Self) -> LayoutElementProto_ExtensionLayoutElement
}

///|
pub impl IsLayoutElementProto_ExtensionLayoutElement for LayoutElementProto_ExtensionLayoutElement with fn as_layout_element_proto_extension_layout_element(
  self,
) {
  self
}

///|
pub extend LayoutElementProto_ExtensionLayoutElement with IsLayoutElementProto_ExtensionLayoutElement::{
  as_layout_element_proto_extension_layout_element,
}

///|
pub impl IsLayoutElementProto_ExtensionLayoutElementOrBuilder for LayoutElementProto_ExtensionLayoutElement with fn as_layout_element_proto_extension_layout_element_or_builder(
  self,
) {
  LayoutElementProto_ExtensionLayoutElementOrBuilder::from_jobject(self.0)
}

///|
pub extend LayoutElementProto_ExtensionLayoutElement with IsLayoutElementProto_ExtensionLayoutElementOrBuilder::{
  as_layout_element_proto_extension_layout_element_or_builder,
}
