///|
/// Secure system settings, containing system preferences that applications can read but are not allowed to write.
/// Docs: <https://developer.android.com/reference/android/provider/Settings.Secure>
/// java: android.provider.Settings$Secure
pub struct Settings_Secure(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Settings_Secure with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Settings_Secure with fn from_jobject(obj) {
  Settings_Secure(obj)
}

///|
pub impl @JniRuntime.JavaObject for Settings_Secure with fn static_class_name() {
  Some(b"android/provider/Settings$Secure")
}

///|
pub impl Eq for Settings_Secure with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Settings_Secure with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Settings_Secure with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Settings_Secure with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Settings_Secure with Eq::{equal, not_equal}

///|
pub extend Settings_Secure with Hash::{hash_combine, hash}

///|
pub extend Settings_Secure with Show::{output, to_string}

///|
pub impl @debug.Debug for Settings_Secure with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Settings_Secure",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Settings_Secure with @debug.Debug::{to_repr}

///|
pub(open) trait IsSettings_Secure {
  fn as_settings_secure(Self) -> Settings_Secure
}

///|
pub impl IsSettings_Secure for Settings_Secure with fn as_settings_secure(self) {
  self
}

///|
pub extend Settings_Secure with IsSettings_Secure::{as_settings_secure}

///|
pub impl IsBaseColumns for Settings_Secure with fn as_base_columns(self) {
  BaseColumns::from_jobject(self.0)
}

///|
pub extend Settings_Secure with IsBaseColumns::{as_base_columns}

///|
pub impl IsSettings_NameValueTable for Settings_Secure with fn as_settings_name_value_table(
  self,
) {
  Settings_NameValueTable::from_jobject(self.0)
}

///|
pub extend Settings_Secure with IsSettings_NameValueTable::{
  as_settings_name_value_table,
}

///|
pub impl @JavaLang.IsObject for Settings_Secure with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Settings_Secure with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.Secure#ACCESSIBILITY_DISPLAY_INVERSION_ENABLED>
pub const Settings_Secure_ACCESSIBILITY_DISPLAY_INVERSION_ENABLED : String = "accessibility_display_inversion_enabled"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.Secure#ACCESSIBILITY_ENABLED>
pub const Settings_Secure_ACCESSIBILITY_ENABLED : String = "accessibility_enabled"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.Secure#ACCESSIBILITY_SPEAK_PASSWORD>
pub const Settings_Secure_ACCESSIBILITY_SPEAK_PASSWORD : String = "speak_password"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.Secure#ADB_ENABLED>
pub const Settings_Secure_ADB_ENABLED : String = "adb_enabled"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.Secure#ALLOWED_GEOLOCATION_ORIGINS>
pub const Settings_Secure_ALLOWED_GEOLOCATION_ORIGINS : String = "allowed_geolocation_origins"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.Secure#ALLOW_MOCK_LOCATION>
pub const Settings_Secure_ALLOW_MOCK_LOCATION : String = "mock_location"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.Secure#ANDROID_ID>
pub const Settings_Secure_ANDROID_ID : String = "android_id"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.Secure#BACKGROUND_DATA>
pub const Settings_Secure_BACKGROUND_DATA : String = "background_data"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.Secure#BLUETOOTH_ON>
pub const Settings_Secure_BLUETOOTH_ON : String = "bluetooth_on"

///|
let f_settings_secure__content_uri : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/provider/Settings$Secure", b"CONTENT_URI", b"Landroid/net/Uri;", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.Secure#CONTENT_URI>
pub fn Settings_Secure::get_content_uri() -> @AndroidNet.Uri? {
  match f_settings_secure__content_uri.get_static_obj() {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.Secure#DATA_ROAMING>
pub const Settings_Secure_DATA_ROAMING : String = "data_roaming"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.Secure#DEFAULT_INPUT_METHOD>
pub const Settings_Secure_DEFAULT_INPUT_METHOD : String = "default_input_method"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.Secure#DEVELOPMENT_SETTINGS_ENABLED>
pub const Settings_Secure_DEVELOPMENT_SETTINGS_ENABLED : String = "development_settings_enabled"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.Secure#DEVICE_PROVISIONED>
pub const Settings_Secure_DEVICE_PROVISIONED : String = "device_provisioned"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.Secure#ENABLED_ACCESSIBILITY_SERVICES>
pub const Settings_Secure_ENABLED_ACCESSIBILITY_SERVICES : String = "enabled_accessibility_services"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.Secure#ENABLED_INPUT_METHODS>
pub const Settings_Secure_ENABLED_INPUT_METHODS : String = "enabled_input_methods"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.Secure#HTTP_PROXY>
pub const Settings_Secure_HTTP_PROXY : String = "http_proxy"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.Secure#INPUT_METHOD_SELECTOR_VISIBILITY>
pub const Settings_Secure_INPUT_METHOD_SELECTOR_VISIBILITY : String = "input_method_selector_visibility"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.Secure#INSTALL_NON_MARKET_APPS>
pub const Settings_Secure_INSTALL_NON_MARKET_APPS : String = "install_non_market_apps"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.Secure#LOCATION_MODE>
pub const Settings_Secure_LOCATION_MODE : String = "location_mode"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.Secure#LOCATION_MODE_BATTERY_SAVING>
pub const Settings_Secure_LOCATION_MODE_BATTERY_SAVING : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.Secure#LOCATION_MODE_HIGH_ACCURACY>
pub const Settings_Secure_LOCATION_MODE_HIGH_ACCURACY : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.Secure#LOCATION_MODE_OFF>
pub const Settings_Secure_LOCATION_MODE_OFF : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.Secure#LOCATION_MODE_SENSORS_ONLY>
pub const Settings_Secure_LOCATION_MODE_SENSORS_ONLY : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.Secure#LOCATION_PROVIDERS_ALLOWED>
pub const Settings_Secure_LOCATION_PROVIDERS_ALLOWED : String = "location_providers_allowed"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.Secure#LOCK_PATTERN_ENABLED>
pub const Settings_Secure_LOCK_PATTERN_ENABLED : String = "lock_pattern_autolock"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.Secure#LOCK_PATTERN_TACTILE_FEEDBACK_ENABLED>
pub const Settings_Secure_LOCK_PATTERN_TACTILE_FEEDBACK_ENABLED : String = "lock_pattern_tactile_feedback_enabled"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.Secure#LOCK_PATTERN_VISIBLE>
pub const Settings_Secure_LOCK_PATTERN_VISIBLE : String = "lock_pattern_visible_pattern"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.Secure#LOGGING_ID>
pub const Settings_Secure_LOGGING_ID : String = "logging_id"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.Secure#NETWORK_PREFERENCE>
pub const Settings_Secure_NETWORK_PREFERENCE : String = "network_preference"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.Secure#PARENTAL_CONTROL_ENABLED>
pub const Settings_Secure_PARENTAL_CONTROL_ENABLED : String = "parental_control_enabled"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.Secure#PARENTAL_CONTROL_LAST_UPDATE>
pub const Settings_Secure_PARENTAL_CONTROL_LAST_UPDATE : String = "parental_control_last_update"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.Secure#PARENTAL_CONTROL_REDIRECT_URL>
pub const Settings_Secure_PARENTAL_CONTROL_REDIRECT_URL : String = "parental_control_redirect_url"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.Secure#RTT_CALLING_MODE>
pub const Settings_Secure_RTT_CALLING_MODE : String = "rtt_calling_mode"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.Secure#SECURE_FRP_MODE>
pub const Settings_Secure_SECURE_FRP_MODE : String = "secure_frp_mode"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.Secure#SELECTED_INPUT_METHOD_SUBTYPE>
pub const Settings_Secure_SELECTED_INPUT_METHOD_SUBTYPE : String = "selected_input_method_subtype"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.Secure#SETTINGS_CLASSNAME>
pub const Settings_Secure_SETTINGS_CLASSNAME : String = "settings_classname"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.Secure#SKIP_FIRST_USE_HINTS>
pub const Settings_Secure_SKIP_FIRST_USE_HINTS : String = "skip_first_use_hints"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.Secure#TOUCH_EXPLORATION_ENABLED>
pub const Settings_Secure_TOUCH_EXPLORATION_ENABLED : String = "touch_exploration_enabled"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.Secure#TTS_DEFAULT_COUNTRY>
pub const Settings_Secure_TTS_DEFAULT_COUNTRY : String = "tts_default_country"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.Secure#TTS_DEFAULT_LANG>
pub const Settings_Secure_TTS_DEFAULT_LANG : String = "tts_default_lang"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.Secure#TTS_DEFAULT_PITCH>
pub const Settings_Secure_TTS_DEFAULT_PITCH : String = "tts_default_pitch"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.Secure#TTS_DEFAULT_RATE>
pub const Settings_Secure_TTS_DEFAULT_RATE : String = "tts_default_rate"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.Secure#TTS_DEFAULT_SYNTH>
pub const Settings_Secure_TTS_DEFAULT_SYNTH : String = "tts_default_synth"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.Secure#TTS_DEFAULT_VARIANT>
pub const Settings_Secure_TTS_DEFAULT_VARIANT : String = "tts_default_variant"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.Secure#TTS_ENABLED_PLUGINS>
pub const Settings_Secure_TTS_ENABLED_PLUGINS : String = "tts_enabled_plugins"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.Secure#TTS_USE_DEFAULTS>
pub const Settings_Secure_TTS_USE_DEFAULTS : String = "tts_use_defaults"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.Secure#USB_MASS_STORAGE_ENABLED>
pub const Settings_Secure_USB_MASS_STORAGE_ENABLED : String = "usb_mass_storage_enabled"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.Secure#USE_GOOGLE_MAIL>
pub const Settings_Secure_USE_GOOGLE_MAIL : String = "use_google_mail"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.Secure#WIFI_MAX_DHCP_RETRY_COUNT>
pub const Settings_Secure_WIFI_MAX_DHCP_RETRY_COUNT : String = "wifi_max_dhcp_retry_count"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.Secure#WIFI_MOBILE_DATA_TRANSITION_WAKELOCK_TIMEOUT_MS>
pub const Settings_Secure_WIFI_MOBILE_DATA_TRANSITION_WAKELOCK_TIMEOUT_MS : String = "wifi_mobile_data_transition_wakelock_timeout_ms"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.Secure#WIFI_NETWORKS_AVAILABLE_NOTIFICATION_ON>
pub const Settings_Secure_WIFI_NETWORKS_AVAILABLE_NOTIFICATION_ON : String = "wifi_networks_available_notification_on"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.Secure#WIFI_NETWORKS_AVAILABLE_REPEAT_DELAY>
pub const Settings_Secure_WIFI_NETWORKS_AVAILABLE_REPEAT_DELAY : String = "wifi_networks_available_repeat_delay"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.Secure#WIFI_NUM_OPEN_NETWORKS_KEPT>
pub const Settings_Secure_WIFI_NUM_OPEN_NETWORKS_KEPT : String = "wifi_num_open_networks_kept"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.Secure#WIFI_ON>
pub const Settings_Secure_WIFI_ON : String = "wifi_on"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.Secure#WIFI_WATCHDOG_ACCEPTABLE_PACKET_LOSS_PERCENTAGE>
pub const Settings_Secure_WIFI_WATCHDOG_ACCEPTABLE_PACKET_LOSS_PERCENTAGE : String = "wifi_watchdog_acceptable_packet_loss_percentage"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.Secure#WIFI_WATCHDOG_AP_COUNT>
pub const Settings_Secure_WIFI_WATCHDOG_AP_COUNT : String = "wifi_watchdog_ap_count"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.Secure#WIFI_WATCHDOG_BACKGROUND_CHECK_DELAY_MS>
pub const Settings_Secure_WIFI_WATCHDOG_BACKGROUND_CHECK_DELAY_MS : String = "wifi_watchdog_background_check_delay_ms"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.Secure#WIFI_WATCHDOG_BACKGROUND_CHECK_ENABLED>
pub const Settings_Secure_WIFI_WATCHDOG_BACKGROUND_CHECK_ENABLED : String = "wifi_watchdog_background_check_enabled"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.Secure#WIFI_WATCHDOG_BACKGROUND_CHECK_TIMEOUT_MS>
pub const Settings_Secure_WIFI_WATCHDOG_BACKGROUND_CHECK_TIMEOUT_MS : String = "wifi_watchdog_background_check_timeout_ms"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.Secure#WIFI_WATCHDOG_INITIAL_IGNORED_PING_COUNT>
pub const Settings_Secure_WIFI_WATCHDOG_INITIAL_IGNORED_PING_COUNT : String = "wifi_watchdog_initial_ignored_ping_count"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.Secure#WIFI_WATCHDOG_MAX_AP_CHECKS>
pub const Settings_Secure_WIFI_WATCHDOG_MAX_AP_CHECKS : String = "wifi_watchdog_max_ap_checks"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.Secure#WIFI_WATCHDOG_ON>
pub const Settings_Secure_WIFI_WATCHDOG_ON : String = "wifi_watchdog_on"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.Secure#WIFI_WATCHDOG_PING_COUNT>
pub const Settings_Secure_WIFI_WATCHDOG_PING_COUNT : String = "wifi_watchdog_ping_count"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.Secure#WIFI_WATCHDOG_PING_DELAY_MS>
pub const Settings_Secure_WIFI_WATCHDOG_PING_DELAY_MS : String = "wifi_watchdog_ping_delay_ms"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.Secure#WIFI_WATCHDOG_PING_TIMEOUT_MS>
pub const Settings_Secure_WIFI_WATCHDOG_PING_TIMEOUT_MS : String = "wifi_watchdog_ping_timeout_ms"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.Secure#WIFI_WATCHDOG_WATCH_LIST>
pub const Settings_Secure_WIFI_WATCHDOG_WATCH_LIST : String = "wifi_watchdog_watch_list"

///|
let m_settings_secure__get_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/Settings$Secure", b"getFloat", b"(Landroid/content/ContentResolver;Ljava/lang/String;)F",
  true,
)

///|
/// Convenience function for retrieving a single secure settings value as a float.
/// Docs: <https://developer.android.com/reference/android/provider/Settings.Secure#getFloat(android.content.ContentResolver,%20java.lang.String)>
pub fn[T : @AndroidContent.IsContentResolver] Settings_Secure::get_float(
  cr : T,
  name : String,
) -> Float raise @JniRuntime.JniError {
  let args = m_settings_secure__get_float.borrow_args(2)
  let held0 = cr.as_content_resolver().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, name)
  let value = m_settings_secure__get_float.invoke_static_f32(args)
  args.drop_locals()
  m_settings_secure__get_float.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.check_jni()
  value
}

///|
let m_settings_secure__get_float_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/Settings$Secure", b"getFloat", b"(Landroid/content/ContentResolver;Ljava/lang/String;F)F",
  true,
)

///|
/// Convenience function for retrieving a single secure settings value as a floating point number.
/// Docs: <https://developer.android.com/reference/android/provider/Settings.Secure#getFloat(android.content.ContentResolver,%20java.lang.String,%20float)>
pub fn[T : @AndroidContent.IsContentResolver] Settings_Secure::get_float_float(
  cr : T,
  name : String,
  def : Float,
) -> Float {
  let args = m_settings_secure__get_float_float.borrow_args(3)
  let held0 = cr.as_content_resolver().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, name)
  args.set_f32(2, def)
  let value = m_settings_secure__get_float_float.invoke_static_f32(args)
  args.drop_locals()
  m_settings_secure__get_float_float.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_settings_secure__get_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/Settings$Secure", b"getInt", b"(Landroid/content/ContentResolver;Ljava/lang/String;)I",
  true,
)

///|
/// Convenience function for retrieving a single secure settings value as an integer.
/// Docs: <https://developer.android.com/reference/android/provider/Settings.Secure#getInt(android.content.ContentResolver,%20java.lang.String)>
pub fn[T : @AndroidContent.IsContentResolver] Settings_Secure::get_int(
  cr : T,
  name : String,
) -> Int32 raise @JniRuntime.JniError {
  let args = m_settings_secure__get_int.borrow_args(2)
  let held0 = cr.as_content_resolver().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, name)
  let value = m_settings_secure__get_int.invoke_static_i32(args)
  args.drop_locals()
  m_settings_secure__get_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.check_jni()
  value
}

///|
let m_settings_secure__get_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/Settings$Secure", b"getInt", b"(Landroid/content/ContentResolver;Ljava/lang/String;I)I",
  true,
)

///|
/// Convenience function for retrieving a single secure settings value as an integer.
/// Docs: <https://developer.android.com/reference/android/provider/Settings.Secure#getInt(android.content.ContentResolver,%20java.lang.String,%20int)>
pub fn[T : @AndroidContent.IsContentResolver] Settings_Secure::get_int_int(
  cr : T,
  name : String,
  def : Int32,
) -> Int32 {
  let args = m_settings_secure__get_int_int.borrow_args(3)
  let held0 = cr.as_content_resolver().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, name)
  args.set_i32(2, def)
  let value = m_settings_secure__get_int_int.invoke_static_i32(args)
  args.drop_locals()
  m_settings_secure__get_int_int.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_settings_secure__get_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/Settings$Secure", b"getLong", b"(Landroid/content/ContentResolver;Ljava/lang/String;)J",
  true,
)

///|
/// Convenience function for retrieving a single secure settings value as a `long`.
/// Docs: <https://developer.android.com/reference/android/provider/Settings.Secure#getLong(android.content.ContentResolver,%20java.lang.String)>
pub fn[T : @AndroidContent.IsContentResolver] Settings_Secure::get_long(
  cr : T,
  name : String,
) -> Int64 raise @JniRuntime.JniError {
  let args = m_settings_secure__get_long.borrow_args(2)
  let held0 = cr.as_content_resolver().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, name)
  let value = m_settings_secure__get_long.invoke_static_i64(args)
  args.drop_locals()
  m_settings_secure__get_long.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.check_jni()
  value
}

///|
let m_settings_secure__get_long_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/Settings$Secure", b"getLong", b"(Landroid/content/ContentResolver;Ljava/lang/String;J)J",
  true,
)

///|
/// Convenience function for retrieving a single secure settings value as a `long`.
/// Docs: <https://developer.android.com/reference/android/provider/Settings.Secure#getLong(android.content.ContentResolver,%20java.lang.String,%20long)>
pub fn[T : @AndroidContent.IsContentResolver] Settings_Secure::get_long_long(
  cr : T,
  name : String,
  def : Int64,
) -> Int64 {
  let args = m_settings_secure__get_long_long.borrow_args(3)
  let held0 = cr.as_content_resolver().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, name)
  args.set_i64(2, def)
  let value = m_settings_secure__get_long_long.invoke_static_i64(args)
  args.drop_locals()
  m_settings_secure__get_long_long.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_settings_secure__get_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/Settings$Secure", b"getString", b"(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;",
  true,
)

///|
/// Look up a name in the database.
/// Docs: <https://developer.android.com/reference/android/provider/Settings.Secure#getString(android.content.ContentResolver,%20java.lang.String)>
pub fn[T : @AndroidContent.IsContentResolver] Settings_Secure::get_string(
  resolver : T,
  name : String,
) -> String? {
  let args = m_settings_secure__get_string.borrow_args(2)
  let held0 = resolver.as_content_resolver().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, name)
  let value = m_settings_secure__get_string.invoke_static_string(args)
  args.drop_locals()
  m_settings_secure__get_string.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_settings_secure__get_uri_for : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/Settings$Secure", b"getUriFor", b"(Ljava/lang/String;)Landroid/net/Uri;",
  true,
)

///|
/// Construct the content URI for a particular name/value pair, useful for monitoring changes with a ContentObserver.
/// Docs: <https://developer.android.com/reference/android/provider/Settings.Secure#getUriFor(java.lang.String)>
pub fn Settings_Secure::get_uri_for(name : String) -> @AndroidNet.Uri? {
  let args = m_settings_secure__get_uri_for.borrow_args(1)
  args.set_string(0, name)
  let value = m_settings_secure__get_uri_for.invoke_static_obj(args)
  args.drop_locals()
  m_settings_secure__get_uri_for.release_args()
  match value {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
let m_settings_secure__is_location_provider_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/Settings$Secure", b"isLocationProviderEnabled", b"(Landroid/content/ContentResolver;Ljava/lang/String;)Z",
  true,
)

///|
/// Helper method for determining if a location provider is enabled.
/// Docs: <https://developer.android.com/reference/android/provider/Settings.Secure#isLocationProviderEnabled(android.content.ContentResolver,%20java.lang.String)>
pub fn[T : @AndroidContent.IsContentResolver] Settings_Secure::is_location_provider_enabled(
  cr : T,
  provider : String,
) -> Bool {
  let args = m_settings_secure__is_location_provider_enabled.borrow_args(2)
  let held0 = cr.as_content_resolver().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, provider)
  let value = m_settings_secure__is_location_provider_enabled.invoke_static_bool(
    args,
  )
  args.drop_locals()
  m_settings_secure__is_location_provider_enabled.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_settings_secure__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/Settings$Secure", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.Secure#Secure()>
pub fn Settings_Secure::new() -> Settings_Secure {
  let made = m_settings_secure__new.invoke_new_0()
  match made {
    Some(obj) => Settings_Secure::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Settings_Secure::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_settings_secure__put_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/Settings$Secure", b"putFloat", b"(Landroid/content/ContentResolver;Ljava/lang/String;F)Z",
  true,
)

///|
/// Convenience function for updating a single settings value as a floating point number.
/// Docs: <https://developer.android.com/reference/android/provider/Settings.Secure#putFloat(android.content.ContentResolver,%20java.lang.String,%20float)>
pub fn[T : @AndroidContent.IsContentResolver] Settings_Secure::put_float(
  cr : T,
  name : String,
  value : Float,
) -> Bool {
  let args = m_settings_secure__put_float.borrow_args(3)
  let held0 = cr.as_content_resolver().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, name)
  args.set_f32(2, value)
  let value = m_settings_secure__put_float.invoke_static_bool(args)
  args.drop_locals()
  m_settings_secure__put_float.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_settings_secure__put_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/Settings$Secure", b"putInt", b"(Landroid/content/ContentResolver;Ljava/lang/String;I)Z",
  true,
)

///|
/// Convenience function for updating a single settings value as an integer.
/// Docs: <https://developer.android.com/reference/android/provider/Settings.Secure#putInt(android.content.ContentResolver,%20java.lang.String,%20int)>
pub fn[T : @AndroidContent.IsContentResolver] Settings_Secure::put_int(
  cr : T,
  name : String,
  value : Int32,
) -> Bool {
  let args = m_settings_secure__put_int.borrow_args(3)
  let held0 = cr.as_content_resolver().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, name)
  args.set_i32(2, value)
  let value = m_settings_secure__put_int.invoke_static_bool(args)
  args.drop_locals()
  m_settings_secure__put_int.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_settings_secure__put_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/Settings$Secure", b"putLong", b"(Landroid/content/ContentResolver;Ljava/lang/String;J)Z",
  true,
)

///|
/// Convenience function for updating a secure settings value as a long integer.
/// Docs: <https://developer.android.com/reference/android/provider/Settings.Secure#putLong(android.content.ContentResolver,%20java.lang.String,%20long)>
pub fn[T : @AndroidContent.IsContentResolver] Settings_Secure::put_long(
  cr : T,
  name : String,
  value : Int64,
) -> Bool {
  let args = m_settings_secure__put_long.borrow_args(3)
  let held0 = cr.as_content_resolver().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, name)
  args.set_i64(2, value)
  let value = m_settings_secure__put_long.invoke_static_bool(args)
  args.drop_locals()
  m_settings_secure__put_long.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_settings_secure__put_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/Settings$Secure", b"putString", b"(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)Z",
  true,
)

///|
/// Store a name/value pair into the database.
/// Docs: <https://developer.android.com/reference/android/provider/Settings.Secure#putString(android.content.ContentResolver,%20java.lang.String,%20java.lang.String)>
pub fn[T : @AndroidContent.IsContentResolver] Settings_Secure::put_string(
  resolver : T,
  name : String,
  value : String,
) -> Bool {
  let args = m_settings_secure__put_string.borrow_args(3)
  let held0 = resolver.as_content_resolver().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, name)
  args.set_string(2, value)
  let value = m_settings_secure__put_string.invoke_static_bool(args)
  args.drop_locals()
  m_settings_secure__put_string.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_settings_secure__set_location_provider_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/Settings$Secure", b"setLocationProviderEnabled", b"(Landroid/content/ContentResolver;Ljava/lang/String;Z)V",
  true,
)

///|
/// Thread-safe method for enabling or disabling a single location provider.
/// Docs: <https://developer.android.com/reference/android/provider/Settings.Secure#setLocationProviderEnabled(android.content.ContentResolver,%20java.lang.String,%20boolean)>
pub fn[T : @AndroidContent.IsContentResolver] Settings_Secure::set_location_provider_enabled(
  cr : T,
  provider : String,
  enabled : Bool,
) -> Unit {
  let args = m_settings_secure__set_location_provider_enabled.borrow_args(3)
  let held0 = cr.as_content_resolver().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, provider)
  args.set_bool(2, enabled)
  m_settings_secure__set_location_provider_enabled.invoke_static_void(args)
  args.drop_locals()
  m_settings_secure__set_location_provider_enabled.release_args()
  @JniRuntime.keepalive(held0)
}

///|
pub fn[T : @JniRuntime.JavaObject] Settings_Secure::cast(
  obj : T,
) -> Settings_Secure? {
  @JniRuntime.cast(obj.as_jobject())
}
