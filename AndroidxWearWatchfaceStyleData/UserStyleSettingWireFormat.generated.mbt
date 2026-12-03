/// java: androidx.wear.watchface.style.data.UserStyleSettingWireFormat
/// shell: name only
pub struct UserStyleSettingWireFormat(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for UserStyleSettingWireFormat with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for UserStyleSettingWireFormat with from_jobject(obj) {
  UserStyleSettingWireFormat(obj)
}

pub impl @JniRuntime.JavaObject for UserStyleSettingWireFormat with static_class_name() {
  Some(b"androidx/wear/watchface/style/data/UserStyleSettingWireFormat")
}

pub impl Eq for UserStyleSettingWireFormat with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for UserStyleSettingWireFormat with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for UserStyleSettingWireFormat with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend UserStyleSettingWireFormat with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend UserStyleSettingWireFormat with Eq::{equal, not_equal}

pub extend UserStyleSettingWireFormat with Hash::{hash_combine, hash}

pub extend UserStyleSettingWireFormat with Show::{output, to_string}

pub impl @debug.Debug for UserStyleSettingWireFormat with to_repr(self) {
  @debug.Repr::opaque_("UserStyleSettingWireFormat", @debug.Repr::literal(self.0.to_string()))
}

pub extend UserStyleSettingWireFormat with @debug.Debug::{to_repr}

pub(open) trait IsUserStyleSettingWireFormat {
  as_user_style_setting_wire_format(Self) -> UserStyleSettingWireFormat
}

pub impl IsUserStyleSettingWireFormat for UserStyleSettingWireFormat with as_user_style_setting_wire_format(self) {
  self
}

pub extend UserStyleSettingWireFormat with IsUserStyleSettingWireFormat::{as_user_style_setting_wire_format}

