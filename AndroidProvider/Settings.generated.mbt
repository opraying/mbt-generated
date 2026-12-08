///|
/// The Settings provider contains global system-level device preferences.
/// Docs: <https://developer.android.com/reference/android/provider/Settings>
/// java: android.provider.Settings
pub struct Settings(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Settings with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Settings with fn from_jobject(obj) {
  Settings(obj)
}

///|
pub impl @JniRuntime.JavaObject for Settings with fn static_class_name() {
  Some(b"android/provider/Settings")
}

///|
pub impl Eq for Settings with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Settings with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Settings with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Settings with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Settings with Eq::{equal, not_equal}

///|
pub extend Settings with Hash::{hash_combine, hash}

///|
pub extend Settings with Show::{output, to_string}

///|
pub impl @debug.Debug for Settings with fn to_repr(self) {
  @debug.Repr::opaque_("Settings", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Settings with @debug.Debug::{to_repr}

///|
pub(open) trait IsSettings {
  fn as_settings(Self) -> Settings
}

///|
pub impl IsSettings for Settings with fn as_settings(self) {
  self
}

///|
pub extend Settings with IsSettings::{as_settings}

///|
pub impl @JavaLang.IsObject for Settings with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Settings with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings#ACTION_ACCESSIBILITY_SETTINGS>
pub const Settings_ACTION_ACCESSIBILITY_SETTINGS : String = "android.settings.ACCESSIBILITY_SETTINGS"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings#ACTION_ADD_ACCOUNT>
pub const Settings_ACTION_ADD_ACCOUNT : String = "android.settings.ADD_ACCOUNT_SETTINGS"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings#ACTION_ADVANCED_MEMORY_PROTECTION_SETTINGS>
pub const Settings_ACTION_ADVANCED_MEMORY_PROTECTION_SETTINGS : String = "android.settings.ADVANCED_MEMORY_PROTECTION_SETTINGS"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings#ACTION_AIRPLANE_MODE_SETTINGS>
pub const Settings_ACTION_AIRPLANE_MODE_SETTINGS : String = "android.settings.AIRPLANE_MODE_SETTINGS"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings#ACTION_ALL_APPS_NOTIFICATION_SETTINGS>
pub const Settings_ACTION_ALL_APPS_NOTIFICATION_SETTINGS : String = "android.settings.ALL_APPS_NOTIFICATION_SETTINGS"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings#ACTION_APN_SETTINGS>
pub const Settings_ACTION_APN_SETTINGS : String = "android.settings.APN_SETTINGS"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings#ACTION_APPLICATION_DETAILS_SETTINGS>
pub const Settings_ACTION_APPLICATION_DETAILS_SETTINGS : String = "android.settings.APPLICATION_DETAILS_SETTINGS"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings#ACTION_APPLICATION_DEVELOPMENT_SETTINGS>
pub const Settings_ACTION_APPLICATION_DEVELOPMENT_SETTINGS : String = "android.settings.APPLICATION_DEVELOPMENT_SETTINGS"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings#ACTION_APPLICATION_SETTINGS>
pub const Settings_ACTION_APPLICATION_SETTINGS : String = "android.settings.APPLICATION_SETTINGS"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings#ACTION_APP_LOCALE_SETTINGS>
pub const Settings_ACTION_APP_LOCALE_SETTINGS : String = "android.settings.APP_LOCALE_SETTINGS"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings#ACTION_APP_NOTIFICATION_BUBBLE_SETTINGS>
pub const Settings_ACTION_APP_NOTIFICATION_BUBBLE_SETTINGS : String = "android.settings.APP_NOTIFICATION_BUBBLE_SETTINGS"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings#ACTION_APP_NOTIFICATION_SETTINGS>
pub const Settings_ACTION_APP_NOTIFICATION_SETTINGS : String = "android.settings.APP_NOTIFICATION_SETTINGS"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings#ACTION_APP_OPEN_BY_DEFAULT_SETTINGS>
pub const Settings_ACTION_APP_OPEN_BY_DEFAULT_SETTINGS : String = "android.settings.APP_OPEN_BY_DEFAULT_SETTINGS"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings#ACTION_APP_SEARCH_SETTINGS>
pub const Settings_ACTION_APP_SEARCH_SETTINGS : String = "android.settings.APP_SEARCH_SETTINGS"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings#ACTION_APP_USAGE_SETTINGS>
pub const Settings_ACTION_APP_USAGE_SETTINGS : String = "android.settings.action.APP_USAGE_SETTINGS"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings#ACTION_AUTOMATIC_ZEN_RULE_SETTINGS>
pub const Settings_ACTION_AUTOMATIC_ZEN_RULE_SETTINGS : String = "android.settings.AUTOMATIC_ZEN_RULE_SETTINGS"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings#ACTION_AUTO_ROTATE_SETTINGS>
pub const Settings_ACTION_AUTO_ROTATE_SETTINGS : String = "android.settings.AUTO_ROTATE_SETTINGS"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings#ACTION_BATTERY_SAVER_SETTINGS>
pub const Settings_ACTION_BATTERY_SAVER_SETTINGS : String = "android.settings.BATTERY_SAVER_SETTINGS"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings#ACTION_BIOMETRIC_ENROLL>
pub const Settings_ACTION_BIOMETRIC_ENROLL : String = "android.settings.BIOMETRIC_ENROLL"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings#ACTION_BLUETOOTH_SETTINGS>
pub const Settings_ACTION_BLUETOOTH_SETTINGS : String = "android.settings.BLUETOOTH_SETTINGS"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings#ACTION_CAPTIONING_SETTINGS>
pub const Settings_ACTION_CAPTIONING_SETTINGS : String = "android.settings.CAPTIONING_SETTINGS"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings#ACTION_CAST_SETTINGS>
pub const Settings_ACTION_CAST_SETTINGS : String = "android.settings.CAST_SETTINGS"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings#ACTION_CHANNEL_NOTIFICATION_SETTINGS>
pub const Settings_ACTION_CHANNEL_NOTIFICATION_SETTINGS : String = "android.settings.CHANNEL_NOTIFICATION_SETTINGS"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings#ACTION_CONDITION_PROVIDER_SETTINGS>
pub const Settings_ACTION_CONDITION_PROVIDER_SETTINGS : String = "android.settings.ACTION_CONDITION_PROVIDER_SETTINGS"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings#ACTION_CREDENTIAL_PROVIDER>
pub const Settings_ACTION_CREDENTIAL_PROVIDER : String = "android.settings.CREDENTIAL_PROVIDER"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings#ACTION_DATA_ROAMING_SETTINGS>
pub const Settings_ACTION_DATA_ROAMING_SETTINGS : String = "android.settings.DATA_ROAMING_SETTINGS"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings#ACTION_DATA_USAGE_SETTINGS>
pub const Settings_ACTION_DATA_USAGE_SETTINGS : String = "android.settings.DATA_USAGE_SETTINGS"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings#ACTION_DATE_SETTINGS>
pub const Settings_ACTION_DATE_SETTINGS : String = "android.settings.DATE_SETTINGS"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings#ACTION_DEVICE_INFO_SETTINGS>
pub const Settings_ACTION_DEVICE_INFO_SETTINGS : String = "android.settings.DEVICE_INFO_SETTINGS"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings#ACTION_DISPLAY_SETTINGS>
pub const Settings_ACTION_DISPLAY_SETTINGS : String = "android.settings.DISPLAY_SETTINGS"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings#ACTION_DREAM_SETTINGS>
pub const Settings_ACTION_DREAM_SETTINGS : String = "android.settings.DREAM_SETTINGS"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings#ACTION_FINGERPRINT_ENROLL>
pub const Settings_ACTION_FINGERPRINT_ENROLL : String = "android.settings.FINGERPRINT_ENROLL"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings#ACTION_HARD_KEYBOARD_SETTINGS>
pub const Settings_ACTION_HARD_KEYBOARD_SETTINGS : String = "android.settings.HARD_KEYBOARD_SETTINGS"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings#ACTION_HOME_SETTINGS>
pub const Settings_ACTION_HOME_SETTINGS : String = "android.settings.HOME_SETTINGS"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings#ACTION_IGNORE_BACKGROUND_DATA_RESTRICTIONS_SETTINGS>
pub const Settings_ACTION_IGNORE_BACKGROUND_DATA_RESTRICTIONS_SETTINGS : String = "android.settings.IGNORE_BACKGROUND_DATA_RESTRICTIONS_SETTINGS"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings#ACTION_IGNORE_BATTERY_OPTIMIZATION_SETTINGS>
pub const Settings_ACTION_IGNORE_BATTERY_OPTIMIZATION_SETTINGS : String = "android.settings.IGNORE_BATTERY_OPTIMIZATION_SETTINGS"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings#ACTION_INPUT_METHOD_SETTINGS>
pub const Settings_ACTION_INPUT_METHOD_SETTINGS : String = "android.settings.INPUT_METHOD_SETTINGS"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings#ACTION_INPUT_METHOD_SUBTYPE_SETTINGS>
pub const Settings_ACTION_INPUT_METHOD_SUBTYPE_SETTINGS : String = "android.settings.INPUT_METHOD_SUBTYPE_SETTINGS"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings#ACTION_INTERNAL_STORAGE_SETTINGS>
pub const Settings_ACTION_INTERNAL_STORAGE_SETTINGS : String = "android.settings.INTERNAL_STORAGE_SETTINGS"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings#ACTION_LOCALE_SETTINGS>
pub const Settings_ACTION_LOCALE_SETTINGS : String = "android.settings.LOCALE_SETTINGS"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings#ACTION_LOCATION_SOURCE_SETTINGS>
pub const Settings_ACTION_LOCATION_SOURCE_SETTINGS : String = "android.settings.LOCATION_SOURCE_SETTINGS"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings#ACTION_MANAGE_ALL_APPLICATIONS_SETTINGS>
pub const Settings_ACTION_MANAGE_ALL_APPLICATIONS_SETTINGS : String = "android.settings.MANAGE_ALL_APPLICATIONS_SETTINGS"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings#ACTION_MANAGE_ALL_FILES_ACCESS_PERMISSION>
pub const Settings_ACTION_MANAGE_ALL_FILES_ACCESS_PERMISSION : String = "android.settings.MANAGE_ALL_FILES_ACCESS_PERMISSION"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings#ACTION_MANAGE_ALL_SIM_PROFILES_SETTINGS>
pub const Settings_ACTION_MANAGE_ALL_SIM_PROFILES_SETTINGS : String = "android.settings.MANAGE_ALL_SIM_PROFILES_SETTINGS"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings#ACTION_MANAGE_APPLICATIONS_SETTINGS>
pub const Settings_ACTION_MANAGE_APPLICATIONS_SETTINGS : String = "android.settings.MANAGE_APPLICATIONS_SETTINGS"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings#ACTION_MANAGE_APP_ALL_FILES_ACCESS_PERMISSION>
pub const Settings_ACTION_MANAGE_APP_ALL_FILES_ACCESS_PERMISSION : String = "android.settings.MANAGE_APP_ALL_FILES_ACCESS_PERMISSION"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings#ACTION_MANAGE_APP_USE_FULL_SCREEN_INTENT>
pub const Settings_ACTION_MANAGE_APP_USE_FULL_SCREEN_INTENT : String = "android.settings.MANAGE_APP_USE_FULL_SCREEN_INTENT"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings#ACTION_MANAGE_DEFAULT_APPS_SETTINGS>
pub const Settings_ACTION_MANAGE_DEFAULT_APPS_SETTINGS : String = "android.settings.MANAGE_DEFAULT_APPS_SETTINGS"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings#ACTION_MANAGE_OVERLAY_PERMISSION>
pub const Settings_ACTION_MANAGE_OVERLAY_PERMISSION : String = "android.settings.action.MANAGE_OVERLAY_PERMISSION"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings#ACTION_MANAGE_SUPERVISOR_RESTRICTED_SETTING>
pub const Settings_ACTION_MANAGE_SUPERVISOR_RESTRICTED_SETTING : String = "android.settings.MANAGE_SUPERVISOR_RESTRICTED_SETTING"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings#ACTION_MANAGE_UNKNOWN_APP_SOURCES>
pub const Settings_ACTION_MANAGE_UNKNOWN_APP_SOURCES : String = "android.settings.MANAGE_UNKNOWN_APP_SOURCES"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings#ACTION_MANAGE_WRITE_SETTINGS>
pub const Settings_ACTION_MANAGE_WRITE_SETTINGS : String = "android.settings.action.MANAGE_WRITE_SETTINGS"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings#ACTION_MEMORY_CARD_SETTINGS>
pub const Settings_ACTION_MEMORY_CARD_SETTINGS : String = "android.settings.MEMORY_CARD_SETTINGS"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings#ACTION_NETWORK_OPERATOR_SETTINGS>
pub const Settings_ACTION_NETWORK_OPERATOR_SETTINGS : String = "android.settings.NETWORK_OPERATOR_SETTINGS"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings#ACTION_NFCSHARING_SETTINGS>
pub const Settings_ACTION_NFCSHARING_SETTINGS : String = "android.settings.NFCSHARING_SETTINGS"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings#ACTION_NFC_PAYMENT_SETTINGS>
pub const Settings_ACTION_NFC_PAYMENT_SETTINGS : String = "android.settings.NFC_PAYMENT_SETTINGS"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings#ACTION_NFC_SETTINGS>
pub const Settings_ACTION_NFC_SETTINGS : String = "android.settings.NFC_SETTINGS"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings#ACTION_NIGHT_DISPLAY_SETTINGS>
pub const Settings_ACTION_NIGHT_DISPLAY_SETTINGS : String = "android.settings.NIGHT_DISPLAY_SETTINGS"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings#ACTION_NOTIFICATION_ASSISTANT_SETTINGS>
pub const Settings_ACTION_NOTIFICATION_ASSISTANT_SETTINGS : String = "android.settings.NOTIFICATION_ASSISTANT_SETTINGS"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings#ACTION_NOTIFICATION_LISTENER_DETAIL_SETTINGS>
pub const Settings_ACTION_NOTIFICATION_LISTENER_DETAIL_SETTINGS : String = "android.settings.NOTIFICATION_LISTENER_DETAIL_SETTINGS"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings#ACTION_NOTIFICATION_LISTENER_SETTINGS>
pub const Settings_ACTION_NOTIFICATION_LISTENER_SETTINGS : String = "android.settings.ACTION_NOTIFICATION_LISTENER_SETTINGS"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings#ACTION_NOTIFICATION_POLICY_ACCESS_SETTINGS>
pub const Settings_ACTION_NOTIFICATION_POLICY_ACCESS_SETTINGS : String = "android.settings.NOTIFICATION_POLICY_ACCESS_SETTINGS"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings#ACTION_PRINT_SETTINGS>
pub const Settings_ACTION_PRINT_SETTINGS : String = "android.settings.ACTION_PRINT_SETTINGS"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings#ACTION_PRIVACY_SETTINGS>
pub const Settings_ACTION_PRIVACY_SETTINGS : String = "android.settings.PRIVACY_SETTINGS"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings#ACTION_PROCESS_WIFI_EASY_CONNECT_URI>
pub const Settings_ACTION_PROCESS_WIFI_EASY_CONNECT_URI : String = "android.settings.PROCESS_WIFI_EASY_CONNECT_URI"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings#ACTION_QUICK_ACCESS_WALLET_SETTINGS>
pub const Settings_ACTION_QUICK_ACCESS_WALLET_SETTINGS : String = "android.settings.QUICK_ACCESS_WALLET_SETTINGS"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings#ACTION_QUICK_LAUNCH_SETTINGS>
pub const Settings_ACTION_QUICK_LAUNCH_SETTINGS : String = "android.settings.QUICK_LAUNCH_SETTINGS"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings#ACTION_REGIONAL_PREFERENCES_SETTINGS>
pub const Settings_ACTION_REGIONAL_PREFERENCES_SETTINGS : String = "android.settings.REGIONAL_PREFERENCES_SETTINGS"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings#ACTION_REQUEST_IGNORE_BATTERY_OPTIMIZATIONS>
pub const Settings_ACTION_REQUEST_IGNORE_BATTERY_OPTIMIZATIONS : String = "android.settings.REQUEST_IGNORE_BATTERY_OPTIMIZATIONS"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings#ACTION_REQUEST_MANAGE_MEDIA>
pub const Settings_ACTION_REQUEST_MANAGE_MEDIA : String = "android.settings.REQUEST_MANAGE_MEDIA"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings#ACTION_REQUEST_MEDIA_ROUTING_CONTROL>
pub const Settings_ACTION_REQUEST_MEDIA_ROUTING_CONTROL : String = "android.settings.REQUEST_MEDIA_ROUTING_CONTROL"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings#ACTION_REQUEST_SCHEDULE_EXACT_ALARM>
pub const Settings_ACTION_REQUEST_SCHEDULE_EXACT_ALARM : String = "android.settings.REQUEST_SCHEDULE_EXACT_ALARM"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings#ACTION_REQUEST_SET_AUTOFILL_SERVICE>
pub const Settings_ACTION_REQUEST_SET_AUTOFILL_SERVICE : String = "android.settings.REQUEST_SET_AUTOFILL_SERVICE"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings#ACTION_SATELLITE_SETTING>
pub const Settings_ACTION_SATELLITE_SETTING : String = "android.settings.SATELLITE_SETTING"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings#ACTION_SEARCH_SETTINGS>
pub const Settings_ACTION_SEARCH_SETTINGS : String = "android.search.action.SEARCH_SETTINGS"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings#ACTION_SECURITY_SETTINGS>
pub const Settings_ACTION_SECURITY_SETTINGS : String = "android.settings.SECURITY_SETTINGS"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings#ACTION_SETTINGS>
pub const Settings_ACTION_SETTINGS : String = "android.settings.SETTINGS"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings#ACTION_SETTINGS_EMBED_DEEP_LINK_ACTIVITY>
pub const Settings_ACTION_SETTINGS_EMBED_DEEP_LINK_ACTIVITY : String = "android.settings.SETTINGS_EMBED_DEEP_LINK_ACTIVITY"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings#ACTION_SHOW_REGULATORY_INFO>
pub const Settings_ACTION_SHOW_REGULATORY_INFO : String = "android.settings.SHOW_REGULATORY_INFO"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings#ACTION_SHOW_WORK_POLICY_INFO>
pub const Settings_ACTION_SHOW_WORK_POLICY_INFO : String = "android.settings.SHOW_WORK_POLICY_INFO"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings#ACTION_SOUND_SETTINGS>
pub const Settings_ACTION_SOUND_SETTINGS : String = "android.settings.SOUND_SETTINGS"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings#ACTION_STORAGE_VOLUME_ACCESS_SETTINGS>
pub const Settings_ACTION_STORAGE_VOLUME_ACCESS_SETTINGS : String = "android.settings.STORAGE_VOLUME_ACCESS_SETTINGS"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings#ACTION_SYNC_SETTINGS>
pub const Settings_ACTION_SYNC_SETTINGS : String = "android.settings.SYNC_SETTINGS"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings#ACTION_USAGE_ACCESS_SETTINGS>
pub const Settings_ACTION_USAGE_ACCESS_SETTINGS : String = "android.settings.USAGE_ACCESS_SETTINGS"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings#ACTION_USER_DICTIONARY_SETTINGS>
pub const Settings_ACTION_USER_DICTIONARY_SETTINGS : String = "android.settings.USER_DICTIONARY_SETTINGS"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings#ACTION_VOICE_CONTROL_AIRPLANE_MODE>
pub const Settings_ACTION_VOICE_CONTROL_AIRPLANE_MODE : String = "android.settings.VOICE_CONTROL_AIRPLANE_MODE"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings#ACTION_VOICE_CONTROL_BATTERY_SAVER_MODE>
pub const Settings_ACTION_VOICE_CONTROL_BATTERY_SAVER_MODE : String = "android.settings.VOICE_CONTROL_BATTERY_SAVER_MODE"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings#ACTION_VOICE_CONTROL_DO_NOT_DISTURB_MODE>
pub const Settings_ACTION_VOICE_CONTROL_DO_NOT_DISTURB_MODE : String = "android.settings.VOICE_CONTROL_DO_NOT_DISTURB_MODE"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings#ACTION_VOICE_INPUT_SETTINGS>
pub const Settings_ACTION_VOICE_INPUT_SETTINGS : String = "android.settings.VOICE_INPUT_SETTINGS"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings#ACTION_VPN_SETTINGS>
pub const Settings_ACTION_VPN_SETTINGS : String = "android.settings.VPN_SETTINGS"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings#ACTION_VR_LISTENER_SETTINGS>
pub const Settings_ACTION_VR_LISTENER_SETTINGS : String = "android.settings.VR_LISTENER_SETTINGS"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings#ACTION_WEBVIEW_SETTINGS>
pub const Settings_ACTION_WEBVIEW_SETTINGS : String = "android.settings.WEBVIEW_SETTINGS"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings#ACTION_WIFI_ADD_NETWORKS>
pub const Settings_ACTION_WIFI_ADD_NETWORKS : String = "android.settings.WIFI_ADD_NETWORKS"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings#ACTION_WIFI_IP_SETTINGS>
pub const Settings_ACTION_WIFI_IP_SETTINGS : String = "android.settings.WIFI_IP_SETTINGS"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings#ACTION_WIFI_SETTINGS>
pub const Settings_ACTION_WIFI_SETTINGS : String = "android.settings.WIFI_SETTINGS"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings#ACTION_WIRELESS_SETTINGS>
pub const Settings_ACTION_WIRELESS_SETTINGS : String = "android.settings.WIRELESS_SETTINGS"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings#ACTION_ZEN_MODE_PRIORITY_SETTINGS>
pub const Settings_ACTION_ZEN_MODE_PRIORITY_SETTINGS : String = "android.settings.ZEN_MODE_PRIORITY_SETTINGS"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings#ADD_WIFI_RESULT_ADD_OR_UPDATE_FAILED>
pub const Settings_ADD_WIFI_RESULT_ADD_OR_UPDATE_FAILED : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings#ADD_WIFI_RESULT_ALREADY_EXISTS>
pub const Settings_ADD_WIFI_RESULT_ALREADY_EXISTS : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings#ADD_WIFI_RESULT_SUCCESS>
pub const Settings_ADD_WIFI_RESULT_SUCCESS : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings#AUTHORITY>
pub const Settings_AUTHORITY : String = "settings"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings#EXTRA_ACCOUNT_TYPES>
pub const Settings_EXTRA_ACCOUNT_TYPES : String = "account_types"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings#EXTRA_AIRPLANE_MODE_ENABLED>
pub const Settings_EXTRA_AIRPLANE_MODE_ENABLED : String = "airplane_mode_enabled"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings#EXTRA_APP_PACKAGE>
pub const Settings_EXTRA_APP_PACKAGE : String = "android.provider.extra.APP_PACKAGE"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings#EXTRA_AUTHORITIES>
pub const Settings_EXTRA_AUTHORITIES : String = "authorities"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings#EXTRA_AUTOMATIC_ZEN_RULE_ID>
pub const Settings_EXTRA_AUTOMATIC_ZEN_RULE_ID : String = "android.provider.extra.AUTOMATIC_ZEN_RULE_ID"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings#EXTRA_BATTERY_SAVER_MODE_ENABLED>
pub const Settings_EXTRA_BATTERY_SAVER_MODE_ENABLED : String = "android.settings.extra.battery_saver_mode_enabled"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings#EXTRA_BIOMETRIC_AUTHENTICATORS_ALLOWED>
pub const Settings_EXTRA_BIOMETRIC_AUTHENTICATORS_ALLOWED : String = "android.provider.extra.BIOMETRIC_AUTHENTICATORS_ALLOWED"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings#EXTRA_CHANNEL_FILTER_LIST>
pub const Settings_EXTRA_CHANNEL_FILTER_LIST : String = "android.provider.extra.CHANNEL_FILTER_LIST"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings#EXTRA_CHANNEL_ID>
pub const Settings_EXTRA_CHANNEL_ID : String = "android.provider.extra.CHANNEL_ID"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings#EXTRA_CONVERSATION_ID>
pub const Settings_EXTRA_CONVERSATION_ID : String = "android.provider.extra.CONVERSATION_ID"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings#EXTRA_DO_NOT_DISTURB_MODE_ENABLED>
pub const Settings_EXTRA_DO_NOT_DISTURB_MODE_ENABLED : String = "android.settings.extra.do_not_disturb_mode_enabled"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings#EXTRA_DO_NOT_DISTURB_MODE_MINUTES>
pub const Settings_EXTRA_DO_NOT_DISTURB_MODE_MINUTES : String = "android.settings.extra.do_not_disturb_mode_minutes"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings#EXTRA_EASY_CONNECT_ATTEMPTED_SSID>
pub const Settings_EXTRA_EASY_CONNECT_ATTEMPTED_SSID : String = "android.provider.extra.EASY_CONNECT_ATTEMPTED_SSID"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings#EXTRA_EASY_CONNECT_BAND_LIST>
pub const Settings_EXTRA_EASY_CONNECT_BAND_LIST : String = "android.provider.extra.EASY_CONNECT_BAND_LIST"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings#EXTRA_EASY_CONNECT_CHANNEL_LIST>
pub const Settings_EXTRA_EASY_CONNECT_CHANNEL_LIST : String = "android.provider.extra.EASY_CONNECT_CHANNEL_LIST"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings#EXTRA_EASY_CONNECT_ERROR_CODE>
pub const Settings_EXTRA_EASY_CONNECT_ERROR_CODE : String = "android.provider.extra.EASY_CONNECT_ERROR_CODE"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings#EXTRA_INPUT_METHOD_ID>
pub const Settings_EXTRA_INPUT_METHOD_ID : String = "input_method_id"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings#EXTRA_NOTIFICATION_LISTENER_COMPONENT_NAME>
pub const Settings_EXTRA_NOTIFICATION_LISTENER_COMPONENT_NAME : String = "android.provider.extra.NOTIFICATION_LISTENER_COMPONENT_NAME"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings#EXTRA_SETTINGS_EMBEDDED_DEEP_LINK_HIGHLIGHT_MENU_KEY>
pub const Settings_EXTRA_SETTINGS_EMBEDDED_DEEP_LINK_HIGHLIGHT_MENU_KEY : String = "android.provider.extra.SETTINGS_EMBEDDED_DEEP_LINK_HIGHLIGHT_MENU_KEY"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings#EXTRA_SETTINGS_EMBEDDED_DEEP_LINK_INTENT_URI>
pub const Settings_EXTRA_SETTINGS_EMBEDDED_DEEP_LINK_INTENT_URI : String = "android.provider.extra.SETTINGS_EMBEDDED_DEEP_LINK_INTENT_URI"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings#EXTRA_SUB_ID>
pub const Settings_EXTRA_SUB_ID : String = "android.provider.extra.SUB_ID"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings#EXTRA_SUPERVISOR_RESTRICTED_SETTING_KEY>
pub const Settings_EXTRA_SUPERVISOR_RESTRICTED_SETTING_KEY : String = "android.provider.extra.SUPERVISOR_RESTRICTED_SETTING_KEY"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings#EXTRA_WIFI_NETWORK_LIST>
pub const Settings_EXTRA_WIFI_NETWORK_LIST : String = "android.provider.extra.WIFI_NETWORK_LIST"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings#EXTRA_WIFI_NETWORK_RESULT_LIST>
pub const Settings_EXTRA_WIFI_NETWORK_RESULT_LIST : String = "android.provider.extra.WIFI_NETWORK_RESULT_LIST"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings#INTENT_CATEGORY_USAGE_ACCESS_CONFIG>
pub const Settings_INTENT_CATEGORY_USAGE_ACCESS_CONFIG : String = "android.intent.category.USAGE_ACCESS_CONFIG"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings#METADATA_USAGE_ACCESS_REASON>
pub const Settings_METADATA_USAGE_ACCESS_REASON : String = "android.settings.metadata.USAGE_ACCESS_REASON"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings#SUPERVISOR_VERIFICATION_SETTING_BIOMETRICS>
pub const Settings_SUPERVISOR_VERIFICATION_SETTING_BIOMETRICS : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings#SUPERVISOR_VERIFICATION_SETTING_UNKNOWN>
pub const Settings_SUPERVISOR_VERIFICATION_SETTING_UNKNOWN : Int32 = 0

///|
let m_settings__can_draw_overlays : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/Settings", b"canDrawOverlays", b"(Landroid/content/Context;)Z",
  true,
)

///|
/// Checks if the specified context can draw on top of other apps.
/// Docs: <https://developer.android.com/reference/android/provider/Settings#canDrawOverlays(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] Settings::can_draw_overlays(
  context : T,
) -> Bool {
  let value = m_settings__can_draw_overlays.invoke_static_bool_obj(
    context.as_context().as_jobject(),
  )
  value
}

///|
let m_settings__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/Settings", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings#Settings()>
pub fn Settings::new() -> Settings {
  let made = m_settings__new.invoke_new_0()
  match made {
    Some(obj) => Settings::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Settings::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] Settings::cast(obj : T) -> Settings? {
  @JniRuntime.cast(obj.as_jobject())
}
