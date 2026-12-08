///|
/// java: androidx.wear.protolayout.proto.LayoutElementProto$Text
/// shell: name only
pub struct LayoutElementProto_Text(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LayoutElementProto_Text with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementProto_Text with fn from_jobject(
  obj,
) {
  LayoutElementProto_Text(obj)
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementProto_Text with fn static_class_name() {
  Some(b"androidx/wear/protolayout/proto/LayoutElementProto$Text")
}

///|
pub impl Eq for LayoutElementProto_Text with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LayoutElementProto_Text with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LayoutElementProto_Text with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LayoutElementProto_Text with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LayoutElementProto_Text with Eq::{equal, not_equal}

///|
pub extend LayoutElementProto_Text with Hash::{hash_combine, hash}

///|
pub extend LayoutElementProto_Text with Show::{output, to_string}

///|
pub impl @debug.Debug for LayoutElementProto_Text with fn to_repr(self) {
  @debug.Repr::opaque_(
    "LayoutElementProto_Text",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LayoutElementProto_Text with @debug.Debug::{to_repr}

///|
pub(open) trait IsLayoutElementProto_Text {
  fn as_layout_element_proto_text(Self) -> LayoutElementProto_Text
}

///|
pub impl IsLayoutElementProto_Text for LayoutElementProto_Text with fn as_layout_element_proto_text(
  self,
) {
  self
}

///|
pub extend LayoutElementProto_Text with IsLayoutElementProto_Text::{
  as_layout_element_proto_text,
}

///|
pub impl IsLayoutElementProto_TextOrBuilder for LayoutElementProto_Text with fn as_layout_element_proto_text_or_builder(
  self,
) {
  LayoutElementProto_TextOrBuilder::from_jobject(self.0)
}

///|
pub extend LayoutElementProto_Text with IsLayoutElementProto_TextOrBuilder::{
  as_layout_element_proto_text_or_builder,
}
