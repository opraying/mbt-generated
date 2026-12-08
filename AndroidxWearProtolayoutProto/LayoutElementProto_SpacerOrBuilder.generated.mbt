///|
/// java: androidx.wear.protolayout.proto.LayoutElementProto$SpacerOrBuilder
/// shell: name only
pub struct LayoutElementProto_SpacerOrBuilder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LayoutElementProto_SpacerOrBuilder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementProto_SpacerOrBuilder with fn from_jobject(
  obj,
) {
  LayoutElementProto_SpacerOrBuilder(obj)
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementProto_SpacerOrBuilder with fn static_class_name() {
  Some(b"androidx/wear/protolayout/proto/LayoutElementProto$SpacerOrBuilder")
}

///|
pub impl Eq for LayoutElementProto_SpacerOrBuilder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LayoutElementProto_SpacerOrBuilder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LayoutElementProto_SpacerOrBuilder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LayoutElementProto_SpacerOrBuilder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LayoutElementProto_SpacerOrBuilder with Eq::{equal, not_equal}

///|
pub extend LayoutElementProto_SpacerOrBuilder with Hash::{hash_combine, hash}

///|
pub extend LayoutElementProto_SpacerOrBuilder with Show::{output, to_string}

///|
pub impl @debug.Debug for LayoutElementProto_SpacerOrBuilder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "LayoutElementProto_SpacerOrBuilder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LayoutElementProto_SpacerOrBuilder with @debug.Debug::{to_repr}

///|
pub(open) trait IsLayoutElementProto_SpacerOrBuilder {
  fn as_layout_element_proto_spacer_or_builder(Self) -> LayoutElementProto_SpacerOrBuilder
}

///|
pub impl IsLayoutElementProto_SpacerOrBuilder for LayoutElementProto_SpacerOrBuilder with fn as_layout_element_proto_spacer_or_builder(
  self,
) {
  self
}

///|
pub extend LayoutElementProto_SpacerOrBuilder with IsLayoutElementProto_SpacerOrBuilder::{
  as_layout_element_proto_spacer_or_builder,
}
