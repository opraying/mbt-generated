///|
/// java: androidx.wear.protolayout.proto.LayoutElementProto$ColorFilter
/// shell: name only
pub struct LayoutElementProto_ColorFilter(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LayoutElementProto_ColorFilter with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementProto_ColorFilter with fn from_jobject(
  obj,
) {
  LayoutElementProto_ColorFilter(obj)
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementProto_ColorFilter with fn static_class_name() {
  Some(b"androidx/wear/protolayout/proto/LayoutElementProto$ColorFilter")
}

///|
pub impl Eq for LayoutElementProto_ColorFilter with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LayoutElementProto_ColorFilter with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LayoutElementProto_ColorFilter with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LayoutElementProto_ColorFilter with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LayoutElementProto_ColorFilter with Eq::{equal, not_equal}

///|
pub extend LayoutElementProto_ColorFilter with Hash::{hash_combine, hash}

///|
pub extend LayoutElementProto_ColorFilter with Show::{output, to_string}

///|
pub impl @debug.Debug for LayoutElementProto_ColorFilter with fn to_repr(self) {
  @debug.Repr::opaque_(
    "LayoutElementProto_ColorFilter",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LayoutElementProto_ColorFilter with @debug.Debug::{to_repr}

///|
pub(open) trait IsLayoutElementProto_ColorFilter {
  fn as_layout_element_proto_color_filter(Self) -> LayoutElementProto_ColorFilter
}

///|
pub impl IsLayoutElementProto_ColorFilter for LayoutElementProto_ColorFilter with fn as_layout_element_proto_color_filter(
  self,
) {
  self
}

///|
pub extend LayoutElementProto_ColorFilter with IsLayoutElementProto_ColorFilter::{
  as_layout_element_proto_color_filter,
}

///|
pub impl IsLayoutElementProto_ColorFilterOrBuilder for LayoutElementProto_ColorFilter with fn as_layout_element_proto_color_filter_or_builder(
  self,
) {
  LayoutElementProto_ColorFilterOrBuilder::from_jobject(self.0)
}

///|
pub extend LayoutElementProto_ColorFilter with IsLayoutElementProto_ColorFilterOrBuilder::{
  as_layout_element_proto_color_filter_or_builder,
}
