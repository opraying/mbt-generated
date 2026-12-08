///|
/// java: androidx.wear.protolayout.proto.LayoutElementProto$FontVariationSettingOrBuilder
/// shell: name only
pub struct LayoutElementProto_FontVariationSettingOrBuilder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LayoutElementProto_FontVariationSettingOrBuilder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementProto_FontVariationSettingOrBuilder with fn from_jobject(
  obj,
) {
  LayoutElementProto_FontVariationSettingOrBuilder(obj)
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementProto_FontVariationSettingOrBuilder with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/proto/LayoutElementProto$FontVariationSettingOrBuilder",
  )
}

///|
pub impl Eq for LayoutElementProto_FontVariationSettingOrBuilder with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for LayoutElementProto_FontVariationSettingOrBuilder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LayoutElementProto_FontVariationSettingOrBuilder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LayoutElementProto_FontVariationSettingOrBuilder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LayoutElementProto_FontVariationSettingOrBuilder with Eq::{
  equal,
  not_equal,
}

///|
pub extend LayoutElementProto_FontVariationSettingOrBuilder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend LayoutElementProto_FontVariationSettingOrBuilder with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for LayoutElementProto_FontVariationSettingOrBuilder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "LayoutElementProto_FontVariationSettingOrBuilder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LayoutElementProto_FontVariationSettingOrBuilder with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsLayoutElementProto_FontVariationSettingOrBuilder {
  fn as_layout_element_proto_font_variation_setting_or_builder(Self) -> LayoutElementProto_FontVariationSettingOrBuilder
}

///|
pub impl IsLayoutElementProto_FontVariationSettingOrBuilder for LayoutElementProto_FontVariationSettingOrBuilder with fn as_layout_element_proto_font_variation_setting_or_builder(
  self,
) {
  self
}

///|
pub extend LayoutElementProto_FontVariationSettingOrBuilder with IsLayoutElementProto_FontVariationSettingOrBuilder::{
  as_layout_element_proto_font_variation_setting_or_builder,
}
