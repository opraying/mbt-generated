/// java: androidx.wear.protolayout.proto.LayoutElementProto$Box
/// shell: name only
pub struct LayoutElementProto_Box(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for LayoutElementProto_Box with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for LayoutElementProto_Box with from_jobject(obj) {
  LayoutElementProto_Box(obj)
}

pub impl @JniRuntime.JavaObject for LayoutElementProto_Box with static_class_name() {
  Some(b"androidx/wear/protolayout/proto/LayoutElementProto$Box")
}

pub impl Eq for LayoutElementProto_Box with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for LayoutElementProto_Box with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for LayoutElementProto_Box with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend LayoutElementProto_Box with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend LayoutElementProto_Box with Eq::{equal, not_equal}

pub extend LayoutElementProto_Box with Hash::{hash_combine, hash}

pub extend LayoutElementProto_Box with Show::{output, to_string}

pub impl @debug.Debug for LayoutElementProto_Box with to_repr(self) {
  @debug.Repr::opaque_("LayoutElementProto_Box", @debug.Repr::literal(self.0.to_string()))
}

pub extend LayoutElementProto_Box with @debug.Debug::{to_repr}

pub(open) trait IsLayoutElementProto_Box {
  as_layout_element_proto_box(Self) -> LayoutElementProto_Box
}

pub impl IsLayoutElementProto_Box for LayoutElementProto_Box with as_layout_element_proto_box(self) {
  self
}

pub extend LayoutElementProto_Box with IsLayoutElementProto_Box::{as_layout_element_proto_box}

pub impl IsLayoutElementProto_BoxOrBuilder for LayoutElementProto_Box with as_layout_element_proto_box_or_builder(self) {
  LayoutElementProto_BoxOrBuilder::from_jobject(self.0)
}

pub extend LayoutElementProto_Box with IsLayoutElementProto_BoxOrBuilder::{as_layout_element_proto_box_or_builder}

