///|
/// java: androidx.wear.watchface.style.data.DoubleRangeUserStyleSettingWireFormat
/// shell: name only
pub struct DoubleRangeUserStyleSettingWireFormat(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DoubleRangeUserStyleSettingWireFormat with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DoubleRangeUserStyleSettingWireFormat with fn from_jobject(
  obj,
) {
  DoubleRangeUserStyleSettingWireFormat(obj)
}

///|
pub impl @JniRuntime.JavaObject for DoubleRangeUserStyleSettingWireFormat with fn static_class_name() {
  Some(
    b"androidx/wear/watchface/style/data/DoubleRangeUserStyleSettingWireFormat",
  )
}

///|
pub impl Eq for DoubleRangeUserStyleSettingWireFormat with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DoubleRangeUserStyleSettingWireFormat with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DoubleRangeUserStyleSettingWireFormat with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DoubleRangeUserStyleSettingWireFormat with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DoubleRangeUserStyleSettingWireFormat with Eq::{equal, not_equal}

///|
pub extend DoubleRangeUserStyleSettingWireFormat with Hash::{hash_combine, hash}

///|
pub extend DoubleRangeUserStyleSettingWireFormat with Show::{output, to_string}

///|
pub impl @debug.Debug for DoubleRangeUserStyleSettingWireFormat with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "DoubleRangeUserStyleSettingWireFormat",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DoubleRangeUserStyleSettingWireFormat with @debug.Debug::{to_repr}

///|
pub(open) trait IsDoubleRangeUserStyleSettingWireFormat {
  fn as_double_range_user_style_setting_wire_format(Self) -> DoubleRangeUserStyleSettingWireFormat
}

///|
pub impl IsDoubleRangeUserStyleSettingWireFormat for DoubleRangeUserStyleSettingWireFormat with fn as_double_range_user_style_setting_wire_format(
  self,
) {
  self
}

///|
pub extend DoubleRangeUserStyleSettingWireFormat with IsDoubleRangeUserStyleSettingWireFormat::{
  as_double_range_user_style_setting_wire_format,
}

///|
pub impl IsUserStyleSettingWireFormat for DoubleRangeUserStyleSettingWireFormat with fn as_user_style_setting_wire_format(
  self,
) {
  UserStyleSettingWireFormat::from_jobject(self.0)
}

///|
pub extend DoubleRangeUserStyleSettingWireFormat with IsUserStyleSettingWireFormat::{
  as_user_style_setting_wire_format,
}
