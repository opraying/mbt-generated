/// java: androidx.wear.protolayout.proto.LayoutElementProto$ContentScaleModeProp
/// shell: name only
pub struct LayoutElementProto_ContentScaleModeProp(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for LayoutElementProto_ContentScaleModeProp with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for LayoutElementProto_ContentScaleModeProp with from_jobject(obj) {
  LayoutElementProto_ContentScaleModeProp(obj)
}

pub impl @JniRuntime.JavaObject for LayoutElementProto_ContentScaleModeProp with static_class_name() {
  Some(b"androidx/wear/protolayout/proto/LayoutElementProto$ContentScaleModeProp")
}

pub impl Eq for LayoutElementProto_ContentScaleModeProp with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for LayoutElementProto_ContentScaleModeProp with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for LayoutElementProto_ContentScaleModeProp with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend LayoutElementProto_ContentScaleModeProp with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend LayoutElementProto_ContentScaleModeProp with Eq::{equal, not_equal}

pub extend LayoutElementProto_ContentScaleModeProp with Hash::{hash_combine, hash}

pub extend LayoutElementProto_ContentScaleModeProp with Show::{output, to_string}

pub impl @debug.Debug for LayoutElementProto_ContentScaleModeProp with to_repr(self) {
  @debug.Repr::opaque_("LayoutElementProto_ContentScaleModeProp", @debug.Repr::literal(self.0.to_string()))
}

pub extend LayoutElementProto_ContentScaleModeProp with @debug.Debug::{to_repr}

pub(open) trait IsLayoutElementProto_ContentScaleModeProp {
  as_layout_element_proto_content_scale_mode_prop(Self) -> LayoutElementProto_ContentScaleModeProp
}

pub impl IsLayoutElementProto_ContentScaleModeProp for LayoutElementProto_ContentScaleModeProp with as_layout_element_proto_content_scale_mode_prop(self) {
  self
}

pub extend LayoutElementProto_ContentScaleModeProp with IsLayoutElementProto_ContentScaleModeProp::{as_layout_element_proto_content_scale_mode_prop}

pub impl IsLayoutElementProto_ContentScaleModePropOrBuilder for LayoutElementProto_ContentScaleModeProp with as_layout_element_proto_content_scale_mode_prop_or_builder(self) {
  LayoutElementProto_ContentScaleModePropOrBuilder::from_jobject(self.0)
}

pub extend LayoutElementProto_ContentScaleModeProp with IsLayoutElementProto_ContentScaleModePropOrBuilder::{as_layout_element_proto_content_scale_mode_prop_or_builder}

