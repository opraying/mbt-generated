///|
/// java: androidx.wear.watchface.style.data.LongRangeUserStyleSettingWireFormat
/// shell: name only
pub struct LongRangeUserStyleSettingWireFormat(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LongRangeUserStyleSettingWireFormat with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LongRangeUserStyleSettingWireFormat with fn from_jobject(
  obj,
) {
  LongRangeUserStyleSettingWireFormat(obj)
}

///|
pub impl @JniRuntime.JavaObject for LongRangeUserStyleSettingWireFormat with fn static_class_name() {
  Some(
    b"androidx/wear/watchface/style/data/LongRangeUserStyleSettingWireFormat",
  )
}

///|
pub impl Eq for LongRangeUserStyleSettingWireFormat with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LongRangeUserStyleSettingWireFormat with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LongRangeUserStyleSettingWireFormat with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LongRangeUserStyleSettingWireFormat with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LongRangeUserStyleSettingWireFormat with Eq::{equal, not_equal}

///|
pub extend LongRangeUserStyleSettingWireFormat with Hash::{hash_combine, hash}

///|
pub extend LongRangeUserStyleSettingWireFormat with Show::{output, to_string}

///|
pub impl @debug.Debug for LongRangeUserStyleSettingWireFormat with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "LongRangeUserStyleSettingWireFormat",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LongRangeUserStyleSettingWireFormat with @debug.Debug::{to_repr}

///|
pub(open) trait IsLongRangeUserStyleSettingWireFormat {
  fn as_long_range_user_style_setting_wire_format(Self) -> LongRangeUserStyleSettingWireFormat
}

///|
pub impl IsLongRangeUserStyleSettingWireFormat for LongRangeUserStyleSettingWireFormat with fn as_long_range_user_style_setting_wire_format(
  self,
) {
  self
}

///|
pub extend LongRangeUserStyleSettingWireFormat with IsLongRangeUserStyleSettingWireFormat::{
  as_long_range_user_style_setting_wire_format,
}

///|
pub impl IsUserStyleSettingWireFormat for LongRangeUserStyleSettingWireFormat with fn as_user_style_setting_wire_format(
  self,
) {
  UserStyleSettingWireFormat::from_jobject(self.0)
}

///|
pub extend LongRangeUserStyleSettingWireFormat with IsUserStyleSettingWireFormat::{
  as_user_style_setting_wire_format,
}
