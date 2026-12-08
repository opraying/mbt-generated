///|
/// java: androidx.wear.protolayout.proto.LayoutElementProto$ArcSpacer
/// shell: name only
pub struct LayoutElementProto_ArcSpacer(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LayoutElementProto_ArcSpacer with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementProto_ArcSpacer with fn from_jobject(
  obj,
) {
  LayoutElementProto_ArcSpacer(obj)
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementProto_ArcSpacer with fn static_class_name() {
  Some(b"androidx/wear/protolayout/proto/LayoutElementProto$ArcSpacer")
}

///|
pub impl Eq for LayoutElementProto_ArcSpacer with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LayoutElementProto_ArcSpacer with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LayoutElementProto_ArcSpacer with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LayoutElementProto_ArcSpacer with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LayoutElementProto_ArcSpacer with Eq::{equal, not_equal}

///|
pub extend LayoutElementProto_ArcSpacer with Hash::{hash_combine, hash}

///|
pub extend LayoutElementProto_ArcSpacer with Show::{output, to_string}

///|
pub impl @debug.Debug for LayoutElementProto_ArcSpacer with fn to_repr(self) {
  @debug.Repr::opaque_(
    "LayoutElementProto_ArcSpacer",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LayoutElementProto_ArcSpacer with @debug.Debug::{to_repr}

///|
pub(open) trait IsLayoutElementProto_ArcSpacer {
  fn as_layout_element_proto_arc_spacer(Self) -> LayoutElementProto_ArcSpacer
}

///|
pub impl IsLayoutElementProto_ArcSpacer for LayoutElementProto_ArcSpacer with fn as_layout_element_proto_arc_spacer(
  self,
) {
  self
}

///|
pub extend LayoutElementProto_ArcSpacer with IsLayoutElementProto_ArcSpacer::{
  as_layout_element_proto_arc_spacer,
}

///|
pub impl IsLayoutElementProto_ArcSpacerOrBuilder for LayoutElementProto_ArcSpacer with fn as_layout_element_proto_arc_spacer_or_builder(
  self,
) {
  LayoutElementProto_ArcSpacerOrBuilder::from_jobject(self.0)
}

///|
pub extend LayoutElementProto_ArcSpacer with IsLayoutElementProto_ArcSpacerOrBuilder::{
  as_layout_element_proto_arc_spacer_or_builder,
}
