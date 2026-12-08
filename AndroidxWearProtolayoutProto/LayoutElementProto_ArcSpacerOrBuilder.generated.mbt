///|
/// java: androidx.wear.protolayout.proto.LayoutElementProto$ArcSpacerOrBuilder
/// shell: name only
pub struct LayoutElementProto_ArcSpacerOrBuilder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LayoutElementProto_ArcSpacerOrBuilder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementProto_ArcSpacerOrBuilder with fn from_jobject(
  obj,
) {
  LayoutElementProto_ArcSpacerOrBuilder(obj)
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementProto_ArcSpacerOrBuilder with fn static_class_name() {
  Some(b"androidx/wear/protolayout/proto/LayoutElementProto$ArcSpacerOrBuilder")
}

///|
pub impl Eq for LayoutElementProto_ArcSpacerOrBuilder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LayoutElementProto_ArcSpacerOrBuilder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LayoutElementProto_ArcSpacerOrBuilder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LayoutElementProto_ArcSpacerOrBuilder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LayoutElementProto_ArcSpacerOrBuilder with Eq::{equal, not_equal}

///|
pub extend LayoutElementProto_ArcSpacerOrBuilder with Hash::{hash_combine, hash}

///|
pub extend LayoutElementProto_ArcSpacerOrBuilder with Show::{output, to_string}

///|
pub impl @debug.Debug for LayoutElementProto_ArcSpacerOrBuilder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "LayoutElementProto_ArcSpacerOrBuilder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LayoutElementProto_ArcSpacerOrBuilder with @debug.Debug::{to_repr}

///|
pub(open) trait IsLayoutElementProto_ArcSpacerOrBuilder {
  fn as_layout_element_proto_arc_spacer_or_builder(Self) -> LayoutElementProto_ArcSpacerOrBuilder
}

///|
pub impl IsLayoutElementProto_ArcSpacerOrBuilder for LayoutElementProto_ArcSpacerOrBuilder with fn as_layout_element_proto_arc_spacer_or_builder(
  self,
) {
  self
}

///|
pub extend LayoutElementProto_ArcSpacerOrBuilder with IsLayoutElementProto_ArcSpacerOrBuilder::{
  as_layout_element_proto_arc_spacer_or_builder,
}
