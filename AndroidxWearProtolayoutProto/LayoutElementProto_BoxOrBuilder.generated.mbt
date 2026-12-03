/// java: androidx.wear.protolayout.proto.LayoutElementProto$BoxOrBuilder
/// shell: name only
pub struct LayoutElementProto_BoxOrBuilder(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for LayoutElementProto_BoxOrBuilder with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for LayoutElementProto_BoxOrBuilder with from_jobject(obj) {
  LayoutElementProto_BoxOrBuilder(obj)
}

pub impl @JniRuntime.JavaObject for LayoutElementProto_BoxOrBuilder with static_class_name() {
  Some(b"androidx/wear/protolayout/proto/LayoutElementProto$BoxOrBuilder")
}

pub impl Eq for LayoutElementProto_BoxOrBuilder with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for LayoutElementProto_BoxOrBuilder with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for LayoutElementProto_BoxOrBuilder with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend LayoutElementProto_BoxOrBuilder with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend LayoutElementProto_BoxOrBuilder with Eq::{equal, not_equal}

pub extend LayoutElementProto_BoxOrBuilder with Hash::{hash_combine, hash}

pub extend LayoutElementProto_BoxOrBuilder with Show::{output, to_string}

pub impl @debug.Debug for LayoutElementProto_BoxOrBuilder with to_repr(self) {
  @debug.Repr::opaque_("LayoutElementProto_BoxOrBuilder", @debug.Repr::literal(self.0.to_string()))
}

pub extend LayoutElementProto_BoxOrBuilder with @debug.Debug::{to_repr}

pub(open) trait IsLayoutElementProto_BoxOrBuilder {
  as_layout_element_proto_box_or_builder(Self) -> LayoutElementProto_BoxOrBuilder
}

pub impl IsLayoutElementProto_BoxOrBuilder for LayoutElementProto_BoxOrBuilder with as_layout_element_proto_box_or_builder(self) {
  self
}

pub extend LayoutElementProto_BoxOrBuilder with IsLayoutElementProto_BoxOrBuilder::{as_layout_element_proto_box_or_builder}

