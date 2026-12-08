///|
/// java: androidx.wear.protolayout.proto.LayoutElementProto$Layout$Builder
/// shell: name only
pub struct LayoutElementProto_Layout_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LayoutElementProto_Layout_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementProto_Layout_Builder with fn from_jobject(
  obj,
) {
  LayoutElementProto_Layout_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementProto_Layout_Builder with fn static_class_name() {
  Some(b"androidx/wear/protolayout/proto/LayoutElementProto$Layout$Builder")
}

///|
pub impl Eq for LayoutElementProto_Layout_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LayoutElementProto_Layout_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LayoutElementProto_Layout_Builder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LayoutElementProto_Layout_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LayoutElementProto_Layout_Builder with Eq::{equal, not_equal}

///|
pub extend LayoutElementProto_Layout_Builder with Hash::{hash_combine, hash}

///|
pub extend LayoutElementProto_Layout_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for LayoutElementProto_Layout_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "LayoutElementProto_Layout_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LayoutElementProto_Layout_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsLayoutElementProto_Layout_Builder {
  fn as_layout_element_proto_layout_builder(Self) -> LayoutElementProto_Layout_Builder
}

///|
pub impl IsLayoutElementProto_Layout_Builder for LayoutElementProto_Layout_Builder with fn as_layout_element_proto_layout_builder(
  self,
) {
  self
}

///|
pub extend LayoutElementProto_Layout_Builder with IsLayoutElementProto_Layout_Builder::{
  as_layout_element_proto_layout_builder,
}

///|
pub impl IsLayoutElementProto_LayoutOrBuilder for LayoutElementProto_Layout_Builder with fn as_layout_element_proto_layout_or_builder(
  self,
) {
  LayoutElementProto_LayoutOrBuilder::from_jobject(self.0)
}

///|
pub extend LayoutElementProto_Layout_Builder with IsLayoutElementProto_LayoutOrBuilder::{
  as_layout_element_proto_layout_or_builder,
}
