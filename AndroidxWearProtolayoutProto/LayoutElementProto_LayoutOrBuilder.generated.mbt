///|
/// java: androidx.wear.protolayout.proto.LayoutElementProto$LayoutOrBuilder
/// shell: name only
pub struct LayoutElementProto_LayoutOrBuilder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LayoutElementProto_LayoutOrBuilder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementProto_LayoutOrBuilder with fn from_jobject(
  obj,
) {
  LayoutElementProto_LayoutOrBuilder(obj)
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementProto_LayoutOrBuilder with fn static_class_name() {
  Some(b"androidx/wear/protolayout/proto/LayoutElementProto$LayoutOrBuilder")
}

///|
pub impl Eq for LayoutElementProto_LayoutOrBuilder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LayoutElementProto_LayoutOrBuilder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LayoutElementProto_LayoutOrBuilder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LayoutElementProto_LayoutOrBuilder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LayoutElementProto_LayoutOrBuilder with Eq::{equal, not_equal}

///|
pub extend LayoutElementProto_LayoutOrBuilder with Hash::{hash_combine, hash}

///|
pub extend LayoutElementProto_LayoutOrBuilder with Show::{output, to_string}

///|
pub impl @debug.Debug for LayoutElementProto_LayoutOrBuilder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "LayoutElementProto_LayoutOrBuilder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LayoutElementProto_LayoutOrBuilder with @debug.Debug::{to_repr}

///|
pub(open) trait IsLayoutElementProto_LayoutOrBuilder {
  fn as_layout_element_proto_layout_or_builder(Self) -> LayoutElementProto_LayoutOrBuilder
}

///|
pub impl IsLayoutElementProto_LayoutOrBuilder for LayoutElementProto_LayoutOrBuilder with fn as_layout_element_proto_layout_or_builder(
  self,
) {
  self
}

///|
pub extend LayoutElementProto_LayoutOrBuilder with IsLayoutElementProto_LayoutOrBuilder::{
  as_layout_element_proto_layout_or_builder,
}
