///|
/// Provides a contract for platform-supported Settings `android.app.slice.Slice Slices`.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/provider/SettingsSlicesContract>
/// java: android.provider.SettingsSlicesContract
pub struct SettingsSlicesContract(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SettingsSlicesContract with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SettingsSlicesContract with fn from_jobject(
  obj,
) {
  SettingsSlicesContract(obj)
}

///|
pub impl @JniRuntime.JavaObject for SettingsSlicesContract with fn static_class_name() {
  Some(b"android/provider/SettingsSlicesContract")
}

///|
pub impl Eq for SettingsSlicesContract with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SettingsSlicesContract with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SettingsSlicesContract with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SettingsSlicesContract with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SettingsSlicesContract with Eq::{equal, not_equal}

///|
pub extend SettingsSlicesContract with Hash::{hash_combine, hash}

///|
pub extend SettingsSlicesContract with Show::{output, to_string}

///|
pub impl @debug.Debug for SettingsSlicesContract with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SettingsSlicesContract",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SettingsSlicesContract with @debug.Debug::{to_repr}

///|
pub(open) trait IsSettingsSlicesContract {
  fn as_settings_slices_contract(Self) -> SettingsSlicesContract
}

///|
pub impl IsSettingsSlicesContract for SettingsSlicesContract with fn as_settings_slices_contract(
  self,
) {
  self
}

///|
pub extend SettingsSlicesContract with IsSettingsSlicesContract::{
  as_settings_slices_contract,
}

///|
pub impl @JavaLang.IsObject for SettingsSlicesContract with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SettingsSlicesContract with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/provider/SettingsSlicesContract#AUTHORITY>
pub const SettingsSlicesContract_AUTHORITY : String = "android.settings.slices"

///|
let f_settings_slices_contract__base_uri : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/provider/SettingsSlicesContract", b"BASE_URI", b"Landroid/net/Uri;",
  true,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/provider/SettingsSlicesContract#BASE_URI>
pub fn SettingsSlicesContract::get_base_uri() -> @AndroidNet.Uri? raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  match f_settings_slices_contract__base_uri.get_static_obj() {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
pub fn SettingsSlicesContract::base_uri_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
/// Docs: <https://developer.android.com/reference/android/provider/SettingsSlicesContract#KEY_AIRPLANE_MODE>
pub const SettingsSlicesContract_KEY_AIRPLANE_MODE : String = "airplane_mode"

///|
/// Docs: <https://developer.android.com/reference/android/provider/SettingsSlicesContract#KEY_BATTERY_SAVER>
pub const SettingsSlicesContract_KEY_BATTERY_SAVER : String = "battery_saver"

///|
/// Docs: <https://developer.android.com/reference/android/provider/SettingsSlicesContract#KEY_BLUETOOTH>
pub const SettingsSlicesContract_KEY_BLUETOOTH : String = "bluetooth"

///|
/// Docs: <https://developer.android.com/reference/android/provider/SettingsSlicesContract#KEY_LOCATION>
pub const SettingsSlicesContract_KEY_LOCATION : String = "location"

///|
/// Docs: <https://developer.android.com/reference/android/provider/SettingsSlicesContract#KEY_WIFI>
pub const SettingsSlicesContract_KEY_WIFI : String = "wifi"

///|
/// Docs: <https://developer.android.com/reference/android/provider/SettingsSlicesContract#PATH_SETTING_ACTION>
pub const SettingsSlicesContract_PATH_SETTING_ACTION : String = "action"

///|
/// Docs: <https://developer.android.com/reference/android/provider/SettingsSlicesContract#PATH_SETTING_INTENT>
pub const SettingsSlicesContract_PATH_SETTING_INTENT : String = "intent"

///|
pub fn[T : @JniRuntime.JavaObject] SettingsSlicesContract::cast(
  obj : T,
) -> SettingsSlicesContract? {
  @JniRuntime.cast(obj.as_jobject())
}
