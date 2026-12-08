///|
/// java: androidx.wear.watchface.style.data.ComplicationsUserStyleSettingWireFormat
/// shell: name only
pub struct ComplicationsUserStyleSettingWireFormat(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ComplicationsUserStyleSettingWireFormat with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ComplicationsUserStyleSettingWireFormat with fn from_jobject(
  obj,
) {
  ComplicationsUserStyleSettingWireFormat(obj)
}

///|
pub impl @JniRuntime.JavaObject for ComplicationsUserStyleSettingWireFormat with fn static_class_name() {
  Some(
    b"androidx/wear/watchface/style/data/ComplicationsUserStyleSettingWireFormat",
  )
}

///|
pub impl Eq for ComplicationsUserStyleSettingWireFormat with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for ComplicationsUserStyleSettingWireFormat with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ComplicationsUserStyleSettingWireFormat with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ComplicationsUserStyleSettingWireFormat with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ComplicationsUserStyleSettingWireFormat with Eq::{equal, not_equal}

///|
pub extend ComplicationsUserStyleSettingWireFormat with Hash::{
  hash_combine,
  hash,
}

///|
pub extend ComplicationsUserStyleSettingWireFormat with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for ComplicationsUserStyleSettingWireFormat with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ComplicationsUserStyleSettingWireFormat",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ComplicationsUserStyleSettingWireFormat with @debug.Debug::{to_repr}

///|
pub(open) trait IsComplicationsUserStyleSettingWireFormat {
  fn as_complications_user_style_setting_wire_format(Self) -> ComplicationsUserStyleSettingWireFormat
}

///|
pub impl IsComplicationsUserStyleSettingWireFormat for ComplicationsUserStyleSettingWireFormat with fn as_complications_user_style_setting_wire_format(
  self,
) {
  self
}

///|
pub extend ComplicationsUserStyleSettingWireFormat with IsComplicationsUserStyleSettingWireFormat::{
  as_complications_user_style_setting_wire_format,
}

///|
pub impl IsUserStyleSettingWireFormat for ComplicationsUserStyleSettingWireFormat with fn as_user_style_setting_wire_format(
  self,
) {
  UserStyleSettingWireFormat::from_jobject(self.0)
}

///|
pub extend ComplicationsUserStyleSettingWireFormat with IsUserStyleSettingWireFormat::{
  as_user_style_setting_wire_format,
}
