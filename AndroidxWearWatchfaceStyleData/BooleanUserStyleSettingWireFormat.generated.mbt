///|
/// java: androidx.wear.watchface.style.data.BooleanUserStyleSettingWireFormat
/// shell: name only
pub struct BooleanUserStyleSettingWireFormat(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for BooleanUserStyleSettingWireFormat with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for BooleanUserStyleSettingWireFormat with fn from_jobject(
  obj,
) {
  BooleanUserStyleSettingWireFormat(obj)
}

///|
pub impl @JniRuntime.JavaObject for BooleanUserStyleSettingWireFormat with fn static_class_name() {
  Some(b"androidx/wear/watchface/style/data/BooleanUserStyleSettingWireFormat")
}

///|
pub impl Eq for BooleanUserStyleSettingWireFormat with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for BooleanUserStyleSettingWireFormat with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for BooleanUserStyleSettingWireFormat with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend BooleanUserStyleSettingWireFormat with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend BooleanUserStyleSettingWireFormat with Eq::{equal, not_equal}

///|
pub extend BooleanUserStyleSettingWireFormat with Hash::{hash_combine, hash}

///|
pub extend BooleanUserStyleSettingWireFormat with Show::{output, to_string}

///|
pub impl @debug.Debug for BooleanUserStyleSettingWireFormat with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "BooleanUserStyleSettingWireFormat",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend BooleanUserStyleSettingWireFormat with @debug.Debug::{to_repr}

///|
pub(open) trait IsBooleanUserStyleSettingWireFormat {
  fn as_boolean_user_style_setting_wire_format(Self) -> BooleanUserStyleSettingWireFormat
}

///|
pub impl IsBooleanUserStyleSettingWireFormat for BooleanUserStyleSettingWireFormat with fn as_boolean_user_style_setting_wire_format(
  self,
) {
  self
}

///|
pub extend BooleanUserStyleSettingWireFormat with IsBooleanUserStyleSettingWireFormat::{
  as_boolean_user_style_setting_wire_format,
}

///|
pub impl IsUserStyleSettingWireFormat for BooleanUserStyleSettingWireFormat with fn as_user_style_setting_wire_format(
  self,
) {
  UserStyleSettingWireFormat::from_jobject(self.0)
}

///|
pub extend BooleanUserStyleSettingWireFormat with IsUserStyleSettingWireFormat::{
  as_user_style_setting_wire_format,
}
