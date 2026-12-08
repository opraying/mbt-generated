///|
/// java: androidx.wear.protolayout.proto.LayoutElementProto$Layout
/// shell: name only
pub struct LayoutElementProto_Layout(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LayoutElementProto_Layout with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementProto_Layout with fn from_jobject(
  obj,
) {
  LayoutElementProto_Layout(obj)
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementProto_Layout with fn static_class_name() {
  Some(b"androidx/wear/protolayout/proto/LayoutElementProto$Layout")
}

///|
pub impl Eq for LayoutElementProto_Layout with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LayoutElementProto_Layout with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LayoutElementProto_Layout with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LayoutElementProto_Layout with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LayoutElementProto_Layout with Eq::{equal, not_equal}

///|
pub extend LayoutElementProto_Layout with Hash::{hash_combine, hash}

///|
pub extend LayoutElementProto_Layout with Show::{output, to_string}

///|
pub impl @debug.Debug for LayoutElementProto_Layout with fn to_repr(self) {
  @debug.Repr::opaque_(
    "LayoutElementProto_Layout",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LayoutElementProto_Layout with @debug.Debug::{to_repr}

///|
pub(open) trait IsLayoutElementProto_Layout {
  fn as_layout_element_proto_layout(Self) -> LayoutElementProto_Layout
}

///|
pub impl IsLayoutElementProto_Layout for LayoutElementProto_Layout with fn as_layout_element_proto_layout(
  self,
) {
  self
}

///|
pub extend LayoutElementProto_Layout with IsLayoutElementProto_Layout::{
  as_layout_element_proto_layout,
}

///|
pub impl IsLayoutElementProto_LayoutOrBuilder for LayoutElementProto_Layout with fn as_layout_element_proto_layout_or_builder(
  self,
) {
  LayoutElementProto_LayoutOrBuilder::from_jobject(self.0)
}

///|
pub extend LayoutElementProto_Layout with IsLayoutElementProto_LayoutOrBuilder::{
  as_layout_element_proto_layout_or_builder,
}
