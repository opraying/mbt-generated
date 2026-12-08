///|
/// java: androidx.wear.watchface.style.data.CustomValueUserStyleSetting2WireFormat
/// shell: name only
pub struct CustomValueUserStyleSetting2WireFormat(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CustomValueUserStyleSetting2WireFormat with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CustomValueUserStyleSetting2WireFormat with fn from_jobject(
  obj,
) {
  CustomValueUserStyleSetting2WireFormat(obj)
}

///|
pub impl @JniRuntime.JavaObject for CustomValueUserStyleSetting2WireFormat with fn static_class_name() {
  Some(
    b"androidx/wear/watchface/style/data/CustomValueUserStyleSetting2WireFormat",
  )
}

///|
pub impl Eq for CustomValueUserStyleSetting2WireFormat with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for CustomValueUserStyleSetting2WireFormat with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CustomValueUserStyleSetting2WireFormat with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CustomValueUserStyleSetting2WireFormat with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CustomValueUserStyleSetting2WireFormat with Eq::{equal, not_equal}

///|
pub extend CustomValueUserStyleSetting2WireFormat with Hash::{
  hash_combine,
  hash,
}

///|
pub extend CustomValueUserStyleSetting2WireFormat with Show::{output, to_string}

///|
pub impl @debug.Debug for CustomValueUserStyleSetting2WireFormat with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "CustomValueUserStyleSetting2WireFormat",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CustomValueUserStyleSetting2WireFormat with @debug.Debug::{to_repr}

///|
pub(open) trait IsCustomValueUserStyleSetting2WireFormat {
  fn as_custom_value_user_style_setting2wire_format(Self) -> CustomValueUserStyleSetting2WireFormat
}

///|
pub impl IsCustomValueUserStyleSetting2WireFormat for CustomValueUserStyleSetting2WireFormat with fn as_custom_value_user_style_setting2wire_format(
  self,
) {
  self
}

///|
pub extend CustomValueUserStyleSetting2WireFormat with IsCustomValueUserStyleSetting2WireFormat::{
  as_custom_value_user_style_setting2wire_format,
}

///|
pub impl IsUserStyleSettingWireFormat for CustomValueUserStyleSetting2WireFormat with fn as_user_style_setting_wire_format(
  self,
) {
  UserStyleSettingWireFormat::from_jobject(self.0)
}

///|
pub extend CustomValueUserStyleSetting2WireFormat with IsUserStyleSettingWireFormat::{
  as_user_style_setting_wire_format,
}
