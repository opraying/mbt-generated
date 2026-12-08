///|
/// java: androidx.wear.protolayout.proto.LayoutElementProto$ArcSpacer$Builder
/// shell: name only
pub struct LayoutElementProto_ArcSpacer_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LayoutElementProto_ArcSpacer_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementProto_ArcSpacer_Builder with fn from_jobject(
  obj,
) {
  LayoutElementProto_ArcSpacer_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementProto_ArcSpacer_Builder with fn static_class_name() {
  Some(b"androidx/wear/protolayout/proto/LayoutElementProto$ArcSpacer$Builder")
}

///|
pub impl Eq for LayoutElementProto_ArcSpacer_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LayoutElementProto_ArcSpacer_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LayoutElementProto_ArcSpacer_Builder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LayoutElementProto_ArcSpacer_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LayoutElementProto_ArcSpacer_Builder with Eq::{equal, not_equal}

///|
pub extend LayoutElementProto_ArcSpacer_Builder with Hash::{hash_combine, hash}

///|
pub extend LayoutElementProto_ArcSpacer_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for LayoutElementProto_ArcSpacer_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "LayoutElementProto_ArcSpacer_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LayoutElementProto_ArcSpacer_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsLayoutElementProto_ArcSpacer_Builder {
  fn as_layout_element_proto_arc_spacer_builder(Self) -> LayoutElementProto_ArcSpacer_Builder
}

///|
pub impl IsLayoutElementProto_ArcSpacer_Builder for LayoutElementProto_ArcSpacer_Builder with fn as_layout_element_proto_arc_spacer_builder(
  self,
) {
  self
}

///|
pub extend LayoutElementProto_ArcSpacer_Builder with IsLayoutElementProto_ArcSpacer_Builder::{
  as_layout_element_proto_arc_spacer_builder,
}

///|
pub impl IsLayoutElementProto_ArcSpacerOrBuilder for LayoutElementProto_ArcSpacer_Builder with fn as_layout_element_proto_arc_spacer_or_builder(
  self,
) {
  LayoutElementProto_ArcSpacerOrBuilder::from_jobject(self.0)
}

///|
pub extend LayoutElementProto_ArcSpacer_Builder with IsLayoutElementProto_ArcSpacerOrBuilder::{
  as_layout_element_proto_arc_spacer_or_builder,
}
