/// java: androidx.wear.protolayout.proto.LayoutElementProto$ArcLayoutElement
/// shell: name only
pub struct LayoutElementProto_ArcLayoutElement(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for LayoutElementProto_ArcLayoutElement with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for LayoutElementProto_ArcLayoutElement with from_jobject(obj) {
  LayoutElementProto_ArcLayoutElement(obj)
}

pub impl @JniRuntime.JavaObject for LayoutElementProto_ArcLayoutElement with static_class_name() {
  Some(b"androidx/wear/protolayout/proto/LayoutElementProto$ArcLayoutElement")
}

pub impl Eq for LayoutElementProto_ArcLayoutElement with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for LayoutElementProto_ArcLayoutElement with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for LayoutElementProto_ArcLayoutElement with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend LayoutElementProto_ArcLayoutElement with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend LayoutElementProto_ArcLayoutElement with Eq::{equal, not_equal}

pub extend LayoutElementProto_ArcLayoutElement with Hash::{hash_combine, hash}

pub extend LayoutElementProto_ArcLayoutElement with Show::{output, to_string}

pub impl @debug.Debug for LayoutElementProto_ArcLayoutElement with to_repr(self) {
  @debug.Repr::opaque_("LayoutElementProto_ArcLayoutElement", @debug.Repr::literal(self.0.to_string()))
}

pub extend LayoutElementProto_ArcLayoutElement with @debug.Debug::{to_repr}

pub(open) trait IsLayoutElementProto_ArcLayoutElement {
  as_layout_element_proto_arc_layout_element(Self) -> LayoutElementProto_ArcLayoutElement
}

pub impl IsLayoutElementProto_ArcLayoutElement for LayoutElementProto_ArcLayoutElement with as_layout_element_proto_arc_layout_element(self) {
  self
}

pub extend LayoutElementProto_ArcLayoutElement with IsLayoutElementProto_ArcLayoutElement::{as_layout_element_proto_arc_layout_element}

pub impl IsLayoutElementProto_ArcLayoutElementOrBuilder for LayoutElementProto_ArcLayoutElement with as_layout_element_proto_arc_layout_element_or_builder(self) {
  LayoutElementProto_ArcLayoutElementOrBuilder::from_jobject(self.0)
}

pub extend LayoutElementProto_ArcLayoutElement with IsLayoutElementProto_ArcLayoutElementOrBuilder::{as_layout_element_proto_arc_layout_element_or_builder}

