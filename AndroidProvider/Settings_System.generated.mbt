///|
/// System settings, containing miscellaneous system preferences.
/// Docs: <https://developer.android.com/reference/android/provider/Settings.System>
/// java: android.provider.Settings$System
pub struct Settings_System(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Settings_System with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Settings_System with fn from_jobject(obj) {
  Settings_System(obj)
}

///|
pub impl @JniRuntime.JavaObject for Settings_System with fn static_class_name() {
  Some(b"android/provider/Settings$System")
}

///|
pub impl Eq for Settings_System with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Settings_System with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Settings_System with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Settings_System with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Settings_System with Eq::{equal, not_equal}

///|
pub extend Settings_System with Hash::{hash_combine, hash}

///|
pub extend Settings_System with Show::{output, to_string}

///|
pub impl @debug.Debug for Settings_System with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Settings_System",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Settings_System with @debug.Debug::{to_repr}

///|
pub(open) trait IsSettings_System {
  fn as_settings_system(Self) -> Settings_System
}

///|
pub impl IsSettings_System for Settings_System with fn as_settings_system(self) {
  self
}

///|
pub extend Settings_System with IsSettings_System::{as_settings_system}

///|
pub impl IsBaseColumns for Settings_System with fn as_base_columns(self) {
  BaseColumns::from_jobject(self.0)
}

///|
pub extend Settings_System with IsBaseColumns::{as_base_columns}

///|
pub impl IsSettings_NameValueTable for Settings_System with fn as_settings_name_value_table(
  self,
) {
  Settings_NameValueTable::from_jobject(self.0)
}

///|
pub extend Settings_System with IsSettings_NameValueTable::{
  as_settings_name_value_table,
}

///|
pub impl @JavaLang.IsObject for Settings_System with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Settings_System with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.System#ACCELEROMETER_ROTATION>
pub const Settings_System_ACCELEROMETER_ROTATION : String = "accelerometer_rotation"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.System#ADB_ENABLED>
pub const Settings_System_ADB_ENABLED : String = "adb_enabled"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.System#AIRPLANE_MODE_ON>
pub const Settings_System_AIRPLANE_MODE_ON : String = "airplane_mode_on"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.System#AIRPLANE_MODE_RADIOS>
pub const Settings_System_AIRPLANE_MODE_RADIOS : String = "airplane_mode_radios"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.System#ALARM_ALERT>
pub const Settings_System_ALARM_ALERT : String = "alarm_alert"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.System#ALWAYS_FINISH_ACTIVITIES>
pub const Settings_System_ALWAYS_FINISH_ACTIVITIES : String = "always_finish_activities"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.System#ANDROID_ID>
pub const Settings_System_ANDROID_ID : String = "android_id"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.System#ANIMATOR_DURATION_SCALE>
pub const Settings_System_ANIMATOR_DURATION_SCALE : String = "animator_duration_scale"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.System#AUTO_TIME>
pub const Settings_System_AUTO_TIME : String = "auto_time"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.System#AUTO_TIME_ZONE>
pub const Settings_System_AUTO_TIME_ZONE : String = "auto_time_zone"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.System#BLUETOOTH_DISCOVERABILITY>
pub const Settings_System_BLUETOOTH_DISCOVERABILITY : String = "bluetooth_discoverability"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.System#BLUETOOTH_DISCOVERABILITY_TIMEOUT>
pub const Settings_System_BLUETOOTH_DISCOVERABILITY_TIMEOUT : String = "bluetooth_discoverability_timeout"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.System#BLUETOOTH_ON>
pub const Settings_System_BLUETOOTH_ON : String = "bluetooth_on"

///|
let f_settings_system__content_uri : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/provider/Settings$System", b"CONTENT_URI", b"Landroid/net/Uri;", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.System#CONTENT_URI>
pub fn Settings_System::get_content_uri() -> @AndroidNet.Uri? {
  match f_settings_system__content_uri.get_static_obj() {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.System#DATA_ROAMING>
pub const Settings_System_DATA_ROAMING : String = "data_roaming"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.System#DATE_FORMAT>
pub const Settings_System_DATE_FORMAT : String = "date_format"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.System#DEBUG_APP>
pub const Settings_System_DEBUG_APP : String = "debug_app"

///|
let f_settings_system__default_alarm_alert_uri : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/provider/Settings$System", b"DEFAULT_ALARM_ALERT_URI", b"Landroid/net/Uri;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.System#DEFAULT_ALARM_ALERT_URI>
pub fn Settings_System::get_default_alarm_alert_uri() -> @AndroidNet.Uri? {
  match f_settings_system__default_alarm_alert_uri.get_static_obj() {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
let f_settings_system__default_notification_uri : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/provider/Settings$System", b"DEFAULT_NOTIFICATION_URI", b"Landroid/net/Uri;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.System#DEFAULT_NOTIFICATION_URI>
pub fn Settings_System::get_default_notification_uri() -> @AndroidNet.Uri? {
  match f_settings_system__default_notification_uri.get_static_obj() {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
let f_settings_system__default_ringtone_uri : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/provider/Settings$System", b"DEFAULT_RINGTONE_URI", b"Landroid/net/Uri;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.System#DEFAULT_RINGTONE_URI>
pub fn Settings_System::get_default_ringtone_uri() -> @AndroidNet.Uri? {
  match f_settings_system__default_ringtone_uri.get_static_obj() {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.System#DEVICE_PROVISIONED>
pub const Settings_System_DEVICE_PROVISIONED : String = "device_provisioned"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.System#DIM_SCREEN>
pub const Settings_System_DIM_SCREEN : String = "dim_screen"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.System#DTMF_TONE_TYPE_WHEN_DIALING>
pub const Settings_System_DTMF_TONE_TYPE_WHEN_DIALING : String = "dtmf_tone_type"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.System#DTMF_TONE_WHEN_DIALING>
pub const Settings_System_DTMF_TONE_WHEN_DIALING : String = "dtmf_tone"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.System#END_BUTTON_BEHAVIOR>
pub const Settings_System_END_BUTTON_BEHAVIOR : String = "end_button_behavior"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.System#FONT_SCALE>
pub const Settings_System_FONT_SCALE : String = "font_scale"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.System#HAPTIC_FEEDBACK_ENABLED>
pub const Settings_System_HAPTIC_FEEDBACK_ENABLED : String = "haptic_feedback_enabled"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.System#HTTP_PROXY>
pub const Settings_System_HTTP_PROXY : String = "http_proxy"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.System#INSTALL_NON_MARKET_APPS>
pub const Settings_System_INSTALL_NON_MARKET_APPS : String = "install_non_market_apps"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.System#LOCATION_PROVIDERS_ALLOWED>
pub const Settings_System_LOCATION_PROVIDERS_ALLOWED : String = "location_providers_allowed"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.System#LOCK_PATTERN_ENABLED>
pub const Settings_System_LOCK_PATTERN_ENABLED : String = "lock_pattern_autolock"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.System#LOCK_PATTERN_TACTILE_FEEDBACK_ENABLED>
pub const Settings_System_LOCK_PATTERN_TACTILE_FEEDBACK_ENABLED : String = "lock_pattern_tactile_feedback_enabled"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.System#LOCK_PATTERN_VISIBLE>
pub const Settings_System_LOCK_PATTERN_VISIBLE : String = "lock_pattern_visible_pattern"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.System#LOGGING_ID>
pub const Settings_System_LOGGING_ID : String = "logging_id"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.System#MODE_RINGER>
pub const Settings_System_MODE_RINGER : String = "mode_ringer"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.System#MODE_RINGER_STREAMS_AFFECTED>
pub const Settings_System_MODE_RINGER_STREAMS_AFFECTED : String = "mode_ringer_streams_affected"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.System#MUTE_STREAMS_AFFECTED>
pub const Settings_System_MUTE_STREAMS_AFFECTED : String = "mute_streams_affected"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.System#NETWORK_PREFERENCE>
pub const Settings_System_NETWORK_PREFERENCE : String = "network_preference"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.System#NEXT_ALARM_FORMATTED>
pub const Settings_System_NEXT_ALARM_FORMATTED : String = "next_alarm_formatted"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.System#NOTIFICATION_SOUND>
pub const Settings_System_NOTIFICATION_SOUND : String = "notification_sound"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.System#PARENTAL_CONTROL_ENABLED>
pub const Settings_System_PARENTAL_CONTROL_ENABLED : String = "parental_control_enabled"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.System#PARENTAL_CONTROL_LAST_UPDATE>
pub const Settings_System_PARENTAL_CONTROL_LAST_UPDATE : String = "parental_control_last_update"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.System#PARENTAL_CONTROL_REDIRECT_URL>
pub const Settings_System_PARENTAL_CONTROL_REDIRECT_URL : String = "parental_control_redirect_url"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.System#RADIO_BLUETOOTH>
pub const Settings_System_RADIO_BLUETOOTH : String = "bluetooth"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.System#RADIO_CELL>
pub const Settings_System_RADIO_CELL : String = "cell"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.System#RADIO_NFC>
pub const Settings_System_RADIO_NFC : String = "nfc"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.System#RADIO_WIFI>
pub const Settings_System_RADIO_WIFI : String = "wifi"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.System#RINGTONE>
pub const Settings_System_RINGTONE : String = "ringtone"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.System#SCREEN_BRIGHTNESS>
pub const Settings_System_SCREEN_BRIGHTNESS : String = "screen_brightness"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.System#SCREEN_BRIGHTNESS_MODE>
pub const Settings_System_SCREEN_BRIGHTNESS_MODE : String = "screen_brightness_mode"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.System#SCREEN_BRIGHTNESS_MODE_AUTOMATIC>
pub const Settings_System_SCREEN_BRIGHTNESS_MODE_AUTOMATIC : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.System#SCREEN_BRIGHTNESS_MODE_MANUAL>
pub const Settings_System_SCREEN_BRIGHTNESS_MODE_MANUAL : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.System#SCREEN_OFF_TIMEOUT>
pub const Settings_System_SCREEN_OFF_TIMEOUT : String = "screen_off_timeout"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.System#SETTINGS_CLASSNAME>
pub const Settings_System_SETTINGS_CLASSNAME : String = "settings_classname"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.System#SETUP_WIZARD_HAS_RUN>
pub const Settings_System_SETUP_WIZARD_HAS_RUN : String = "setup_wizard_has_run"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.System#SHOW_GTALK_SERVICE_STATUS>
pub const Settings_System_SHOW_GTALK_SERVICE_STATUS : String = "SHOW_GTALK_SERVICE_STATUS"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.System#SHOW_PROCESSES>
pub const Settings_System_SHOW_PROCESSES : String = "show_processes"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.System#SHOW_WEB_SUGGESTIONS>
pub const Settings_System_SHOW_WEB_SUGGESTIONS : String = "show_web_suggestions"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.System#SOUND_EFFECTS_ENABLED>
pub const Settings_System_SOUND_EFFECTS_ENABLED : String = "sound_effects_enabled"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.System#STAY_ON_WHILE_PLUGGED_IN>
pub const Settings_System_STAY_ON_WHILE_PLUGGED_IN : String = "stay_on_while_plugged_in"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.System#TEXT_AUTO_CAPS>
pub const Settings_System_TEXT_AUTO_CAPS : String = "auto_caps"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.System#TEXT_AUTO_PUNCTUATE>
pub const Settings_System_TEXT_AUTO_PUNCTUATE : String = "auto_punctuate"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.System#TEXT_AUTO_REPLACE>
pub const Settings_System_TEXT_AUTO_REPLACE : String = "auto_replace"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.System#TEXT_SHOW_PASSWORD>
pub const Settings_System_TEXT_SHOW_PASSWORD : String = "show_password"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.System#TIME_12_24>
pub const Settings_System_TIME_12_24 : String = "time_12_24"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.System#TRANSITION_ANIMATION_SCALE>
pub const Settings_System_TRANSITION_ANIMATION_SCALE : String = "transition_animation_scale"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.System#USB_MASS_STORAGE_ENABLED>
pub const Settings_System_USB_MASS_STORAGE_ENABLED : String = "usb_mass_storage_enabled"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.System#USER_ROTATION>
pub const Settings_System_USER_ROTATION : String = "user_rotation"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.System#USE_GOOGLE_MAIL>
pub const Settings_System_USE_GOOGLE_MAIL : String = "use_google_mail"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.System#VIBRATE_ON>
pub const Settings_System_VIBRATE_ON : String = "vibrate_on"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.System#VIBRATE_WHEN_RINGING>
pub const Settings_System_VIBRATE_WHEN_RINGING : String = "vibrate_when_ringing"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.System#WAIT_FOR_DEBUGGER>
pub const Settings_System_WAIT_FOR_DEBUGGER : String = "wait_for_debugger"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.System#WALLPAPER_ACTIVITY>
pub const Settings_System_WALLPAPER_ACTIVITY : String = "wallpaper_activity"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.System#WIFI_MAX_DHCP_RETRY_COUNT>
pub const Settings_System_WIFI_MAX_DHCP_RETRY_COUNT : String = "wifi_max_dhcp_retry_count"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.System#WIFI_MOBILE_DATA_TRANSITION_WAKELOCK_TIMEOUT_MS>
pub const Settings_System_WIFI_MOBILE_DATA_TRANSITION_WAKELOCK_TIMEOUT_MS : String = "wifi_mobile_data_transition_wakelock_timeout_ms"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.System#WIFI_NETWORKS_AVAILABLE_NOTIFICATION_ON>
pub const Settings_System_WIFI_NETWORKS_AVAILABLE_NOTIFICATION_ON : String = "wifi_networks_available_notification_on"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.System#WIFI_NETWORKS_AVAILABLE_REPEAT_DELAY>
pub const Settings_System_WIFI_NETWORKS_AVAILABLE_REPEAT_DELAY : String = "wifi_networks_available_repeat_delay"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.System#WIFI_NUM_OPEN_NETWORKS_KEPT>
pub const Settings_System_WIFI_NUM_OPEN_NETWORKS_KEPT : String = "wifi_num_open_networks_kept"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.System#WIFI_ON>
pub const Settings_System_WIFI_ON : String = "wifi_on"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.System#WIFI_SLEEP_POLICY>
pub const Settings_System_WIFI_SLEEP_POLICY : String = "wifi_sleep_policy"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.System#WIFI_SLEEP_POLICY_DEFAULT>
pub const Settings_System_WIFI_SLEEP_POLICY_DEFAULT : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.System#WIFI_SLEEP_POLICY_NEVER>
pub const Settings_System_WIFI_SLEEP_POLICY_NEVER : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.System#WIFI_SLEEP_POLICY_NEVER_WHILE_PLUGGED>
pub const Settings_System_WIFI_SLEEP_POLICY_NEVER_WHILE_PLUGGED : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.System#WIFI_STATIC_DNS1>
pub const Settings_System_WIFI_STATIC_DNS1 : String = "wifi_static_dns1"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.System#WIFI_STATIC_DNS2>
pub const Settings_System_WIFI_STATIC_DNS2 : String = "wifi_static_dns2"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.System#WIFI_STATIC_GATEWAY>
pub const Settings_System_WIFI_STATIC_GATEWAY : String = "wifi_static_gateway"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.System#WIFI_STATIC_IP>
pub const Settings_System_WIFI_STATIC_IP : String = "wifi_static_ip"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.System#WIFI_STATIC_NETMASK>
pub const Settings_System_WIFI_STATIC_NETMASK : String = "wifi_static_netmask"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.System#WIFI_USE_STATIC_IP>
pub const Settings_System_WIFI_USE_STATIC_IP : String = "wifi_use_static_ip"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.System#WIFI_WATCHDOG_ACCEPTABLE_PACKET_LOSS_PERCENTAGE>
pub const Settings_System_WIFI_WATCHDOG_ACCEPTABLE_PACKET_LOSS_PERCENTAGE : String = "wifi_watchdog_acceptable_packet_loss_percentage"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.System#WIFI_WATCHDOG_AP_COUNT>
pub const Settings_System_WIFI_WATCHDOG_AP_COUNT : String = "wifi_watchdog_ap_count"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.System#WIFI_WATCHDOG_BACKGROUND_CHECK_DELAY_MS>
pub const Settings_System_WIFI_WATCHDOG_BACKGROUND_CHECK_DELAY_MS : String = "wifi_watchdog_background_check_delay_ms"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.System#WIFI_WATCHDOG_BACKGROUND_CHECK_ENABLED>
pub const Settings_System_WIFI_WATCHDOG_BACKGROUND_CHECK_ENABLED : String = "wifi_watchdog_background_check_enabled"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.System#WIFI_WATCHDOG_BACKGROUND_CHECK_TIMEOUT_MS>
pub const Settings_System_WIFI_WATCHDOG_BACKGROUND_CHECK_TIMEOUT_MS : String = "wifi_watchdog_background_check_timeout_ms"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.System#WIFI_WATCHDOG_INITIAL_IGNORED_PING_COUNT>
pub const Settings_System_WIFI_WATCHDOG_INITIAL_IGNORED_PING_COUNT : String = "wifi_watchdog_initial_ignored_ping_count"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.System#WIFI_WATCHDOG_MAX_AP_CHECKS>
pub const Settings_System_WIFI_WATCHDOG_MAX_AP_CHECKS : String = "wifi_watchdog_max_ap_checks"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.System#WIFI_WATCHDOG_ON>
pub const Settings_System_WIFI_WATCHDOG_ON : String = "wifi_watchdog_on"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.System#WIFI_WATCHDOG_PING_COUNT>
pub const Settings_System_WIFI_WATCHDOG_PING_COUNT : String = "wifi_watchdog_ping_count"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.System#WIFI_WATCHDOG_PING_DELAY_MS>
pub const Settings_System_WIFI_WATCHDOG_PING_DELAY_MS : String = "wifi_watchdog_ping_delay_ms"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.System#WIFI_WATCHDOG_PING_TIMEOUT_MS>
pub const Settings_System_WIFI_WATCHDOG_PING_TIMEOUT_MS : String = "wifi_watchdog_ping_timeout_ms"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.System#WINDOW_ANIMATION_SCALE>
pub const Settings_System_WINDOW_ANIMATION_SCALE : String = "window_animation_scale"

///|
let m_settings_system__can_write : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/Settings$System", b"canWrite", b"(Landroid/content/Context;)Z",
  true,
)

///|
/// Checks if the specified app can modify system settings.
/// Docs: <https://developer.android.com/reference/android/provider/Settings.System#canWrite(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] Settings_System::can_write(
  context : T,
) -> Bool {
  let value = m_settings_system__can_write.invoke_static_bool_obj(
    context.as_context().as_jobject(),
  )
  value
}

///|
let m_settings_system__get_configuration : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/Settings$System", b"getConfiguration", b"(Landroid/content/ContentResolver;Landroid/content/res/Configuration;)V",
  true,
)

///|
/// Convenience function to read all of the current configuration-related settings into a `Configuration` object.
/// Docs: <https://developer.android.com/reference/android/provider/Settings.System#getConfiguration(android.content.ContentResolver,%20android.content.res.Configuration)>
pub fn[
  T0 : @AndroidContent.IsContentResolver,
  T1 : @AndroidContentRes.IsConfiguration,
] Settings_System::get_configuration(
  cr : T0,
  out_config : T1,
) -> Unit {
  let args = m_settings_system__get_configuration.borrow_args(2)
  let held0 = cr.as_content_resolver().as_jobject()
  args.set_obj(0, held0)
  let held1 = out_config.as_configuration().as_jobject()
  args.set_obj(1, held1)
  m_settings_system__get_configuration.invoke_static_void(args)
  m_settings_system__get_configuration.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_settings_system__get_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/Settings$System", b"getFloat", b"(Landroid/content/ContentResolver;Ljava/lang/String;)F",
  true,
)

///|
/// Convenience function for retrieving a single system settings value as a float.
/// Docs: <https://developer.android.com/reference/android/provider/Settings.System#getFloat(android.content.ContentResolver,%20java.lang.String)>
pub fn[T : @AndroidContent.IsContentResolver] Settings_System::get_float(
  cr : T,
  name : String,
) -> Float raise @JniRuntime.JniError {
  let args = m_settings_system__get_float.borrow_args(2)
  let held0 = cr.as_content_resolver().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, name)
  let value = m_settings_system__get_float.invoke_static_f32(args)
  args.drop_locals()
  m_settings_system__get_float.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.check_jni()
  value
}

///|
let m_settings_system__get_float_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/Settings$System", b"getFloat", b"(Landroid/content/ContentResolver;Ljava/lang/String;F)F",
  true,
)

///|
/// Convenience function for retrieving a single system settings value as a floating point number.
/// Docs: <https://developer.android.com/reference/android/provider/Settings.System#getFloat(android.content.ContentResolver,%20java.lang.String,%20float)>
pub fn[T : @AndroidContent.IsContentResolver] Settings_System::get_float_float(
  cr : T,
  name : String,
  def : Float,
) -> Float {
  let args = m_settings_system__get_float_float.borrow_args(3)
  let held0 = cr.as_content_resolver().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, name)
  args.set_f32(2, def)
  let value = m_settings_system__get_float_float.invoke_static_f32(args)
  args.drop_locals()
  m_settings_system__get_float_float.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_settings_system__get_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/Settings$System", b"getInt", b"(Landroid/content/ContentResolver;Ljava/lang/String;)I",
  true,
)

///|
/// Convenience function for retrieving a single system settings value as an integer.
/// Docs: <https://developer.android.com/reference/android/provider/Settings.System#getInt(android.content.ContentResolver,%20java.lang.String)>
pub fn[T : @AndroidContent.IsContentResolver] Settings_System::get_int(
  cr : T,
  name : String,
) -> Int32 raise @JniRuntime.JniError {
  let args = m_settings_system__get_int.borrow_args(2)
  let held0 = cr.as_content_resolver().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, name)
  let value = m_settings_system__get_int.invoke_static_i32(args)
  args.drop_locals()
  m_settings_system__get_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.check_jni()
  value
}

///|
let m_settings_system__get_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/Settings$System", b"getInt", b"(Landroid/content/ContentResolver;Ljava/lang/String;I)I",
  true,
)

///|
/// Convenience function for retrieving a single system settings value as an integer.
/// Docs: <https://developer.android.com/reference/android/provider/Settings.System#getInt(android.content.ContentResolver,%20java.lang.String,%20int)>
pub fn[T : @AndroidContent.IsContentResolver] Settings_System::get_int_int(
  cr : T,
  name : String,
  def : Int32,
) -> Int32 {
  let args = m_settings_system__get_int_int.borrow_args(3)
  let held0 = cr.as_content_resolver().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, name)
  args.set_i32(2, def)
  let value = m_settings_system__get_int_int.invoke_static_i32(args)
  args.drop_locals()
  m_settings_system__get_int_int.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_settings_system__get_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/Settings$System", b"getLong", b"(Landroid/content/ContentResolver;Ljava/lang/String;)J",
  true,
)

///|
/// Convenience function for retrieving a single system settings value as a `long`.
/// Docs: <https://developer.android.com/reference/android/provider/Settings.System#getLong(android.content.ContentResolver,%20java.lang.String)>
pub fn[T : @AndroidContent.IsContentResolver] Settings_System::get_long(
  cr : T,
  name : String,
) -> Int64 raise @JniRuntime.JniError {
  let args = m_settings_system__get_long.borrow_args(2)
  let held0 = cr.as_content_resolver().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, name)
  let value = m_settings_system__get_long.invoke_static_i64(args)
  args.drop_locals()
  m_settings_system__get_long.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.check_jni()
  value
}

///|
let m_settings_system__get_long_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/Settings$System", b"getLong", b"(Landroid/content/ContentResolver;Ljava/lang/String;J)J",
  true,
)

///|
/// Convenience function for retrieving a single system settings value as a `long`.
/// Docs: <https://developer.android.com/reference/android/provider/Settings.System#getLong(android.content.ContentResolver,%20java.lang.String,%20long)>
pub fn[T : @AndroidContent.IsContentResolver] Settings_System::get_long_long(
  cr : T,
  name : String,
  def : Int64,
) -> Int64 {
  let args = m_settings_system__get_long_long.borrow_args(3)
  let held0 = cr.as_content_resolver().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, name)
  args.set_i64(2, def)
  let value = m_settings_system__get_long_long.invoke_static_i64(args)
  args.drop_locals()
  m_settings_system__get_long_long.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_settings_system__get_show_g_talk_service_status : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/Settings$System", b"getShowGTalkServiceStatus", b"(Landroid/content/ContentResolver;)Z",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.System#getShowGTalkServiceStatus(android.content.ContentResolver)>
pub fn[T : @AndroidContent.IsContentResolver] Settings_System::get_show_g_talk_service_status(
  cr : T,
) -> Bool {
  let value = m_settings_system__get_show_g_talk_service_status.invoke_static_bool_obj(
    cr.as_content_resolver().as_jobject(),
  )
  value
}

///|
let m_settings_system__get_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/Settings$System", b"getString", b"(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;",
  true,
)

///|
/// Look up a name in the database.
/// Docs: <https://developer.android.com/reference/android/provider/Settings.System#getString(android.content.ContentResolver,%20java.lang.String)>
pub fn[T : @AndroidContent.IsContentResolver] Settings_System::get_string(
  resolver : T,
  name : String,
) -> String? {
  let args = m_settings_system__get_string.borrow_args(2)
  let held0 = resolver.as_content_resolver().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, name)
  let value = m_settings_system__get_string.invoke_static_string(args)
  args.drop_locals()
  m_settings_system__get_string.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_settings_system__get_uri_for : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/Settings$System", b"getUriFor", b"(Ljava/lang/String;)Landroid/net/Uri;",
  true,
)

///|
/// Construct the content URI for a particular name/value pair, useful for monitoring changes with a ContentObserver.
/// Docs: <https://developer.android.com/reference/android/provider/Settings.System#getUriFor(java.lang.String)>
pub fn Settings_System::get_uri_for(name : String) -> @AndroidNet.Uri? {
  let args = m_settings_system__get_uri_for.borrow_args(1)
  args.set_string(0, name)
  let value = m_settings_system__get_uri_for.invoke_static_obj(args)
  args.drop_locals()
  m_settings_system__get_uri_for.release_args()
  match value {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
let m_settings_system__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/Settings$System", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.System#System()>
pub fn Settings_System::new() -> Settings_System {
  let made = m_settings_system__new.invoke_new_0()
  match made {
    Some(obj) => Settings_System::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Settings_System::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_settings_system__put_configuration : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/Settings$System", b"putConfiguration", b"(Landroid/content/ContentResolver;Landroid/content/res/Configuration;)Z",
  true,
)

///|
/// Convenience function to write a batch of configuration-related settings from a `Configuration` object.
/// Docs: <https://developer.android.com/reference/android/provider/Settings.System#putConfiguration(android.content.ContentResolver,%20android.content.res.Configuration)>
pub fn[
  T0 : @AndroidContent.IsContentResolver,
  T1 : @AndroidContentRes.IsConfiguration,
] Settings_System::put_configuration(
  cr : T0,
  config : T1,
) -> Bool {
  let args = m_settings_system__put_configuration.borrow_args(2)
  let held0 = cr.as_content_resolver().as_jobject()
  args.set_obj(0, held0)
  let held1 = config.as_configuration().as_jobject()
  args.set_obj(1, held1)
  let value = m_settings_system__put_configuration.invoke_static_bool(args)
  m_settings_system__put_configuration.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_settings_system__put_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/Settings$System", b"putFloat", b"(Landroid/content/ContentResolver;Ljava/lang/String;F)Z",
  true,
)

///|
/// Convenience function for updating a single settings value as a floating point number.
/// Docs: <https://developer.android.com/reference/android/provider/Settings.System#putFloat(android.content.ContentResolver,%20java.lang.String,%20float)>
pub fn[T : @AndroidContent.IsContentResolver] Settings_System::put_float(
  cr : T,
  name : String,
  value : Float,
) -> Bool {
  let args = m_settings_system__put_float.borrow_args(3)
  let held0 = cr.as_content_resolver().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, name)
  args.set_f32(2, value)
  let value = m_settings_system__put_float.invoke_static_bool(args)
  args.drop_locals()
  m_settings_system__put_float.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_settings_system__put_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/Settings$System", b"putInt", b"(Landroid/content/ContentResolver;Ljava/lang/String;I)Z",
  true,
)

///|
/// Convenience function for updating a single settings value as an integer.
/// Docs: <https://developer.android.com/reference/android/provider/Settings.System#putInt(android.content.ContentResolver,%20java.lang.String,%20int)>
pub fn[T : @AndroidContent.IsContentResolver] Settings_System::put_int(
  cr : T,
  name : String,
  value : Int32,
) -> Bool {
  let args = m_settings_system__put_int.borrow_args(3)
  let held0 = cr.as_content_resolver().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, name)
  args.set_i32(2, value)
  let value = m_settings_system__put_int.invoke_static_bool(args)
  args.drop_locals()
  m_settings_system__put_int.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_settings_system__put_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/Settings$System", b"putLong", b"(Landroid/content/ContentResolver;Ljava/lang/String;J)Z",
  true,
)

///|
/// Convenience function for updating a single settings value as a long integer.
/// Docs: <https://developer.android.com/reference/android/provider/Settings.System#putLong(android.content.ContentResolver,%20java.lang.String,%20long)>
pub fn[T : @AndroidContent.IsContentResolver] Settings_System::put_long(
  cr : T,
  name : String,
  value : Int64,
) -> Bool {
  let args = m_settings_system__put_long.borrow_args(3)
  let held0 = cr.as_content_resolver().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, name)
  args.set_i64(2, value)
  let value = m_settings_system__put_long.invoke_static_bool(args)
  args.drop_locals()
  m_settings_system__put_long.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_settings_system__put_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/Settings$System", b"putString", b"(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)Z",
  true,
)

///|
/// Store a name/value pair into the database.
/// Docs: <https://developer.android.com/reference/android/provider/Settings.System#putString(android.content.ContentResolver,%20java.lang.String,%20java.lang.String)>
pub fn[T : @AndroidContent.IsContentResolver] Settings_System::put_string(
  resolver : T,
  name : String,
  value : String,
) -> Bool {
  let args = m_settings_system__put_string.borrow_args(3)
  let held0 = resolver.as_content_resolver().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, name)
  args.set_string(2, value)
  let value = m_settings_system__put_string.invoke_static_bool(args)
  args.drop_locals()
  m_settings_system__put_string.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_settings_system__set_show_g_talk_service_status : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/Settings$System", b"setShowGTalkServiceStatus", b"(Landroid/content/ContentResolver;Z)V",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.System#setShowGTalkServiceStatus(android.content.ContentResolver,%20boolean)>
pub fn[T : @AndroidContent.IsContentResolver] Settings_System::set_show_g_talk_service_status(
  cr : T,
  flag : Bool,
) -> Unit {
  let args = m_settings_system__set_show_g_talk_service_status.borrow_args(2)
  let held0 = cr.as_content_resolver().as_jobject()
  args.set_obj(0, held0)
  args.set_bool(1, flag)
  m_settings_system__set_show_g_talk_service_status.invoke_static_void(args)
  m_settings_system__set_show_g_talk_service_status.release_args()
  @JniRuntime.keepalive(held0)
}

///|
pub fn[T : @JniRuntime.JavaObject] Settings_System::cast(
  obj : T,
) -> Settings_System? {
  @JniRuntime.cast(obj.as_jobject())
}
