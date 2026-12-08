///|
/// java: androidx.wear.protolayout.proto.LayoutElementProto$ExtensionLayoutElementOrBuilder
/// shell: name only
pub struct LayoutElementProto_ExtensionLayoutElementOrBuilder(
  @JniRuntime.JObject,
)

///|
pub impl @JniRuntime.JavaObject for LayoutElementProto_ExtensionLayoutElementOrBuilder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementProto_ExtensionLayoutElementOrBuilder with fn from_jobject(
  obj,
) {
  LayoutElementProto_ExtensionLayoutElementOrBuilder(obj)
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementProto_ExtensionLayoutElementOrBuilder with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/proto/LayoutElementProto$ExtensionLayoutElementOrBuilder",
  )
}

///|
pub impl Eq for LayoutElementProto_ExtensionLayoutElementOrBuilder with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for LayoutElementProto_ExtensionLayoutElementOrBuilder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LayoutElementProto_ExtensionLayoutElementOrBuilder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LayoutElementProto_ExtensionLayoutElementOrBuilder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LayoutElementProto_ExtensionLayoutElementOrBuilder with Eq::{
  equal,
  not_equal,
}

///|
pub extend LayoutElementProto_ExtensionLayoutElementOrBuilder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend LayoutElementProto_ExtensionLayoutElementOrBuilder with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for LayoutElementProto_ExtensionLayoutElementOrBuilder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "LayoutElementProto_ExtensionLayoutElementOrBuilder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LayoutElementProto_ExtensionLayoutElementOrBuilder with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsLayoutElementProto_ExtensionLayoutElementOrBuilder {
  fn as_layout_element_proto_extension_layout_element_or_builder(Self) -> LayoutElementProto_ExtensionLayoutElementOrBuilder
}

///|
pub impl IsLayoutElementProto_ExtensionLayoutElementOrBuilder for LayoutElementProto_ExtensionLayoutElementOrBuilder with fn as_layout_element_proto_extension_layout_element_or_builder(
  self,
) {
  self
}

///|
pub extend LayoutElementProto_ExtensionLayoutElementOrBuilder with IsLayoutElementProto_ExtensionLayoutElementOrBuilder::{
  as_layout_element_proto_extension_layout_element_or_builder,
}
