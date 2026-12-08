///|
/// java: androidx.wear.watchface.style.data.CustomValueUserStyleSettingWireFormat
/// shell: name only
pub struct CustomValueUserStyleSettingWireFormat(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CustomValueUserStyleSettingWireFormat with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CustomValueUserStyleSettingWireFormat with fn from_jobject(
  obj,
) {
  CustomValueUserStyleSettingWireFormat(obj)
}

///|
pub impl @JniRuntime.JavaObject for CustomValueUserStyleSettingWireFormat with fn static_class_name() {
  Some(
    b"androidx/wear/watchface/style/data/CustomValueUserStyleSettingWireFormat",
  )
}

///|
pub impl Eq for CustomValueUserStyleSettingWireFormat with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CustomValueUserStyleSettingWireFormat with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CustomValueUserStyleSettingWireFormat with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CustomValueUserStyleSettingWireFormat with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CustomValueUserStyleSettingWireFormat with Eq::{equal, not_equal}

///|
pub extend CustomValueUserStyleSettingWireFormat with Hash::{hash_combine, hash}

///|
pub extend CustomValueUserStyleSettingWireFormat with Show::{output, to_string}

///|
pub impl @debug.Debug for CustomValueUserStyleSettingWireFormat with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "CustomValueUserStyleSettingWireFormat",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CustomValueUserStyleSettingWireFormat with @debug.Debug::{to_repr}

///|
pub(open) trait IsCustomValueUserStyleSettingWireFormat {
  fn as_custom_value_user_style_setting_wire_format(Self) -> CustomValueUserStyleSettingWireFormat
}

///|
pub impl IsCustomValueUserStyleSettingWireFormat for CustomValueUserStyleSettingWireFormat with fn as_custom_value_user_style_setting_wire_format(
  self,
) {
  self
}

///|
pub extend CustomValueUserStyleSettingWireFormat with IsCustomValueUserStyleSettingWireFormat::{
  as_custom_value_user_style_setting_wire_format,
}

///|
pub impl IsUserStyleSettingWireFormat for CustomValueUserStyleSettingWireFormat with fn as_user_style_setting_wire_format(
  self,
) {
  UserStyleSettingWireFormat::from_jobject(self.0)
}

///|
pub extend CustomValueUserStyleSettingWireFormat with IsUserStyleSettingWireFormat::{
  as_user_style_setting_wire_format,
}
