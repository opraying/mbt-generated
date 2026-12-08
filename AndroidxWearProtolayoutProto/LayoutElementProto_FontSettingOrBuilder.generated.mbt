///|
/// java: androidx.wear.protolayout.proto.LayoutElementProto$FontSettingOrBuilder
/// shell: name only
pub struct LayoutElementProto_FontSettingOrBuilder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LayoutElementProto_FontSettingOrBuilder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementProto_FontSettingOrBuilder with fn from_jobject(
  obj,
) {
  LayoutElementProto_FontSettingOrBuilder(obj)
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementProto_FontSettingOrBuilder with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/proto/LayoutElementProto$FontSettingOrBuilder",
  )
}

///|
pub impl Eq for LayoutElementProto_FontSettingOrBuilder with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for LayoutElementProto_FontSettingOrBuilder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LayoutElementProto_FontSettingOrBuilder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LayoutElementProto_FontSettingOrBuilder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LayoutElementProto_FontSettingOrBuilder with Eq::{equal, not_equal}

///|
pub extend LayoutElementProto_FontSettingOrBuilder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend LayoutElementProto_FontSettingOrBuilder with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for LayoutElementProto_FontSettingOrBuilder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "LayoutElementProto_FontSettingOrBuilder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LayoutElementProto_FontSettingOrBuilder with @debug.Debug::{to_repr}

///|
pub(open) trait IsLayoutElementProto_FontSettingOrBuilder {
  fn as_layout_element_proto_font_setting_or_builder(Self) -> LayoutElementProto_FontSettingOrBuilder
}

///|
pub impl IsLayoutElementProto_FontSettingOrBuilder for LayoutElementProto_FontSettingOrBuilder with fn as_layout_element_proto_font_setting_or_builder(
  self,
) {
  self
}

///|
pub extend LayoutElementProto_FontSettingOrBuilder with IsLayoutElementProto_FontSettingOrBuilder::{
  as_layout_element_proto_font_setting_or_builder,
}
