/// java: androidx.wear.protolayout.proto.LayoutElementProto$FontVariantPropOrBuilder
/// shell: name only
pub struct LayoutElementProto_FontVariantPropOrBuilder(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for LayoutElementProto_FontVariantPropOrBuilder with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for LayoutElementProto_FontVariantPropOrBuilder with from_jobject(obj) {
  LayoutElementProto_FontVariantPropOrBuilder(obj)
}

pub impl @JniRuntime.JavaObject for LayoutElementProto_FontVariantPropOrBuilder with static_class_name() {
  Some(b"androidx/wear/protolayout/proto/LayoutElementProto$FontVariantPropOrBuilder")
}

pub impl Eq for LayoutElementProto_FontVariantPropOrBuilder with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for LayoutElementProto_FontVariantPropOrBuilder with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for LayoutElementProto_FontVariantPropOrBuilder with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend LayoutElementProto_FontVariantPropOrBuilder with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend LayoutElementProto_FontVariantPropOrBuilder with Eq::{equal, not_equal}

pub extend LayoutElementProto_FontVariantPropOrBuilder with Hash::{hash_combine, hash}

pub extend LayoutElementProto_FontVariantPropOrBuilder with Show::{output, to_string}

pub impl @debug.Debug for LayoutElementProto_FontVariantPropOrBuilder with to_repr(self) {
  @debug.Repr::opaque_("LayoutElementProto_FontVariantPropOrBuilder", @debug.Repr::literal(self.0.to_string()))
}

pub extend LayoutElementProto_FontVariantPropOrBuilder with @debug.Debug::{to_repr}

pub(open) trait IsLayoutElementProto_FontVariantPropOrBuilder {
  as_layout_element_proto_font_variant_prop_or_builder(Self) -> LayoutElementProto_FontVariantPropOrBuilder
}

pub impl IsLayoutElementProto_FontVariantPropOrBuilder for LayoutElementProto_FontVariantPropOrBuilder with as_layout_element_proto_font_variant_prop_or_builder(self) {
  self
}

pub extend LayoutElementProto_FontVariantPropOrBuilder with IsLayoutElementProto_FontVariantPropOrBuilder::{as_layout_element_proto_font_variant_prop_or_builder}

