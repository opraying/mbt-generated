///|
/// java: androidx.wear.protolayout.proto.LayoutElementProto$FontSetting
/// shell: name only
pub struct LayoutElementProto_FontSetting(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LayoutElementProto_FontSetting with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementProto_FontSetting with fn from_jobject(
  obj,
) {
  LayoutElementProto_FontSetting(obj)
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementProto_FontSetting with fn static_class_name() {
  Some(b"androidx/wear/protolayout/proto/LayoutElementProto$FontSetting")
}

///|
pub impl Eq for LayoutElementProto_FontSetting with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LayoutElementProto_FontSetting with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LayoutElementProto_FontSetting with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LayoutElementProto_FontSetting with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LayoutElementProto_FontSetting with Eq::{equal, not_equal}

///|
pub extend LayoutElementProto_FontSetting with Hash::{hash_combine, hash}

///|
pub extend LayoutElementProto_FontSetting with Show::{output, to_string}

///|
pub impl @debug.Debug for LayoutElementProto_FontSetting with fn to_repr(self) {
  @debug.Repr::opaque_(
    "LayoutElementProto_FontSetting",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LayoutElementProto_FontSetting with @debug.Debug::{to_repr}

///|
pub(open) trait IsLayoutElementProto_FontSetting {
  fn as_layout_element_proto_font_setting(Self) -> LayoutElementProto_FontSetting
}

///|
pub impl IsLayoutElementProto_FontSetting for LayoutElementProto_FontSetting with fn as_layout_element_proto_font_setting(
  self,
) {
  self
}

///|
pub extend LayoutElementProto_FontSetting with IsLayoutElementProto_FontSetting::{
  as_layout_element_proto_font_setting,
}

///|
pub impl IsLayoutElementProto_FontSettingOrBuilder for LayoutElementProto_FontSetting with fn as_layout_element_proto_font_setting_or_builder(
  self,
) {
  LayoutElementProto_FontSettingOrBuilder::from_jobject(self.0)
}

///|
pub extend LayoutElementProto_FontSetting with IsLayoutElementProto_FontSettingOrBuilder::{
  as_layout_element_proto_font_setting_or_builder,
}
