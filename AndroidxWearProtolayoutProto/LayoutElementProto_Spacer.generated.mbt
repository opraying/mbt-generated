///|
/// java: androidx.wear.protolayout.proto.LayoutElementProto$Spacer
/// shell: name only
pub struct LayoutElementProto_Spacer(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LayoutElementProto_Spacer with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementProto_Spacer with fn from_jobject(
  obj,
) {
  LayoutElementProto_Spacer(obj)
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementProto_Spacer with fn static_class_name() {
  Some(b"androidx/wear/protolayout/proto/LayoutElementProto$Spacer")
}

///|
pub impl Eq for LayoutElementProto_Spacer with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LayoutElementProto_Spacer with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LayoutElementProto_Spacer with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LayoutElementProto_Spacer with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LayoutElementProto_Spacer with Eq::{equal, not_equal}

///|
pub extend LayoutElementProto_Spacer with Hash::{hash_combine, hash}

///|
pub extend LayoutElementProto_Spacer with Show::{output, to_string}

///|
pub impl @debug.Debug for LayoutElementProto_Spacer with fn to_repr(self) {
  @debug.Repr::opaque_(
    "LayoutElementProto_Spacer",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LayoutElementProto_Spacer with @debug.Debug::{to_repr}

///|
pub(open) trait IsLayoutElementProto_Spacer {
  fn as_layout_element_proto_spacer(Self) -> LayoutElementProto_Spacer
}

///|
pub impl IsLayoutElementProto_Spacer for LayoutElementProto_Spacer with fn as_layout_element_proto_spacer(
  self,
) {
  self
}

///|
pub extend LayoutElementProto_Spacer with IsLayoutElementProto_Spacer::{
  as_layout_element_proto_spacer,
}

///|
pub impl IsLayoutElementProto_SpacerOrBuilder for LayoutElementProto_Spacer with fn as_layout_element_proto_spacer_or_builder(
  self,
) {
  LayoutElementProto_SpacerOrBuilder::from_jobject(self.0)
}

///|
pub extend LayoutElementProto_Spacer with IsLayoutElementProto_SpacerOrBuilder::{
  as_layout_element_proto_spacer_or_builder,
}
