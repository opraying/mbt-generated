///|
/// java: androidx.wear.watchface.style.data.ListUserStyleSettingWireFormat
/// shell: name only
pub struct ListUserStyleSettingWireFormat(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ListUserStyleSettingWireFormat with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ListUserStyleSettingWireFormat with fn from_jobject(
  obj,
) {
  ListUserStyleSettingWireFormat(obj)
}

///|
pub impl @JniRuntime.JavaObject for ListUserStyleSettingWireFormat with fn static_class_name() {
  Some(b"androidx/wear/watchface/style/data/ListUserStyleSettingWireFormat")
}

///|
pub impl Eq for ListUserStyleSettingWireFormat with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ListUserStyleSettingWireFormat with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ListUserStyleSettingWireFormat with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ListUserStyleSettingWireFormat with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ListUserStyleSettingWireFormat with Eq::{equal, not_equal}

///|
pub extend ListUserStyleSettingWireFormat with Hash::{hash_combine, hash}

///|
pub extend ListUserStyleSettingWireFormat with Show::{output, to_string}

///|
pub impl @debug.Debug for ListUserStyleSettingWireFormat with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ListUserStyleSettingWireFormat",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ListUserStyleSettingWireFormat with @debug.Debug::{to_repr}

///|
pub(open) trait IsListUserStyleSettingWireFormat {
  fn as_list_user_style_setting_wire_format(Self) -> ListUserStyleSettingWireFormat
}

///|
pub impl IsListUserStyleSettingWireFormat for ListUserStyleSettingWireFormat with fn as_list_user_style_setting_wire_format(
  self,
) {
  self
}

///|
pub extend ListUserStyleSettingWireFormat with IsListUserStyleSettingWireFormat::{
  as_list_user_style_setting_wire_format,
}

///|
pub impl IsUserStyleSettingWireFormat for ListUserStyleSettingWireFormat with fn as_user_style_setting_wire_format(
  self,
) {
  UserStyleSettingWireFormat::from_jobject(self.0)
}

///|
pub extend ListUserStyleSettingWireFormat with IsUserStyleSettingWireFormat::{
  as_user_style_setting_wire_format,
}
