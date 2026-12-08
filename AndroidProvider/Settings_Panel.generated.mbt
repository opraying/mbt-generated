///|
/// A Settings panel is floating UI that contains a fixed subset of settings to address a particular user problem.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/provider/Settings.Panel>
/// java: android.provider.Settings$Panel
pub struct Settings_Panel(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Settings_Panel with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Settings_Panel with fn from_jobject(obj) {
  Settings_Panel(obj)
}

///|
pub impl @JniRuntime.JavaObject for Settings_Panel with fn static_class_name() {
  Some(b"android/provider/Settings$Panel")
}

///|
pub impl Eq for Settings_Panel with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Settings_Panel with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Settings_Panel with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Settings_Panel with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Settings_Panel with Eq::{equal, not_equal}

///|
pub extend Settings_Panel with Hash::{hash_combine, hash}

///|
pub extend Settings_Panel with Show::{output, to_string}

///|
pub impl @debug.Debug for Settings_Panel with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Settings_Panel",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Settings_Panel with @debug.Debug::{to_repr}

///|
pub(open) trait IsSettings_Panel {
  fn as_settings_panel(Self) -> Settings_Panel
}

///|
pub impl IsSettings_Panel for Settings_Panel with fn as_settings_panel(self) {
  self
}

///|
pub extend Settings_Panel with IsSettings_Panel::{as_settings_panel}

///|
pub impl @JavaLang.IsObject for Settings_Panel with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Settings_Panel with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.Panel#ACTION_INTERNET_CONNECTIVITY>
pub const Settings_Panel_ACTION_INTERNET_CONNECTIVITY : String = "android.settings.panel.action.INTERNET_CONNECTIVITY"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.Panel#ACTION_NFC>
pub const Settings_Panel_ACTION_NFC : String = "android.settings.panel.action.NFC"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.Panel#ACTION_VOLUME>
pub const Settings_Panel_ACTION_VOLUME : String = "android.settings.panel.action.VOLUME"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.Panel#ACTION_WIFI>
pub const Settings_Panel_ACTION_WIFI : String = "android.settings.panel.action.WIFI"

///|
pub fn[T : @JniRuntime.JavaObject] Settings_Panel::cast(
  obj : T,
) -> Settings_Panel? {
  @JniRuntime.cast(obj.as_jobject())
}
