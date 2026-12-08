///|
/// java: androidx.wear.protolayout.proto.LayoutElementProto$RowOrBuilder
/// shell: name only
pub struct LayoutElementProto_RowOrBuilder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LayoutElementProto_RowOrBuilder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementProto_RowOrBuilder with fn from_jobject(
  obj,
) {
  LayoutElementProto_RowOrBuilder(obj)
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementProto_RowOrBuilder with fn static_class_name() {
  Some(b"androidx/wear/protolayout/proto/LayoutElementProto$RowOrBuilder")
}

///|
pub impl Eq for LayoutElementProto_RowOrBuilder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LayoutElementProto_RowOrBuilder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LayoutElementProto_RowOrBuilder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LayoutElementProto_RowOrBuilder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LayoutElementProto_RowOrBuilder with Eq::{equal, not_equal}

///|
pub extend LayoutElementProto_RowOrBuilder with Hash::{hash_combine, hash}

///|
pub extend LayoutElementProto_RowOrBuilder with Show::{output, to_string}

///|
pub impl @debug.Debug for LayoutElementProto_RowOrBuilder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "LayoutElementProto_RowOrBuilder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LayoutElementProto_RowOrBuilder with @debug.Debug::{to_repr}

///|
pub(open) trait IsLayoutElementProto_RowOrBuilder {
  fn as_layout_element_proto_row_or_builder(Self) -> LayoutElementProto_RowOrBuilder
}

///|
pub impl IsLayoutElementProto_RowOrBuilder for LayoutElementProto_RowOrBuilder with fn as_layout_element_proto_row_or_builder(
  self,
) {
  self
}

///|
pub extend LayoutElementProto_RowOrBuilder with IsLayoutElementProto_RowOrBuilder::{
  as_layout_element_proto_row_or_builder,
}
