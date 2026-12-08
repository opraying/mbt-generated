///|
/// java: androidx.wear.protolayout.proto.LayoutElementProto$TextOverflowProp
/// shell: name only
pub struct LayoutElementProto_TextOverflowProp(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LayoutElementProto_TextOverflowProp with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementProto_TextOverflowProp with fn from_jobject(
  obj,
) {
  LayoutElementProto_TextOverflowProp(obj)
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementProto_TextOverflowProp with fn static_class_name() {
  Some(b"androidx/wear/protolayout/proto/LayoutElementProto$TextOverflowProp")
}

///|
pub impl Eq for LayoutElementProto_TextOverflowProp with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LayoutElementProto_TextOverflowProp with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LayoutElementProto_TextOverflowProp with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LayoutElementProto_TextOverflowProp with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LayoutElementProto_TextOverflowProp with Eq::{equal, not_equal}

///|
pub extend LayoutElementProto_TextOverflowProp with Hash::{hash_combine, hash}

///|
pub extend LayoutElementProto_TextOverflowProp with Show::{output, to_string}

///|
pub impl @debug.Debug for LayoutElementProto_TextOverflowProp with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "LayoutElementProto_TextOverflowProp",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LayoutElementProto_TextOverflowProp with @debug.Debug::{to_repr}

///|
pub(open) trait IsLayoutElementProto_TextOverflowProp {
  fn as_layout_element_proto_text_overflow_prop(Self) -> LayoutElementProto_TextOverflowProp
}

///|
pub impl IsLayoutElementProto_TextOverflowProp for LayoutElementProto_TextOverflowProp with fn as_layout_element_proto_text_overflow_prop(
  self,
) {
  self
}

///|
pub extend LayoutElementProto_TextOverflowProp with IsLayoutElementProto_TextOverflowProp::{
  as_layout_element_proto_text_overflow_prop,
}

///|
pub impl IsLayoutElementProto_TextOverflowPropOrBuilder for LayoutElementProto_TextOverflowProp with fn as_layout_element_proto_text_overflow_prop_or_builder(
  self,
) {
  LayoutElementProto_TextOverflowPropOrBuilder::from_jobject(self.0)
}

///|
pub extend LayoutElementProto_TextOverflowProp with IsLayoutElementProto_TextOverflowPropOrBuilder::{
  as_layout_element_proto_text_overflow_prop_or_builder,
}
