///|
/// java: androidx.wear.protolayout.proto.LayoutElementProto$FontFeatureSettingOrBuilder
/// shell: name only
pub struct LayoutElementProto_FontFeatureSettingOrBuilder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LayoutElementProto_FontFeatureSettingOrBuilder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementProto_FontFeatureSettingOrBuilder with fn from_jobject(
  obj,
) {
  LayoutElementProto_FontFeatureSettingOrBuilder(obj)
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementProto_FontFeatureSettingOrBuilder with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/proto/LayoutElementProto$FontFeatureSettingOrBuilder",
  )
}

///|
pub impl Eq for LayoutElementProto_FontFeatureSettingOrBuilder with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for LayoutElementProto_FontFeatureSettingOrBuilder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LayoutElementProto_FontFeatureSettingOrBuilder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LayoutElementProto_FontFeatureSettingOrBuilder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LayoutElementProto_FontFeatureSettingOrBuilder with Eq::{
  equal,
  not_equal,
}

///|
pub extend LayoutElementProto_FontFeatureSettingOrBuilder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend LayoutElementProto_FontFeatureSettingOrBuilder with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for LayoutElementProto_FontFeatureSettingOrBuilder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "LayoutElementProto_FontFeatureSettingOrBuilder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LayoutElementProto_FontFeatureSettingOrBuilder with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsLayoutElementProto_FontFeatureSettingOrBuilder {
  fn as_layout_element_proto_font_feature_setting_or_builder(Self) -> LayoutElementProto_FontFeatureSettingOrBuilder
}

///|
pub impl IsLayoutElementProto_FontFeatureSettingOrBuilder for LayoutElementProto_FontFeatureSettingOrBuilder with fn as_layout_element_proto_font_feature_setting_or_builder(
  self,
) {
  self
}

///|
pub extend LayoutElementProto_FontFeatureSettingOrBuilder with IsLayoutElementProto_FontFeatureSettingOrBuilder::{
  as_layout_element_proto_font_feature_setting_or_builder,
}
