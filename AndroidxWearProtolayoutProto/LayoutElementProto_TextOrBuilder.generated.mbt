///|
/// java: androidx.wear.protolayout.proto.LayoutElementProto$TextOrBuilder
/// shell: name only
pub struct LayoutElementProto_TextOrBuilder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LayoutElementProto_TextOrBuilder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementProto_TextOrBuilder with fn from_jobject(
  obj,
) {
  LayoutElementProto_TextOrBuilder(obj)
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementProto_TextOrBuilder with fn static_class_name() {
  Some(b"androidx/wear/protolayout/proto/LayoutElementProto$TextOrBuilder")
}

///|
pub impl Eq for LayoutElementProto_TextOrBuilder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LayoutElementProto_TextOrBuilder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LayoutElementProto_TextOrBuilder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LayoutElementProto_TextOrBuilder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LayoutElementProto_TextOrBuilder with Eq::{equal, not_equal}

///|
pub extend LayoutElementProto_TextOrBuilder with Hash::{hash_combine, hash}

///|
pub extend LayoutElementProto_TextOrBuilder with Show::{output, to_string}

///|
pub impl @debug.Debug for LayoutElementProto_TextOrBuilder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "LayoutElementProto_TextOrBuilder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LayoutElementProto_TextOrBuilder with @debug.Debug::{to_repr}

///|
pub(open) trait IsLayoutElementProto_TextOrBuilder {
  fn as_layout_element_proto_text_or_builder(Self) -> LayoutElementProto_TextOrBuilder
}

///|
pub impl IsLayoutElementProto_TextOrBuilder for LayoutElementProto_TextOrBuilder with fn as_layout_element_proto_text_or_builder(
  self,
) {
  self
}

///|
pub extend LayoutElementProto_TextOrBuilder with IsLayoutElementProto_TextOrBuilder::{
  as_layout_element_proto_text_or_builder,
}
