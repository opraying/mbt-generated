///|
/// java: androidx.wear.protolayout.proto.LayoutElementProto$Column
/// shell: name only
pub struct LayoutElementProto_Column(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LayoutElementProto_Column with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementProto_Column with fn from_jobject(
  obj,
) {
  LayoutElementProto_Column(obj)
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementProto_Column with fn static_class_name() {
  Some(b"androidx/wear/protolayout/proto/LayoutElementProto$Column")
}

///|
pub impl Eq for LayoutElementProto_Column with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LayoutElementProto_Column with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LayoutElementProto_Column with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LayoutElementProto_Column with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LayoutElementProto_Column with Eq::{equal, not_equal}

///|
pub extend LayoutElementProto_Column with Hash::{hash_combine, hash}

///|
pub extend LayoutElementProto_Column with Show::{output, to_string}

///|
pub impl @debug.Debug for LayoutElementProto_Column with fn to_repr(self) {
  @debug.Repr::opaque_(
    "LayoutElementProto_Column",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LayoutElementProto_Column with @debug.Debug::{to_repr}

///|
pub(open) trait IsLayoutElementProto_Column {
  fn as_layout_element_proto_column(Self) -> LayoutElementProto_Column
}

///|
pub impl IsLayoutElementProto_Column for LayoutElementProto_Column with fn as_layout_element_proto_column(
  self,
) {
  self
}

///|
pub extend LayoutElementProto_Column with IsLayoutElementProto_Column::{
  as_layout_element_proto_column,
}

///|
pub impl IsLayoutElementProto_ColumnOrBuilder for LayoutElementProto_Column with fn as_layout_element_proto_column_or_builder(
  self,
) {
  LayoutElementProto_ColumnOrBuilder::from_jobject(self.0)
}

///|
pub extend LayoutElementProto_Column with IsLayoutElementProto_ColumnOrBuilder::{
  as_layout_element_proto_column_or_builder,
}
