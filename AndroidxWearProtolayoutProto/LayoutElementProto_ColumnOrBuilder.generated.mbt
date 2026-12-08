///|
/// java: androidx.wear.protolayout.proto.LayoutElementProto$ColumnOrBuilder
/// shell: name only
pub struct LayoutElementProto_ColumnOrBuilder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LayoutElementProto_ColumnOrBuilder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementProto_ColumnOrBuilder with fn from_jobject(
  obj,
) {
  LayoutElementProto_ColumnOrBuilder(obj)
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementProto_ColumnOrBuilder with fn static_class_name() {
  Some(b"androidx/wear/protolayout/proto/LayoutElementProto$ColumnOrBuilder")
}

///|
pub impl Eq for LayoutElementProto_ColumnOrBuilder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LayoutElementProto_ColumnOrBuilder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LayoutElementProto_ColumnOrBuilder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LayoutElementProto_ColumnOrBuilder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LayoutElementProto_ColumnOrBuilder with Eq::{equal, not_equal}

///|
pub extend LayoutElementProto_ColumnOrBuilder with Hash::{hash_combine, hash}

///|
pub extend LayoutElementProto_ColumnOrBuilder with Show::{output, to_string}

///|
pub impl @debug.Debug for LayoutElementProto_ColumnOrBuilder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "LayoutElementProto_ColumnOrBuilder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LayoutElementProto_ColumnOrBuilder with @debug.Debug::{to_repr}

///|
pub(open) trait IsLayoutElementProto_ColumnOrBuilder {
  fn as_layout_element_proto_column_or_builder(Self) -> LayoutElementProto_ColumnOrBuilder
}

///|
pub impl IsLayoutElementProto_ColumnOrBuilder for LayoutElementProto_ColumnOrBuilder with fn as_layout_element_proto_column_or_builder(
  self,
) {
  self
}

///|
pub extend LayoutElementProto_ColumnOrBuilder with IsLayoutElementProto_ColumnOrBuilder::{
  as_layout_element_proto_column_or_builder,
}
