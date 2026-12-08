///|
/// java: androidx.wear.protolayout.proto.LayoutElementProto$Row
/// shell: name only
pub struct LayoutElementProto_Row(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LayoutElementProto_Row with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementProto_Row with fn from_jobject(
  obj,
) {
  LayoutElementProto_Row(obj)
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementProto_Row with fn static_class_name() {
  Some(b"androidx/wear/protolayout/proto/LayoutElementProto$Row")
}

///|
pub impl Eq for LayoutElementProto_Row with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LayoutElementProto_Row with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LayoutElementProto_Row with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LayoutElementProto_Row with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LayoutElementProto_Row with Eq::{equal, not_equal}

///|
pub extend LayoutElementProto_Row with Hash::{hash_combine, hash}

///|
pub extend LayoutElementProto_Row with Show::{output, to_string}

///|
pub impl @debug.Debug for LayoutElementProto_Row with fn to_repr(self) {
  @debug.Repr::opaque_(
    "LayoutElementProto_Row",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LayoutElementProto_Row with @debug.Debug::{to_repr}

///|
pub(open) trait IsLayoutElementProto_Row {
  fn as_layout_element_proto_row(Self) -> LayoutElementProto_Row
}

///|
pub impl IsLayoutElementProto_Row for LayoutElementProto_Row with fn as_layout_element_proto_row(
  self,
) {
  self
}

///|
pub extend LayoutElementProto_Row with IsLayoutElementProto_Row::{
  as_layout_element_proto_row,
}

///|
pub impl IsLayoutElementProto_RowOrBuilder for LayoutElementProto_Row with fn as_layout_element_proto_row_or_builder(
  self,
) {
  LayoutElementProto_RowOrBuilder::from_jobject(self.0)
}

///|
pub extend LayoutElementProto_Row with IsLayoutElementProto_RowOrBuilder::{
  as_layout_element_proto_row_or_builder,
}
