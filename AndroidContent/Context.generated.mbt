///|
/// Interface to global information about an application environment.
/// Docs: <https://developer.android.com/reference/android/content/Context>
/// java: android.content.Context
pub struct Context(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Context with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Context with fn from_jobject(obj) {
  Context(obj)
}

///|
pub impl @JniRuntime.JavaObject for Context with fn static_class_name() {
  Some(b"android/content/Context")
}

///|
pub impl Eq for Context with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Context with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Context with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Context with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Context with Eq::{equal, not_equal}

///|
pub extend Context with Hash::{hash_combine, hash}

///|
pub extend Context with Show::{output, to_string}

///|
pub impl @debug.Debug for Context with fn to_repr(self) {
  @debug.Repr::opaque_("Context", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Context with @debug.Debug::{to_repr}

///|
pub(open) trait IsContext {
  fn as_context(Self) -> Context
}

///|
pub impl IsContext for Context with fn as_context(self) {
  self
}

///|
pub extend Context with IsContext::{as_context}

///|
pub impl @JavaLang.IsObject for Context with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Context with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/content/Context#ACCESSIBILITY_SERVICE>
pub const Context_ACCESSIBILITY_SERVICE : String = "accessibility"

///|
/// Docs: <https://developer.android.com/reference/android/content/Context#ACCOUNT_SERVICE>
pub const Context_ACCOUNT_SERVICE : String = "account"

///|
/// Docs: <https://developer.android.com/reference/android/content/Context#ACTIVITY_SERVICE>
pub const Context_ACTIVITY_SERVICE : String = "activity"

///|
/// Docs: <https://developer.android.com/reference/android/content/Context#ALARM_SERVICE>
pub const Context_ALARM_SERVICE : String = "alarm"

///|
/// Docs: <https://developer.android.com/reference/android/content/Context#APPWIDGET_SERVICE>
pub const Context_APPWIDGET_SERVICE : String = "appwidget"

///|
/// Docs: <https://developer.android.com/reference/android/content/Context#APP_OPS_SERVICE>
pub const Context_APP_OPS_SERVICE : String = "appops"

///|
/// Docs: <https://developer.android.com/reference/android/content/Context#APP_SEARCH_SERVICE>
pub const Context_APP_SEARCH_SERVICE : String = "app_search"

///|
/// Docs: <https://developer.android.com/reference/android/content/Context#AUDIO_SERVICE>
pub const Context_AUDIO_SERVICE : String = "audio"

///|
/// Docs: <https://developer.android.com/reference/android/content/Context#BATTERY_SERVICE>
pub const Context_BATTERY_SERVICE : String = "batterymanager"

///|
/// Docs: <https://developer.android.com/reference/android/content/Context#BIND_ABOVE_CLIENT>
pub const Context_BIND_ABOVE_CLIENT : Int32 = 8

///|
/// Docs: <https://developer.android.com/reference/android/content/Context#BIND_ADJUST_WITH_ACTIVITY>
pub const Context_BIND_ADJUST_WITH_ACTIVITY : Int32 = 128

///|
/// Docs: <https://developer.android.com/reference/android/content/Context#BIND_ALLOW_ACTIVITY_STARTS>
pub const Context_BIND_ALLOW_ACTIVITY_STARTS : Int32 = 512

///|
/// Docs: <https://developer.android.com/reference/android/content/Context#BIND_ALLOW_OOM_MANAGEMENT>
pub const Context_BIND_ALLOW_OOM_MANAGEMENT : Int32 = 16

///|
/// Docs: <https://developer.android.com/reference/android/content/Context#BIND_AUTO_CREATE>
pub const Context_BIND_AUTO_CREATE : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/content/Context#BIND_DEBUG_UNBIND>
pub const Context_BIND_DEBUG_UNBIND : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/content/Context#BIND_EXTERNAL_SERVICE>
pub const Context_BIND_EXTERNAL_SERVICE : Int32 = -2147483648

///|
/// Docs: <https://developer.android.com/reference/android/content/Context#BIND_EXTERNAL_SERVICE_LONG>
pub const Context_BIND_EXTERNAL_SERVICE_LONG : Int64 = 4611686018427387904L

///|
/// Docs: <https://developer.android.com/reference/android/content/Context#BIND_IMPORTANT>
pub const Context_BIND_IMPORTANT : Int32 = 64

///|
/// Docs: <https://developer.android.com/reference/android/content/Context#BIND_INCLUDE_CAPABILITIES>
pub const Context_BIND_INCLUDE_CAPABILITIES : Int32 = 4096

///|
/// Docs: <https://developer.android.com/reference/android/content/Context#BIND_NOT_FOREGROUND>
pub const Context_BIND_NOT_FOREGROUND : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/content/Context#BIND_NOT_PERCEPTIBLE>
pub const Context_BIND_NOT_PERCEPTIBLE : Int32 = 256

///|
/// Docs: <https://developer.android.com/reference/android/content/Context#BIND_PACKAGE_ISOLATED_PROCESS>
pub const Context_BIND_PACKAGE_ISOLATED_PROCESS : Int32 = 16384

///|
/// Docs: <https://developer.android.com/reference/android/content/Context#BIND_SHARED_ISOLATED_PROCESS>
pub const Context_BIND_SHARED_ISOLATED_PROCESS : Int32 = 8192

///|
/// Docs: <https://developer.android.com/reference/android/content/Context#BIND_WAIVE_PRIORITY>
pub const Context_BIND_WAIVE_PRIORITY : Int32 = 32

///|
/// Docs: <https://developer.android.com/reference/android/content/Context#BIOMETRIC_SERVICE>
pub const Context_BIOMETRIC_SERVICE : String = "biometric"

///|
/// Docs: <https://developer.android.com/reference/android/content/Context#BLOB_STORE_SERVICE>
pub const Context_BLOB_STORE_SERVICE : String = "blob_store"

///|
/// Docs: <https://developer.android.com/reference/android/content/Context#BLUETOOTH_SERVICE>
pub const Context_BLUETOOTH_SERVICE : String = "bluetooth"

///|
/// Docs: <https://developer.android.com/reference/android/content/Context#BUGREPORT_SERVICE>
pub const Context_BUGREPORT_SERVICE : String = "bugreport"

///|
/// Docs: <https://developer.android.com/reference/android/content/Context#CAMERA_SERVICE>
pub const Context_CAMERA_SERVICE : String = "camera"

///|
/// Docs: <https://developer.android.com/reference/android/content/Context#CAPTIONING_SERVICE>
pub const Context_CAPTIONING_SERVICE : String = "captioning"

///|
/// Docs: <https://developer.android.com/reference/android/content/Context#CARRIER_CONFIG_SERVICE>
pub const Context_CARRIER_CONFIG_SERVICE : String = "carrier_config"

///|
/// Docs: <https://developer.android.com/reference/android/content/Context#CLIPBOARD_SERVICE>
pub const Context_CLIPBOARD_SERVICE : String = "clipboard"

///|
/// Docs: <https://developer.android.com/reference/android/content/Context#COMPANION_DEVICE_SERVICE>
pub const Context_COMPANION_DEVICE_SERVICE : String = "companiondevice"

///|
/// Docs: <https://developer.android.com/reference/android/content/Context#CONNECTIVITY_DIAGNOSTICS_SERVICE>
pub const Context_CONNECTIVITY_DIAGNOSTICS_SERVICE : String = "connectivity_diagnostics"

///|
/// Docs: <https://developer.android.com/reference/android/content/Context#CONNECTIVITY_SERVICE>
pub const Context_CONNECTIVITY_SERVICE : String = "connectivity"

///|
/// Docs: <https://developer.android.com/reference/android/content/Context#CONSUMER_IR_SERVICE>
pub const Context_CONSUMER_IR_SERVICE : String = "consumer_ir"

///|
/// Docs: <https://developer.android.com/reference/android/content/Context#CONTACT_KEYS_SERVICE>
pub const Context_CONTACT_KEYS_SERVICE : String = "contact_keys"

///|
/// Docs: <https://developer.android.com/reference/android/content/Context#CONTEXT_IGNORE_SECURITY>
pub const Context_CONTEXT_IGNORE_SECURITY : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/content/Context#CONTEXT_INCLUDE_CODE>
pub const Context_CONTEXT_INCLUDE_CODE : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/content/Context#CONTEXT_RESTRICTED>
pub const Context_CONTEXT_RESTRICTED : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/content/Context#CREDENTIAL_SERVICE>
pub const Context_CREDENTIAL_SERVICE : String = "credential"

///|
/// Docs: <https://developer.android.com/reference/android/content/Context#CROSS_PROFILE_APPS_SERVICE>
pub const Context_CROSS_PROFILE_APPS_SERVICE : String = "crossprofileapps"

///|
/// Docs: <https://developer.android.com/reference/android/content/Context#DEVICE_ID_DEFAULT>
pub const Context_DEVICE_ID_DEFAULT : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/content/Context#DEVICE_ID_INVALID>
pub const Context_DEVICE_ID_INVALID : Int32 = -1

///|
/// Docs: <https://developer.android.com/reference/android/content/Context#DEVICE_LOCK_SERVICE>
pub const Context_DEVICE_LOCK_SERVICE : String = "device_lock"

///|
/// Docs: <https://developer.android.com/reference/android/content/Context#DEVICE_POLICY_SERVICE>
pub const Context_DEVICE_POLICY_SERVICE : String = "device_policy"

///|
/// Docs: <https://developer.android.com/reference/android/content/Context#DISPLAY_HASH_SERVICE>
pub const Context_DISPLAY_HASH_SERVICE : String = "display_hash"

///|
/// Docs: <https://developer.android.com/reference/android/content/Context#DISPLAY_SERVICE>
pub const Context_DISPLAY_SERVICE : String = "display"

///|
/// Docs: <https://developer.android.com/reference/android/content/Context#DOMAIN_VERIFICATION_SERVICE>
pub const Context_DOMAIN_VERIFICATION_SERVICE : String = "domain_verification"

///|
/// Docs: <https://developer.android.com/reference/android/content/Context#DOWNLOAD_SERVICE>
pub const Context_DOWNLOAD_SERVICE : String = "download"

///|
/// Docs: <https://developer.android.com/reference/android/content/Context#DROPBOX_SERVICE>
pub const Context_DROPBOX_SERVICE : String = "dropbox"

///|
/// Docs: <https://developer.android.com/reference/android/content/Context#EUICC_SERVICE>
pub const Context_EUICC_SERVICE : String = "euicc"

///|
/// Docs: <https://developer.android.com/reference/android/content/Context#FILE_INTEGRITY_SERVICE>
pub const Context_FILE_INTEGRITY_SERVICE : String = "file_integrity"

///|
/// Docs: <https://developer.android.com/reference/android/content/Context#FINGERPRINT_SERVICE>
pub const Context_FINGERPRINT_SERVICE : String = "fingerprint"

///|
/// Docs: <https://developer.android.com/reference/android/content/Context#GAME_SERVICE>
pub const Context_GAME_SERVICE : String = "game"

///|
/// Docs: <https://developer.android.com/reference/android/content/Context#GRAMMATICAL_INFLECTION_SERVICE>
pub const Context_GRAMMATICAL_INFLECTION_SERVICE : String = "grammatical_inflection"

///|
/// Docs: <https://developer.android.com/reference/android/content/Context#HARDWARE_PROPERTIES_SERVICE>
pub const Context_HARDWARE_PROPERTIES_SERVICE : String = "hardware_properties"

///|
/// Docs: <https://developer.android.com/reference/android/content/Context#HEALTHCONNECT_SERVICE>
pub const Context_HEALTHCONNECT_SERVICE : String = "healthconnect"

///|
/// Docs: <https://developer.android.com/reference/android/content/Context#INPUT_METHOD_SERVICE>
pub const Context_INPUT_METHOD_SERVICE : String = "input_method"

///|
/// Docs: <https://developer.android.com/reference/android/content/Context#INPUT_SERVICE>
pub const Context_INPUT_SERVICE : String = "input"

///|
/// Docs: <https://developer.android.com/reference/android/content/Context#IPSEC_SERVICE>
pub const Context_IPSEC_SERVICE : String = "ipsec"

///|
/// Docs: <https://developer.android.com/reference/android/content/Context#JOB_SCHEDULER_SERVICE>
pub const Context_JOB_SCHEDULER_SERVICE : String = "jobscheduler"

///|
/// Docs: <https://developer.android.com/reference/android/content/Context#KEYGUARD_SERVICE>
pub const Context_KEYGUARD_SERVICE : String = "keyguard"

///|
/// Docs: <https://developer.android.com/reference/android/content/Context#LAUNCHER_APPS_SERVICE>
pub const Context_LAUNCHER_APPS_SERVICE : String = "launcherapps"

///|
/// Docs: <https://developer.android.com/reference/android/content/Context#LAYOUT_INFLATER_SERVICE>
pub const Context_LAYOUT_INFLATER_SERVICE : String = "layout_inflater"

///|
/// Docs: <https://developer.android.com/reference/android/content/Context#LOCALE_SERVICE>
pub const Context_LOCALE_SERVICE : String = "locale"

///|
/// Docs: <https://developer.android.com/reference/android/content/Context#LOCATION_SERVICE>
pub const Context_LOCATION_SERVICE : String = "location"

///|
/// Docs: <https://developer.android.com/reference/android/content/Context#MEDIA_COMMUNICATION_SERVICE>
pub const Context_MEDIA_COMMUNICATION_SERVICE : String = "media_communication"

///|
/// Docs: <https://developer.android.com/reference/android/content/Context#MEDIA_METRICS_SERVICE>
pub const Context_MEDIA_METRICS_SERVICE : String = "media_metrics"

///|
/// Docs: <https://developer.android.com/reference/android/content/Context#MEDIA_PROJECTION_SERVICE>
pub const Context_MEDIA_PROJECTION_SERVICE : String = "media_projection"

///|
/// Docs: <https://developer.android.com/reference/android/content/Context#MEDIA_ROUTER_SERVICE>
pub const Context_MEDIA_ROUTER_SERVICE : String = "media_router"

///|
/// Docs: <https://developer.android.com/reference/android/content/Context#MEDIA_SESSION_SERVICE>
pub const Context_MEDIA_SESSION_SERVICE : String = "media_session"

///|
/// Docs: <https://developer.android.com/reference/android/content/Context#MIDI_SERVICE>
pub const Context_MIDI_SERVICE : String = "midi"

///|
/// Docs: <https://developer.android.com/reference/android/content/Context#MODE_APPEND>
pub const Context_MODE_APPEND : Int32 = 32768

///|
/// Docs: <https://developer.android.com/reference/android/content/Context#MODE_ENABLE_WRITE_AHEAD_LOGGING>
pub const Context_MODE_ENABLE_WRITE_AHEAD_LOGGING : Int32 = 8

///|
/// Docs: <https://developer.android.com/reference/android/content/Context#MODE_MULTI_PROCESS>
pub const Context_MODE_MULTI_PROCESS : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/content/Context#MODE_NO_LOCALIZED_COLLATORS>
pub const Context_MODE_NO_LOCALIZED_COLLATORS : Int32 = 16

///|
/// Docs: <https://developer.android.com/reference/android/content/Context#MODE_PRIVATE>
pub const Context_MODE_PRIVATE : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/content/Context#MODE_WORLD_READABLE>
pub const Context_MODE_WORLD_READABLE : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/content/Context#MODE_WORLD_WRITEABLE>
pub const Context_MODE_WORLD_WRITEABLE : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/content/Context#NETWORK_STATS_SERVICE>
pub const Context_NETWORK_STATS_SERVICE : String = "netstats"

///|
/// Docs: <https://developer.android.com/reference/android/content/Context#NFC_SERVICE>
pub const Context_NFC_SERVICE : String = "nfc"

///|
/// Docs: <https://developer.android.com/reference/android/content/Context#NOTIFICATION_SERVICE>
pub const Context_NOTIFICATION_SERVICE : String = "notification"

///|
/// Docs: <https://developer.android.com/reference/android/content/Context#NSD_SERVICE>
pub const Context_NSD_SERVICE : String = "servicediscovery"

///|
/// Docs: <https://developer.android.com/reference/android/content/Context#OVERLAY_SERVICE>
pub const Context_OVERLAY_SERVICE : String = "overlay"

///|
/// Docs: <https://developer.android.com/reference/android/content/Context#PEOPLE_SERVICE>
pub const Context_PEOPLE_SERVICE : String = "people"

///|
/// Docs: <https://developer.android.com/reference/android/content/Context#PERFORMANCE_HINT_SERVICE>
pub const Context_PERFORMANCE_HINT_SERVICE : String = "performance_hint"

///|
/// Docs: <https://developer.android.com/reference/android/content/Context#PERSISTENT_DATA_BLOCK_SERVICE>
pub const Context_PERSISTENT_DATA_BLOCK_SERVICE : String = "persistent_data_block"

///|
/// Docs: <https://developer.android.com/reference/android/content/Context#POWER_SERVICE>
pub const Context_POWER_SERVICE : String = "power"

///|
/// Docs: <https://developer.android.com/reference/android/content/Context#PRINT_SERVICE>
pub const Context_PRINT_SERVICE : String = "print"

///|
/// Docs: <https://developer.android.com/reference/android/content/Context#PROFILING_SERVICE>
pub const Context_PROFILING_SERVICE : String = "profiling"

///|
/// Docs: <https://developer.android.com/reference/android/content/Context#RECEIVER_EXPORTED>
pub const Context_RECEIVER_EXPORTED : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/content/Context#RECEIVER_NOT_EXPORTED>
pub const Context_RECEIVER_NOT_EXPORTED : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/content/Context#RECEIVER_VISIBLE_TO_INSTANT_APPS>
pub const Context_RECEIVER_VISIBLE_TO_INSTANT_APPS : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/content/Context#RESTRICTIONS_SERVICE>
pub const Context_RESTRICTIONS_SERVICE : String = "restrictions"

///|
/// Docs: <https://developer.android.com/reference/android/content/Context#ROLE_SERVICE>
pub const Context_ROLE_SERVICE : String = "role"

///|
/// Docs: <https://developer.android.com/reference/android/content/Context#SEARCH_SERVICE>
pub const Context_SEARCH_SERVICE : String = "search"

///|
/// Docs: <https://developer.android.com/reference/android/content/Context#SECURITY_STATE_SERVICE>
pub const Context_SECURITY_STATE_SERVICE : String = "security_state"

///|
/// Docs: <https://developer.android.com/reference/android/content/Context#SENSOR_SERVICE>
pub const Context_SENSOR_SERVICE : String = "sensor"

///|
/// Docs: <https://developer.android.com/reference/android/content/Context#SHORTCUT_SERVICE>
pub const Context_SHORTCUT_SERVICE : String = "shortcut"

///|
/// Docs: <https://developer.android.com/reference/android/content/Context#STATUS_BAR_SERVICE>
pub const Context_STATUS_BAR_SERVICE : String = "statusbar"

///|
/// Docs: <https://developer.android.com/reference/android/content/Context#STORAGE_SERVICE>
pub const Context_STORAGE_SERVICE : String = "storage"

///|
/// Docs: <https://developer.android.com/reference/android/content/Context#STORAGE_STATS_SERVICE>
pub const Context_STORAGE_STATS_SERVICE : String = "storagestats"

///|
/// Docs: <https://developer.android.com/reference/android/content/Context#SYSTEM_HEALTH_SERVICE>
pub const Context_SYSTEM_HEALTH_SERVICE : String = "systemhealth"

///|
/// Docs: <https://developer.android.com/reference/android/content/Context#TELECOM_SERVICE>
pub const Context_TELECOM_SERVICE : String = "telecom"

///|
/// Docs: <https://developer.android.com/reference/android/content/Context#TELEPHONY_IMS_SERVICE>
pub const Context_TELEPHONY_IMS_SERVICE : String = "telephony_ims"

///|
/// Docs: <https://developer.android.com/reference/android/content/Context#TELEPHONY_SERVICE>
pub const Context_TELEPHONY_SERVICE : String = "phone"

///|
/// Docs: <https://developer.android.com/reference/android/content/Context#TELEPHONY_SUBSCRIPTION_SERVICE>
pub const Context_TELEPHONY_SUBSCRIPTION_SERVICE : String = "telephony_subscription_service"

///|
/// Docs: <https://developer.android.com/reference/android/content/Context#TEXT_CLASSIFICATION_SERVICE>
pub const Context_TEXT_CLASSIFICATION_SERVICE : String = "textclassification"

///|
/// Docs: <https://developer.android.com/reference/android/content/Context#TEXT_SERVICES_MANAGER_SERVICE>
pub const Context_TEXT_SERVICES_MANAGER_SERVICE : String = "textservices"

///|
/// Docs: <https://developer.android.com/reference/android/content/Context#TV_INPUT_SERVICE>
pub const Context_TV_INPUT_SERVICE : String = "tv_input"

///|
/// Docs: <https://developer.android.com/reference/android/content/Context#TV_INTERACTIVE_APP_SERVICE>
pub const Context_TV_INTERACTIVE_APP_SERVICE : String = "tv_interactive_app"

///|
/// Docs: <https://developer.android.com/reference/android/content/Context#UI_MODE_SERVICE>
pub const Context_UI_MODE_SERVICE : String = "uimode"

///|
/// Docs: <https://developer.android.com/reference/android/content/Context#USAGE_STATS_SERVICE>
pub const Context_USAGE_STATS_SERVICE : String = "usagestats"

///|
/// Docs: <https://developer.android.com/reference/android/content/Context#USB_SERVICE>
pub const Context_USB_SERVICE : String = "usb"

///|
/// Docs: <https://developer.android.com/reference/android/content/Context#USER_SERVICE>
pub const Context_USER_SERVICE : String = "user"

///|
/// Docs: <https://developer.android.com/reference/android/content/Context#VIBRATOR_MANAGER_SERVICE>
pub const Context_VIBRATOR_MANAGER_SERVICE : String = "vibrator_manager"

///|
/// Docs: <https://developer.android.com/reference/android/content/Context#VIBRATOR_SERVICE>
pub const Context_VIBRATOR_SERVICE : String = "vibrator"

///|
/// Docs: <https://developer.android.com/reference/android/content/Context#VIRTUAL_DEVICE_SERVICE>
pub const Context_VIRTUAL_DEVICE_SERVICE : String = "virtualdevice"

///|
/// Docs: <https://developer.android.com/reference/android/content/Context#VPN_MANAGEMENT_SERVICE>
pub const Context_VPN_MANAGEMENT_SERVICE : String = "vpn_management"

///|
/// Docs: <https://developer.android.com/reference/android/content/Context#WALLPAPER_SERVICE>
pub const Context_WALLPAPER_SERVICE : String = "wallpaper"

///|
/// Docs: <https://developer.android.com/reference/android/content/Context#WIFI_AWARE_SERVICE>
pub const Context_WIFI_AWARE_SERVICE : String = "wifiaware"

///|
/// Docs: <https://developer.android.com/reference/android/content/Context#WIFI_P2P_SERVICE>
pub const Context_WIFI_P2P_SERVICE : String = "wifip2p"

///|
/// Docs: <https://developer.android.com/reference/android/content/Context#WIFI_RTT_RANGING_SERVICE>
pub const Context_WIFI_RTT_RANGING_SERVICE : String = "wifirtt"

///|
/// Docs: <https://developer.android.com/reference/android/content/Context#WIFI_SERVICE>
pub const Context_WIFI_SERVICE : String = "wifi"

///|
/// Docs: <https://developer.android.com/reference/android/content/Context#WINDOW_SERVICE>
pub const Context_WINDOW_SERVICE : String = "window"

///|
let m_context__application_context : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Context", b"getApplicationContext", b"()Landroid/content/Context;",
  false,
)

///|
/// Return the context of the single, global Application object of the current process.
/// Docs: <https://developer.android.com/reference/android/content/Context#getApplicationContext()>
pub fn Context::application_context(self : Context) -> Context {
  let value = m_context__application_context.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      Context::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Context::from_jobject(obj)
  }
}

///|
let m_context__application_info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Context", b"getApplicationInfo", b"()Landroid/content/pm/ApplicationInfo;",
  false,
)

///|
/// Return the full application info for this context's package.
/// Docs: <https://developer.android.com/reference/android/content/Context#getApplicationInfo()>
pub fn Context::application_info(self : Context) -> @JniRuntime.JObject? {
  let value = m_context__application_info.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObject::from_jobject(obj))
  }
}

///|
let m_context__assets : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Context", b"getAssets", b"()Landroid/content/res/AssetManager;",
  false,
)

///|
/// Returns an AssetManager instance for the application's package.
/// Docs: <https://developer.android.com/reference/android/content/Context#getAssets()>
pub fn Context::assets(self : Context) -> @AndroidContentRes.AssetManager {
  let value = m_context__assets.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidContentRes.AssetManager::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidContentRes.AssetManager::from_jobject(obj)
  }
}

///|
let m_context__attribution_source : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Context", b"getAttributionSource", b"()Landroid/content/AttributionSource;",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/Context#getAttributionSource()>
pub fn Context::attribution_source(
  self : Context,
) -> AttributionSource raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_context__attribution_source.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      AttributionSource::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AttributionSource::from_jobject(obj)
  }
}

///|
pub fn Context::attribution_source_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_context__attribution_tag : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Context", b"getAttributionTag", b"()Ljava/lang/String;", false,
)

///|
/// Attribution can be used in complex apps to logically separate parts of the app.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/Context#getAttributionTag()>
pub fn Context::attribution_tag(
  self : Context,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_context__attribution_tag.invoke_string_0(self.0)
  value
}

///|
pub fn Context::attribution_tag_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_context__bind_isolated_service : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Context", b"bindIsolatedService", b"(Landroid/content/Intent;ILjava/lang/String;Ljava/util/concurrent/Executor;Landroid/content/ServiceConnection;)Z",
  false,
)

///|
/// Variation of `#bindService` that, in the specific case of isolated services, allows the caller to generate multiple instances of a service from a single component declaration.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/Context#bindIsolatedService(android.content.Intent,%20int,%20java.lang.String,%20java.util.concurrent.Executor,%20android.content.ServiceConnection)>
pub fn[
  T0 : IsIntent,
  T3 : @JavaUtilConcurrent.IsExecutor,
  T4 : IsServiceConnection,
] Context::bind_isolated_service(
  self : Context,
  service : T0,
  flags : Int32,
  instance_name : String,
  executor : T3,
  conn : T4,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_context__bind_isolated_service.borrow_args(5)
  let held0 = service.as_intent().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, flags)
  args.set_string(2, instance_name)
  let held3 = executor.as_executor().as_jobject()
  args.set_obj(3, held3)
  let held4 = conn.as_service_connection().as_jobject()
  args.set_obj(4, held4)
  let value = m_context__bind_isolated_service.invoke_bool(self.0, args)
  args.drop_locals()
  m_context__bind_isolated_service.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
  value
}

///|
pub fn Context::bind_isolated_service_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_context__bind_isolated_service_bind_service_flags_string_executor_service_connection : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Context", b"bindIsolatedService", b"(Landroid/content/Intent;Landroid/content/Context$BindServiceFlags;Ljava/lang/String;Ljava/util/concurrent/Executor;Landroid/content/ServiceConnection;)Z",
  false,
)

///|
/// See `#bindIsolatedService(Intent, int, String, Executor,ServiceConnection)` Call `BindServiceFlags#of(long)` to obtain a BindServiceFlags object.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/Context#bindIsolatedService(android.content.Intent,%20android.content.Context.BindServiceFlags,%20java.lang.String,%20java.util.concurrent.Executor,%20android.content.ServiceConnection)>
pub fn[
  T0 : IsIntent,
  T1 : IsContext_BindServiceFlags,
  T3 : @JavaUtilConcurrent.IsExecutor,
  T4 : IsServiceConnection,
] Context::bind_isolated_service_bind_service_flags_string_executor_service_connection(
  self : Context,
  service : T0,
  flags : T1,
  instance_name : String,
  executor : T3,
  conn : T4,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_context__bind_isolated_service_bind_service_flags_string_executor_service_connection.borrow_args(
    5,
  )
  let held0 = service.as_intent().as_jobject()
  args.set_obj(0, held0)
  let held1 = flags.as_context_bind_service_flags().as_jobject()
  args.set_obj(1, held1)
  args.set_string(2, instance_name)
  let held3 = executor.as_executor().as_jobject()
  args.set_obj(3, held3)
  let held4 = conn.as_service_connection().as_jobject()
  args.set_obj(4, held4)
  let value = m_context__bind_isolated_service_bind_service_flags_string_executor_service_connection.invoke_bool(
    self.0,
    args,
  )
  args.drop_locals()
  m_context__bind_isolated_service_bind_service_flags_string_executor_service_connection.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
  value
}

///|
pub fn Context::bind_isolated_service_bind_service_flags_string_executor_service_connection_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_context__bind_service : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Context", b"bindService", b"(Landroid/content/Intent;Landroid/content/ServiceConnection;I)Z",
  false,
)

///|
/// Connects to an application service, creating it if needed.
/// Docs: <https://developer.android.com/reference/android/content/Context#bindService(android.content.Intent,%20android.content.ServiceConnection,%20int)>
pub fn[T0 : IsIntent, T1 : IsServiceConnection] Context::bind_service(
  self : Context,
  service : T0,
  conn : T1,
  flags : Int32,
) -> Bool {
  let args = m_context__bind_service.borrow_args(3)
  let held0 = service.as_intent().as_jobject()
  args.set_obj(0, held0)
  let held1 = conn.as_service_connection().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, flags)
  let value = m_context__bind_service.invoke_bool(self.0, args)
  m_context__bind_service.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_context__bind_service_as_user : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Context", b"bindServiceAsUser", b"(Landroid/content/Intent;Landroid/content/ServiceConnection;ILandroid/os/UserHandle;)Z",
  false,
)

///|
/// Binds to a service in the given `user` in the same manner as `#bindService`.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/Context#bindServiceAsUser(android.content.Intent,%20android.content.ServiceConnection,%20int,%20android.os.UserHandle)>
pub fn[T0 : IsIntent, T1 : IsServiceConnection, T3 : @AndroidOs.IsUserHandle] Context::bind_service_as_user(
  self : Context,
  service : T0,
  conn : T1,
  flags : Int32,
  user : T3,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_context__bind_service_as_user.borrow_args(4)
  let held0 = service.as_intent().as_jobject()
  args.set_obj(0, held0)
  let held1 = conn.as_service_connection().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, flags)
  let held3 = user.as_user_handle().as_jobject()
  args.set_obj(3, held3)
  let value = m_context__bind_service_as_user.invoke_bool(self.0, args)
  m_context__bind_service_as_user.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held3)
  value
}

///|
pub fn Context::bind_service_as_user_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_context__bind_service_as_user_bind_service_flags_user_handle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Context", b"bindServiceAsUser", b"(Landroid/content/Intent;Landroid/content/ServiceConnection;Landroid/content/Context$BindServiceFlags;Landroid/os/UserHandle;)Z",
  false,
)

///|
/// See `#bindServiceAsUser(Intent, ServiceConnection, int, UserHandle)` Call `BindServiceFlags#of(long)` to obtain a BindServiceFlags object.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/Context#bindServiceAsUser(android.content.Intent,%20android.content.ServiceConnection,%20android.content.Context.BindServiceFlags,%20android.os.UserHandle)>
pub fn[
  T0 : IsIntent,
  T1 : IsServiceConnection,
  T2 : IsContext_BindServiceFlags,
  T3 : @AndroidOs.IsUserHandle,
] Context::bind_service_as_user_bind_service_flags_user_handle(
  self : Context,
  service : T0,
  conn : T1,
  flags : T2,
  user : T3,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_context__bind_service_as_user_bind_service_flags_user_handle.borrow_args(
    4,
  )
  let held0 = service.as_intent().as_jobject()
  args.set_obj(0, held0)
  let held1 = conn.as_service_connection().as_jobject()
  args.set_obj(1, held1)
  let held2 = flags.as_context_bind_service_flags().as_jobject()
  args.set_obj(2, held2)
  let held3 = user.as_user_handle().as_jobject()
  args.set_obj(3, held3)
  let value = m_context__bind_service_as_user_bind_service_flags_user_handle.invoke_bool(
    self.0,
    args,
  )
  m_context__bind_service_as_user_bind_service_flags_user_handle.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  value
}

///|
pub fn Context::bind_service_as_user_bind_service_flags_user_handle_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_context__bind_service_bind_service_flags : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Context", b"bindService", b"(Landroid/content/Intent;Landroid/content/ServiceConnection;Landroid/content/Context$BindServiceFlags;)Z",
  false,
)

///|
/// See `#bindService(Intent, ServiceConnection, int)` Call `BindServiceFlags#of(long)` to obtain a BindServiceFlags object.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/Context#bindService(android.content.Intent,%20android.content.ServiceConnection,%20android.content.Context.BindServiceFlags)>
pub fn[T0 : IsIntent, T1 : IsServiceConnection, T2 : IsContext_BindServiceFlags] Context::bind_service_bind_service_flags(
  self : Context,
  service : T0,
  conn : T1,
  flags : T2,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_context__bind_service_bind_service_flags.borrow_args(3)
  let held0 = service.as_intent().as_jobject()
  args.set_obj(0, held0)
  let held1 = conn.as_service_connection().as_jobject()
  args.set_obj(1, held1)
  let held2 = flags.as_context_bind_service_flags().as_jobject()
  args.set_obj(2, held2)
  let value = m_context__bind_service_bind_service_flags.invoke_bool(
    self.0,
    args,
  )
  m_context__bind_service_bind_service_flags.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  value
}

///|
pub fn Context::bind_service_bind_service_flags_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_context__bind_service_bind_service_flags_executor_service_connection : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Context", b"bindService", b"(Landroid/content/Intent;Landroid/content/Context$BindServiceFlags;Ljava/util/concurrent/Executor;Landroid/content/ServiceConnection;)Z",
  false,
)

///|
/// See `#bindService(Intent, int, Executor, ServiceConnection)` Call `BindServiceFlags#of(long)` to obtain a BindServiceFlags object.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/Context#bindService(android.content.Intent,%20android.content.Context.BindServiceFlags,%20java.util.concurrent.Executor,%20android.content.ServiceConnection)>
pub fn[
  T0 : IsIntent,
  T1 : IsContext_BindServiceFlags,
  T2 : @JavaUtilConcurrent.IsExecutor,
  T3 : IsServiceConnection,
] Context::bind_service_bind_service_flags_executor_service_connection(
  self : Context,
  service : T0,
  flags : T1,
  executor : T2,
  conn : T3,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_context__bind_service_bind_service_flags_executor_service_connection.borrow_args(
    4,
  )
  let held0 = service.as_intent().as_jobject()
  args.set_obj(0, held0)
  let held1 = flags.as_context_bind_service_flags().as_jobject()
  args.set_obj(1, held1)
  let held2 = executor.as_executor().as_jobject()
  args.set_obj(2, held2)
  let held3 = conn.as_service_connection().as_jobject()
  args.set_obj(3, held3)
  let value = m_context__bind_service_bind_service_flags_executor_service_connection.invoke_bool(
    self.0,
    args,
  )
  m_context__bind_service_bind_service_flags_executor_service_connection.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  value
}

///|
pub fn Context::bind_service_bind_service_flags_executor_service_connection_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_context__bind_service_int_executor_service_connection : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Context", b"bindService", b"(Landroid/content/Intent;ILjava/util/concurrent/Executor;Landroid/content/ServiceConnection;)Z",
  false,
)

///|
/// Same as `#bindService(Intent, ServiceConnection, int)` bindService(Intent, ServiceConnection, int)} with executor to control ServiceConnection callbacks.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/Context#bindService(android.content.Intent,%20int,%20java.util.concurrent.Executor,%20android.content.ServiceConnection)>
pub fn[
  T0 : IsIntent,
  T2 : @JavaUtilConcurrent.IsExecutor,
  T3 : IsServiceConnection,
] Context::bind_service_int_executor_service_connection(
  self : Context,
  service : T0,
  flags : Int32,
  executor : T2,
  conn : T3,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_context__bind_service_int_executor_service_connection.borrow_args(
    4,
  )
  let held0 = service.as_intent().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, flags)
  let held2 = executor.as_executor().as_jobject()
  args.set_obj(2, held2)
  let held3 = conn.as_service_connection().as_jobject()
  args.set_obj(3, held3)
  let value = m_context__bind_service_int_executor_service_connection.invoke_bool(
    self.0,
    args,
  )
  m_context__bind_service_int_executor_service_connection.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  value
}

///|
pub fn Context::bind_service_int_executor_service_connection_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_context__cache_dir : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Context", b"getCacheDir", b"()Ljava/io/File;", false,
)

///|
/// Returns the absolute path to the application specific cache directory on the filesystem.
/// Docs: <https://developer.android.com/reference/android/content/Context#getCacheDir()>
pub fn Context::cache_dir(self : Context) -> @JavaIo.File {
  let value = m_context__cache_dir.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaIo.File::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaIo.File::from_jobject(obj)
  }
}

///|
let m_context__check_calling_or_self_permission : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Context", b"checkCallingOrSelfPermission", b"(Ljava/lang/String;)I",
  false,
)

///|
/// Determine whether the calling process of an IPC or you have been granted a particular permission.
/// Docs: <https://developer.android.com/reference/android/content/Context#checkCallingOrSelfPermission(java.lang.String)>
pub fn Context::check_calling_or_self_permission(
  self : Context,
  permission : String,
) -> Int32 {
  let args = m_context__check_calling_or_self_permission.borrow_args(1)
  args.set_string(0, permission)
  let value = m_context__check_calling_or_self_permission.invoke_i32(
    self.0,
    args,
  )
  args.drop_locals()
  m_context__check_calling_or_self_permission.release_args()
  value
}

///|
let m_context__check_calling_or_self_uri_permission : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Context", b"checkCallingOrSelfUriPermission", b"(Landroid/net/Uri;I)I",
  false,
)

///|
/// Determine whether the calling process of an IPC or you has been granted permission to access a specific URI.
/// Docs: <https://developer.android.com/reference/android/content/Context#checkCallingOrSelfUriPermission(android.net.Uri,%20int)>
pub fn[T : @AndroidNet.IsUri] Context::check_calling_or_self_uri_permission(
  self : Context,
  uri : T,
  mode_flags : Int32,
) -> Int32 {
  let value = m_context__check_calling_or_self_uri_permission.invoke_i32_obj_i32(
    self.0,
    uri.as_uri().as_jobject(),
    mode_flags,
  )
  value
}

///|
let m_context__check_calling_or_self_uri_permissions : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Context", b"checkCallingOrSelfUriPermissions", b"(Ljava/util/List;I)[I",
  false,
)

///|
/// Determine whether the calling process of an IPC or you has been granted permission to access a list of URIs.
/// signature: (Ljava/util/List<Landroid/net/Uri;>;I)[I
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/Context#checkCallingOrSelfUriPermissions(java.util.List,%20int)>
pub fn[T : @JavaUtil.IsList] Context::check_calling_or_self_uri_permissions(
  self : Context,
  uris : T,
  mode_flags : Int32,
) -> @JniRuntime.JIntArray raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_context__check_calling_or_self_uri_permissions.borrow_args(2)
  let held0 = uris.as_list().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, mode_flags)
  let value = m_context__check_calling_or_self_uri_permissions.invoke_obj(
    self.0,
    args,
  )
  m_context__check_calling_or_self_uri_permissions.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JIntArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JIntArray::from_jobject(obj)
  }
}

///|
pub fn Context::check_calling_or_self_uri_permissions_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_context__check_calling_permission : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Context", b"checkCallingPermission", b"(Ljava/lang/String;)I",
  false,
)

///|
/// Determine whether the calling process of an IPC you are handling has been granted a particular permission.
/// Docs: <https://developer.android.com/reference/android/content/Context#checkCallingPermission(java.lang.String)>
pub fn Context::check_calling_permission(
  self : Context,
  permission : String,
) -> Int32 {
  let args = m_context__check_calling_permission.borrow_args(1)
  args.set_string(0, permission)
  let value = m_context__check_calling_permission.invoke_i32(self.0, args)
  args.drop_locals()
  m_context__check_calling_permission.release_args()
  value
}

///|
let m_context__check_calling_uri_permission : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Context", b"checkCallingUriPermission", b"(Landroid/net/Uri;I)I",
  false,
)

///|
/// Determine whether the calling process and uid has been granted permission to access a specific URI.
/// Docs: <https://developer.android.com/reference/android/content/Context#checkCallingUriPermission(android.net.Uri,%20int)>
pub fn[T : @AndroidNet.IsUri] Context::check_calling_uri_permission(
  self : Context,
  uri : T,
  mode_flags : Int32,
) -> Int32 {
  let value = m_context__check_calling_uri_permission.invoke_i32_obj_i32(
    self.0,
    uri.as_uri().as_jobject(),
    mode_flags,
  )
  value
}

///|
let m_context__check_calling_uri_permissions : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Context", b"checkCallingUriPermissions", b"(Ljava/util/List;I)[I",
  false,
)

///|
/// Determine whether the calling process and uid has been granted permission to access a list of URIs.
/// signature: (Ljava/util/List<Landroid/net/Uri;>;I)[I
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/Context#checkCallingUriPermissions(java.util.List,%20int)>
pub fn[T : @JavaUtil.IsList] Context::check_calling_uri_permissions(
  self : Context,
  uris : T,
  mode_flags : Int32,
) -> @JniRuntime.JIntArray raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_context__check_calling_uri_permissions.borrow_args(2)
  let held0 = uris.as_list().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, mode_flags)
  let value = m_context__check_calling_uri_permissions.invoke_obj(self.0, args)
  m_context__check_calling_uri_permissions.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JIntArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JIntArray::from_jobject(obj)
  }
}

///|
pub fn Context::check_calling_uri_permissions_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_context__check_content_uri_permission_full : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Context", b"checkContentUriPermissionFull", b"(Landroid/net/Uri;III)I",
  false,
)

///|
/// Determine whether a particular process and uid has been granted permission to access a specific content URI.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/Context#checkContentUriPermissionFull(android.net.Uri,%20int,%20int,%20int)>
pub fn[T : @AndroidNet.IsUri] Context::check_content_uri_permission_full(
  self : Context,
  uri : T,
  pid : Int32,
  uid : Int32,
  mode_flags : Int32,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_context__check_content_uri_permission_full.borrow_args(4)
  let held0 = uri.as_uri().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, pid)
  args.set_i32(2, uid)
  args.set_i32(3, mode_flags)
  let value = m_context__check_content_uri_permission_full.invoke_i32(
    self.0,
    args,
  )
  m_context__check_content_uri_permission_full.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
pub fn Context::check_content_uri_permission_full_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_context__check_permission : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Context", b"checkPermission", b"(Ljava/lang/String;II)I", false,
)

///|
/// Determine whether the given permission is allowed for a particular process and user ID running in the system.
/// Docs: <https://developer.android.com/reference/android/content/Context#checkPermission(java.lang.String,%20int,%20int)>
pub fn Context::check_permission(
  self : Context,
  permission : String,
  pid : Int32,
  uid : Int32,
) -> Int32 {
  let args = m_context__check_permission.borrow_args(3)
  args.set_string(0, permission)
  args.set_i32(1, pid)
  args.set_i32(2, uid)
  let value = m_context__check_permission.invoke_i32(self.0, args)
  args.drop_locals()
  m_context__check_permission.release_args()
  value
}

///|
let m_context__check_self_permission : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Context", b"checkSelfPermission", b"(Ljava/lang/String;)I", false,
)

///|
/// Determine whether you have been granted a particular permission.
/// Docs: <https://developer.android.com/reference/android/content/Context#checkSelfPermission(java.lang.String)>
pub fn Context::check_self_permission(
  self : Context,
  permission : String,
) -> Int32 {
  let args = m_context__check_self_permission.borrow_args(1)
  args.set_string(0, permission)
  let value = m_context__check_self_permission.invoke_i32(self.0, args)
  args.drop_locals()
  m_context__check_self_permission.release_args()
  value
}

///|
let m_context__check_uri_permission : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Context", b"checkUriPermission", b"(Landroid/net/Uri;III)I",
  false,
)

///|
/// Determine whether a particular process and uid has been granted permission to access a specific URI.
/// Docs: <https://developer.android.com/reference/android/content/Context#checkUriPermission(android.net.Uri,%20int,%20int,%20int)>
pub fn[T : @AndroidNet.IsUri] Context::check_uri_permission(
  self : Context,
  uri : T,
  pid : Int32,
  uid : Int32,
  mode_flags : Int32,
) -> Int32 {
  let args = m_context__check_uri_permission.borrow_args(4)
  let held0 = uri.as_uri().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, pid)
  args.set_i32(2, uid)
  args.set_i32(3, mode_flags)
  let value = m_context__check_uri_permission.invoke_i32(self.0, args)
  m_context__check_uri_permission.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_context__check_uri_permission_string_string_int_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Context", b"checkUriPermission", b"(Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;III)I",
  false,
)

///|
/// Check both a Uri and normal permission.
/// Docs: <https://developer.android.com/reference/android/content/Context#checkUriPermission(android.net.Uri,%20java.lang.String,%20java.lang.String,%20int,%20int,%20int)>
pub fn[T : @AndroidNet.IsUri] Context::check_uri_permission_string_string_int_int_int(
  self : Context,
  uri : T?,
  read_permission : String?,
  write_permission : String?,
  pid : Int32,
  uid : Int32,
  mode_flags : Int32,
) -> Int32 {
  let args = m_context__check_uri_permission_string_string_int_int_int.borrow_args(
    6,
  )
  let held0 = match uri {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_uri().as_jobject()
  }
  args.set_obj(0, held0)
  args.set_string_opt(1, read_permission)
  args.set_string_opt(2, write_permission)
  args.set_i32(3, pid)
  args.set_i32(4, uid)
  args.set_i32(5, mode_flags)
  let value = m_context__check_uri_permission_string_string_int_int_int.invoke_i32(
    self.0,
    args,
  )
  args.drop_locals()
  m_context__check_uri_permission_string_string_int_int_int.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_context__check_uri_permissions : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Context", b"checkUriPermissions", b"(Ljava/util/List;III)[I",
  false,
)

///|
/// Determine whether a particular process and uid has been granted permission to access a list of URIs.
/// signature: (Ljava/util/List<Landroid/net/Uri;>;III)[I
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/Context#checkUriPermissions(java.util.List,%20int,%20int,%20int)>
pub fn[T : @JavaUtil.IsList] Context::check_uri_permissions(
  self : Context,
  uris : T,
  pid : Int32,
  uid : Int32,
  mode_flags : Int32,
) -> @JniRuntime.JIntArray raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_context__check_uri_permissions.borrow_args(4)
  let held0 = uris.as_list().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, pid)
  args.set_i32(2, uid)
  args.set_i32(3, mode_flags)
  let value = m_context__check_uri_permissions.invoke_obj(self.0, args)
  m_context__check_uri_permissions.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JIntArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JIntArray::from_jobject(obj)
  }
}

///|
pub fn Context::check_uri_permissions_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_context__class_loader : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Context", b"getClassLoader", b"()Ljava/lang/ClassLoader;", false,
)

///|
/// Return a class loader you can use to retrieve classes in this package.
/// Docs: <https://developer.android.com/reference/android/content/Context#getClassLoader()>
pub fn Context::class_loader(self : Context) -> @JavaLang.ClassLoader {
  let value = m_context__class_loader.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaLang.ClassLoader::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaLang.ClassLoader::from_jobject(obj)
  }
}

///|
let m_context__clear_wallpaper : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Context", b"clearWallpaper", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/Context#clearWallpaper()>
pub fn Context::clear_wallpaper(
  self : Context,
) -> Unit raise @JniRuntime.JniError {
  m_context__clear_wallpaper.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_context__code_cache_dir : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Context", b"getCodeCacheDir", b"()Ljava/io/File;", false,
)

///|
/// Returns the absolute path to the application specific cache directory on the filesystem designed for storing cached code.
/// Docs: <https://developer.android.com/reference/android/content/Context#getCodeCacheDir()>
pub fn Context::code_cache_dir(self : Context) -> @JavaIo.File? {
  let value = m_context__code_cache_dir.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaIo.File::from_jobject(obj))
  }
}

///|
let m_context__content_resolver : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Context", b"getContentResolver", b"()Landroid/content/ContentResolver;",
  false,
)

///|
/// Return a ContentResolver instance for your application's package.
/// Docs: <https://developer.android.com/reference/android/content/Context#getContentResolver()>
pub fn Context::content_resolver(self : Context) -> ContentResolver {
  let value = m_context__content_resolver.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ContentResolver::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ContentResolver::from_jobject(obj)
  }
}

///|
let m_context__create_attribution_context : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Context", b"createAttributionContext", b"(Ljava/lang/String;)Landroid/content/Context;",
  false,
)

///|
/// Return a new Context object for the current Context but attribute to a different tag.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/Context#createAttributionContext(java.lang.String)>
pub fn Context::create_attribution_context(
  self : Context,
  attribution_tag : String?,
) -> Context raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_context__create_attribution_context.borrow_args(1)
  args.set_string_opt(0, attribution_tag)
  let value = m_context__create_attribution_context.invoke_obj(self.0, args)
  args.drop_locals()
  m_context__create_attribution_context.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      Context::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Context::from_jobject(obj)
  }
}

///|
pub fn Context::create_attribution_context_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_context__create_configuration_context : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Context", b"createConfigurationContext", b"(Landroid/content/res/Configuration;)Landroid/content/Context;",
  false,
)

///|
/// Return a new Context object for the current Context but whose resources are adjusted to match the given Configuration.
/// Docs: <https://developer.android.com/reference/android/content/Context#createConfigurationContext(android.content.res.Configuration)>
pub fn[T : @AndroidContentRes.IsConfiguration] Context::create_configuration_context(
  self : Context,
  override_configuration : T,
) -> Context? {
  let value = m_context__create_configuration_context.invoke_obj_obj(
    self.0,
    override_configuration.as_configuration().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(Context::from_jobject(obj))
  }
}

///|
let m_context__create_context : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Context", b"createContext", b"(Landroid/content/ContextParams;)Landroid/content/Context;",
  false,
)

///|
/// Creates a context with specific properties and behaviors.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/Context#createContext(android.content.ContextParams)>
pub fn[T : IsContextParams] Context::create_context(
  self : Context,
  context_params : T,
) -> Context raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_context__create_context.invoke_obj_obj(
    self.0,
    context_params.as_context_params().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Context::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Context::from_jobject(obj)
  }
}

///|
pub fn Context::create_context_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_context__create_context_for_split : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Context", b"createContextForSplit", b"(Ljava/lang/String;)Landroid/content/Context;",
  false,
)

///|
/// Return a new Context object for the given split name.
/// Docs: <https://developer.android.com/reference/android/content/Context#createContextForSplit(java.lang.String)>
pub fn Context::create_context_for_split(
  self : Context,
  split_name : String,
) -> Context? raise @JniRuntime.JniError {
  let args = m_context__create_context_for_split.borrow_args(1)
  args.set_string(0, split_name)
  let value = m_context__create_context_for_split.invoke_obj(self.0, args)
  args.drop_locals()
  m_context__create_context_for_split.release_args()
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(Context::from_jobject(obj))
  }
}

///|
let m_context__create_device_context : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Context", b"createDeviceContext", b"(I)Landroid/content/Context;",
  false,
)

///|
/// Returns a new `Context` object from the current context but with device association given by the `deviceId`.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/Context#createDeviceContext(int)>
pub fn Context::create_device_context(
  self : Context,
  device_id : Int32,
) -> Context raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_context__create_device_context.invoke_obj_i32(self.0, device_id)
  match value {
    None => {
      @JniRuntime.abort_null()
      Context::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Context::from_jobject(obj)
  }
}

///|
pub fn Context::create_device_context_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_context__create_device_protected_storage_context : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Context", b"createDeviceProtectedStorageContext", b"()Landroid/content/Context;",
  false,
)

///|
/// Return a new Context object for the current Context but whose storage APIs are backed by device-protected storage.
/// Docs: <https://developer.android.com/reference/android/content/Context#createDeviceProtectedStorageContext()>
pub fn Context::create_device_protected_storage_context(
  self : Context,
) -> Context? {
  let value = m_context__create_device_protected_storage_context.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(Context::from_jobject(obj))
  }
}

///|
let m_context__create_display_context : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Context", b"createDisplayContext", b"(Landroid/view/Display;)Landroid/content/Context;",
  false,
)

///|
/// Returns a new `Context` object from the current context but with resources adjusted to match the metrics of `display`.
/// Docs: <https://developer.android.com/reference/android/content/Context#createDisplayContext(android.view.Display)>
pub fn Context::create_display_context(
  self : Context,
  display : @JniRuntime.JObject,
) -> Context? {
  let value = m_context__create_display_context.invoke_obj_obj(
    self.0,
    display.as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(Context::from_jobject(obj))
  }
}

///|
let m_context__create_package_context : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Context", b"createPackageContext", b"(Ljava/lang/String;I)Landroid/content/Context;",
  false,
)

///|
/// Return a new Context object for the given application name.
/// Docs: <https://developer.android.com/reference/android/content/Context#createPackageContext(java.lang.String,%20int)>
pub fn Context::create_package_context(
  self : Context,
  package_name : String,
  flags : Int32,
) -> Context? raise @JniRuntime.JniError {
  let args = m_context__create_package_context.borrow_args(2)
  args.set_string(0, package_name)
  args.set_i32(1, flags)
  let value = m_context__create_package_context.invoke_obj(self.0, args)
  args.drop_locals()
  m_context__create_package_context.release_args()
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(Context::from_jobject(obj))
  }
}

///|
let m_context__create_window_context : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Context", b"createWindowContext", b"(ILandroid/os/Bundle;)Landroid/content/Context;",
  false,
)

///|
/// Creates a Context for a non-activity window.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/Context#createWindowContext(int,%20android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] Context::create_window_context(
  self : Context,
  type_ : Int32,
  options : T?,
) -> Context raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let held1 = match options {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  let value = m_context__create_window_context.invoke_obj_i32_obj(
    self.0,
    type_,
    held1,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Context::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Context::from_jobject(obj)
  }
}

///|
pub fn Context::create_window_context_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_context__create_window_context_display_int_bundle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Context", b"createWindowContext", b"(Landroid/view/Display;ILandroid/os/Bundle;)Landroid/content/Context;",
  false,
)

///|
/// Creates a `Context` for a non-`android.app.Activity activity` window on the given `Display`.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/Context#createWindowContext(android.view.Display,%20int,%20android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] Context::create_window_context_display_int_bundle(
  self : Context,
  display : @JniRuntime.JObject,
  type_ : Int32,
  options : T?,
) -> Context raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_context__create_window_context_display_int_bundle.borrow_args(3)
  let held0 = display.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, type_)
  let held2 = match options {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  args.set_obj(2, held2)
  let value = m_context__create_window_context_display_int_bundle.invoke_obj(
    self.0,
    args,
  )
  m_context__create_window_context_display_int_bundle.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  match value {
    None => {
      @JniRuntime.abort_null()
      Context::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Context::from_jobject(obj)
  }
}

///|
pub fn Context::create_window_context_display_int_bundle_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_context__data_dir : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Context", b"getDataDir", b"()Ljava/io/File;", false,
)

///|
/// Returns the absolute path to the directory on the filesystem where all private files belonging to this app are stored.
/// Docs: <https://developer.android.com/reference/android/content/Context#getDataDir()>
pub fn Context::data_dir(self : Context) -> @JavaIo.File? {
  let value = m_context__data_dir.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaIo.File::from_jobject(obj))
  }
}

///|
let m_context__database_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Context", b"databaseList", b"()[Ljava/lang/String;", false,
)

///|
/// Returns an array of strings naming the private databases associated with this Context's application package.
/// Docs: <https://developer.android.com/reference/android/content/Context#databaseList()>
pub fn Context::database_list(
  self : Context,
) -> @JniRuntime.JObjectArray[@JavaLang.JString]? {
  let value = m_context__database_list.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_context__delete_database : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Context", b"deleteDatabase", b"(Ljava/lang/String;)Z", false,
)

///|
/// Delete an existing private SQLiteDatabase associated with this Context's application package.
/// Docs: <https://developer.android.com/reference/android/content/Context#deleteDatabase(java.lang.String)>
pub fn Context::delete_database(self : Context, name : String) -> Bool {
  let args = m_context__delete_database.borrow_args(1)
  args.set_string(0, name)
  let value = m_context__delete_database.invoke_bool(self.0, args)
  args.drop_locals()
  m_context__delete_database.release_args()
  value
}

///|
let m_context__delete_file : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Context", b"deleteFile", b"(Ljava/lang/String;)Z", false,
)

///|
/// Delete the given private file associated with this Context's application package.
/// Docs: <https://developer.android.com/reference/android/content/Context#deleteFile(java.lang.String)>
pub fn Context::delete_file(self : Context, name : String) -> Bool {
  let args = m_context__delete_file.borrow_args(1)
  args.set_string(0, name)
  let value = m_context__delete_file.invoke_bool(self.0, args)
  args.drop_locals()
  m_context__delete_file.release_args()
  value
}

///|
let m_context__delete_shared_preferences : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Context", b"deleteSharedPreferences", b"(Ljava/lang/String;)Z",
  false,
)

///|
/// Delete an existing shared preferences file.
/// Docs: <https://developer.android.com/reference/android/content/Context#deleteSharedPreferences(java.lang.String)>
pub fn Context::delete_shared_preferences(
  self : Context,
  name : String,
) -> Bool {
  let args = m_context__delete_shared_preferences.borrow_args(1)
  args.set_string(0, name)
  let value = m_context__delete_shared_preferences.invoke_bool(self.0, args)
  args.drop_locals()
  m_context__delete_shared_preferences.release_args()
  value
}

///|
let m_context__device_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Context", b"getDeviceId", b"()I", false,
)

///|
/// Gets the device ID this context is associated with.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/Context#getDeviceId()>
pub fn Context::device_id(self : Context) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_context__device_id.invoke_i32_0(self.0)
  value
}

///|
pub fn Context::device_id_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_context__display : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Context", b"getDisplay", b"()Landroid/view/Display;", false,
)

///|
/// Get the display this context is associated with.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/Context#getDisplay()>
pub fn Context::display(
  self : Context,
) -> @JniRuntime.JObject raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_context__display.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JObject::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JObject::from_jobject(obj)
  }
}

///|
pub fn Context::display_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_context__enforce_calling_or_self_permission : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Context", b"enforceCallingOrSelfPermission", b"(Ljava/lang/String;Ljava/lang/String;)V",
  false,
)

///|
/// If neither you nor the calling process of an IPC you are handling has been granted a particular permission, throw a `SecurityException`.
/// Docs: <https://developer.android.com/reference/android/content/Context#enforceCallingOrSelfPermission(java.lang.String,%20java.lang.String)>
pub fn Context::enforce_calling_or_self_permission(
  self : Context,
  permission : String,
  message : String?,
) -> Unit {
  let args = m_context__enforce_calling_or_self_permission.borrow_args(2)
  args.set_string(0, permission)
  args.set_string_opt(1, message)
  m_context__enforce_calling_or_self_permission.invoke_void(self.0, args)
  args.drop_locals()
  m_context__enforce_calling_or_self_permission.release_args()
}

///|
let m_context__enforce_calling_or_self_uri_permission : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Context", b"enforceCallingOrSelfUriPermission", b"(Landroid/net/Uri;ILjava/lang/String;)V",
  false,
)

///|
/// If the calling process of an IPC or you has not been granted permission to access a specific URI, throw SecurityException}.
/// Docs: <https://developer.android.com/reference/android/content/Context#enforceCallingOrSelfUriPermission(android.net.Uri,%20int,%20java.lang.String)>
pub fn[T : @AndroidNet.IsUri] Context::enforce_calling_or_self_uri_permission(
  self : Context,
  uri : T,
  mode_flags : Int32,
  message : String,
) -> Unit {
  let args = m_context__enforce_calling_or_self_uri_permission.borrow_args(3)
  let held0 = uri.as_uri().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, mode_flags)
  args.set_string(2, message)
  m_context__enforce_calling_or_self_uri_permission.invoke_void(self.0, args)
  args.drop_locals()
  m_context__enforce_calling_or_self_uri_permission.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_context__enforce_calling_permission : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Context", b"enforceCallingPermission", b"(Ljava/lang/String;Ljava/lang/String;)V",
  false,
)

///|
/// If the calling process of an IPC you are handling has not been granted a particular permission, throw a SecurityException}.
/// Docs: <https://developer.android.com/reference/android/content/Context#enforceCallingPermission(java.lang.String,%20java.lang.String)>
pub fn Context::enforce_calling_permission(
  self : Context,
  permission : String,
  message : String?,
) -> Unit {
  let args = m_context__enforce_calling_permission.borrow_args(2)
  args.set_string(0, permission)
  args.set_string_opt(1, message)
  m_context__enforce_calling_permission.invoke_void(self.0, args)
  args.drop_locals()
  m_context__enforce_calling_permission.release_args()
}

///|
let m_context__enforce_calling_uri_permission : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Context", b"enforceCallingUriPermission", b"(Landroid/net/Uri;ILjava/lang/String;)V",
  false,
)

///|
/// If the calling process and uid has not been granted permission to access a specific URI, throw SecurityException}.
/// Docs: <https://developer.android.com/reference/android/content/Context#enforceCallingUriPermission(android.net.Uri,%20int,%20java.lang.String)>
pub fn[T : @AndroidNet.IsUri] Context::enforce_calling_uri_permission(
  self : Context,
  uri : T,
  mode_flags : Int32,
  message : String,
) -> Unit {
  let args = m_context__enforce_calling_uri_permission.borrow_args(3)
  let held0 = uri.as_uri().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, mode_flags)
  args.set_string(2, message)
  m_context__enforce_calling_uri_permission.invoke_void(self.0, args)
  args.drop_locals()
  m_context__enforce_calling_uri_permission.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_context__enforce_permission : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Context", b"enforcePermission", b"(Ljava/lang/String;IILjava/lang/String;)V",
  false,
)

///|
/// If the given permission is not allowed for a particular process and user ID running in the system, throw a `SecurityException`.
/// Docs: <https://developer.android.com/reference/android/content/Context#enforcePermission(java.lang.String,%20int,%20int,%20java.lang.String)>
pub fn Context::enforce_permission(
  self : Context,
  permission : String,
  pid : Int32,
  uid : Int32,
  message : String?,
) -> Unit {
  let args = m_context__enforce_permission.borrow_args(4)
  args.set_string(0, permission)
  args.set_i32(1, pid)
  args.set_i32(2, uid)
  args.set_string_opt(3, message)
  m_context__enforce_permission.invoke_void(self.0, args)
  args.drop_locals()
  m_context__enforce_permission.release_args()
}

///|
let m_context__enforce_uri_permission : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Context", b"enforceUriPermission", b"(Landroid/net/Uri;IIILjava/lang/String;)V",
  false,
)

///|
/// If a particular process and uid has not been granted permission to access a specific URI, throw SecurityException}.
/// Docs: <https://developer.android.com/reference/android/content/Context#enforceUriPermission(android.net.Uri,%20int,%20int,%20int,%20java.lang.String)>
pub fn[T : @AndroidNet.IsUri] Context::enforce_uri_permission(
  self : Context,
  uri : T,
  pid : Int32,
  uid : Int32,
  mode_flags : Int32,
  message : String,
) -> Unit {
  let args = m_context__enforce_uri_permission.borrow_args(5)
  let held0 = uri.as_uri().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, pid)
  args.set_i32(2, uid)
  args.set_i32(3, mode_flags)
  args.set_string(4, message)
  m_context__enforce_uri_permission.invoke_void(self.0, args)
  args.drop_locals()
  m_context__enforce_uri_permission.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_context__enforce_uri_permission_string_string_int_int_int_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Context", b"enforceUriPermission", b"(Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;IIILjava/lang/String;)V",
  false,
)

///|
/// Enforce both a Uri and normal permission.
/// Docs: <https://developer.android.com/reference/android/content/Context#enforceUriPermission(android.net.Uri,%20java.lang.String,%20java.lang.String,%20int,%20int,%20int,%20java.lang.String)>
pub fn[T : @AndroidNet.IsUri] Context::enforce_uri_permission_string_string_int_int_int_string(
  self : Context,
  uri : T?,
  read_permission : String?,
  write_permission : String?,
  pid : Int32,
  uid : Int32,
  mode_flags : Int32,
  message : String?,
) -> Unit {
  let args = m_context__enforce_uri_permission_string_string_int_int_int_string.borrow_args(
    7,
  )
  let held0 = match uri {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_uri().as_jobject()
  }
  args.set_obj(0, held0)
  args.set_string_opt(1, read_permission)
  args.set_string_opt(2, write_permission)
  args.set_i32(3, pid)
  args.set_i32(4, uid)
  args.set_i32(5, mode_flags)
  args.set_string_opt(6, message)
  m_context__enforce_uri_permission_string_string_int_int_int_string.invoke_void(
    self.0,
    args,
  )
  args.drop_locals()
  m_context__enforce_uri_permission_string_string_int_int_int_string.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_context__external_cache_dir : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Context", b"getExternalCacheDir", b"()Ljava/io/File;", false,
)

///|
/// Returns absolute path to application-specific directory on the primary shared/external storage device where the application can place cache files it owns.
/// Docs: <https://developer.android.com/reference/android/content/Context#getExternalCacheDir()>
pub fn Context::external_cache_dir(self : Context) -> @JavaIo.File? {
  let value = m_context__external_cache_dir.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaIo.File::from_jobject(obj))
  }
}

///|
let m_context__external_cache_dirs : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Context", b"getExternalCacheDirs", b"()[Ljava/io/File;", false,
)

///|
/// Returns absolute paths to application-specific directories on all shared/external storage devices where the application can place cache files it owns.
/// Docs: <https://developer.android.com/reference/android/content/Context#getExternalCacheDirs()>
pub fn Context::external_cache_dirs(
  self : Context,
) -> @JniRuntime.JObjectArray[@JavaIo.File]? {
  let value = m_context__external_cache_dirs.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_context__external_media_dirs : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Context", b"getExternalMediaDirs", b"()[Ljava/io/File;", false,
)

///|
/// Returns absolute paths to application-specific directories on all shared/external storage devices where the application can place media files.
/// Docs: <https://developer.android.com/reference/android/content/Context#getExternalMediaDirs()>
pub fn Context::external_media_dirs(
  self : Context,
) -> @JniRuntime.JObjectArray[@JavaIo.File]? {
  let value = m_context__external_media_dirs.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_context__file_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Context", b"fileList", b"()[Ljava/lang/String;", false,
)

///|
/// Returns an array of strings naming the private files associated with this Context's application package.
/// Docs: <https://developer.android.com/reference/android/content/Context#fileList()>
pub fn Context::file_list(
  self : Context,
) -> @JniRuntime.JObjectArray[@JavaLang.JString]? {
  let value = m_context__file_list.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_context__files_dir : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Context", b"getFilesDir", b"()Ljava/io/File;", false,
)

///|
/// Returns the absolute path to the directory on the filesystem where files created with `#openFileOutput` are stored.
/// Docs: <https://developer.android.com/reference/android/content/Context#getFilesDir()>
pub fn Context::files_dir(self : Context) -> @JavaIo.File {
  let value = m_context__files_dir.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaIo.File::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaIo.File::from_jobject(obj)
  }
}

///|
let m_context__get_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Context", b"getColor", b"(I)I", false,
)

///|
/// Returns a color associated with a particular resource ID and styled for the current theme.
/// Docs: <https://developer.android.com/reference/android/content/Context#getColor(int)>
pub fn Context::get_color(self : Context, id : Int32) -> Int32 {
  let value = m_context__get_color.invoke_i32_i32(self.0, id)
  value
}

///|
let m_context__get_color_state_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Context", b"getColorStateList", b"(I)Landroid/content/res/ColorStateList;",
  false,
)

///|
/// Returns a color state list associated with a particular resource ID and styled for the current theme.
/// Docs: <https://developer.android.com/reference/android/content/Context#getColorStateList(int)>
pub fn Context::get_color_state_list(
  self : Context,
  id : Int32,
) -> @AndroidContentRes.ColorStateList {
  let value = m_context__get_color_state_list.invoke_obj_i32(self.0, id)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidContentRes.ColorStateList::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidContentRes.ColorStateList::from_jobject(obj)
  }
}

///|
let m_context__get_database_path : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Context", b"getDatabasePath", b"(Ljava/lang/String;)Ljava/io/File;",
  false,
)

///|
/// Returns the absolute path on the filesystem where a database created with `#openOrCreateDatabase` is stored.
/// Docs: <https://developer.android.com/reference/android/content/Context#getDatabasePath(java.lang.String)>
pub fn Context::get_database_path(
  self : Context,
  name : String,
) -> @JavaIo.File? {
  let args = m_context__get_database_path.borrow_args(1)
  args.set_string(0, name)
  let value = m_context__get_database_path.invoke_obj(self.0, args)
  args.drop_locals()
  m_context__get_database_path.release_args()
  match value {
    None => None
    Some(obj) => Some(@JavaIo.File::from_jobject(obj))
  }
}

///|
let m_context__get_dir : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Context", b"getDir", b"(Ljava/lang/String;I)Ljava/io/File;",
  false,
)

///|
/// Retrieve, creating if needed, a new directory in which the application can place its own custom data files.
/// Docs: <https://developer.android.com/reference/android/content/Context#getDir(java.lang.String,%20int)>
pub fn Context::get_dir(
  self : Context,
  name : String,
  mode : Int32,
) -> @JavaIo.File? {
  let args = m_context__get_dir.borrow_args(2)
  args.set_string(0, name)
  args.set_i32(1, mode)
  let value = m_context__get_dir.invoke_obj(self.0, args)
  args.drop_locals()
  m_context__get_dir.release_args()
  match value {
    None => None
    Some(obj) => Some(@JavaIo.File::from_jobject(obj))
  }
}

///|
let m_context__get_drawable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Context", b"getDrawable", b"(I)Landroid/graphics/drawable/Drawable;",
  false,
)

///|
/// Returns a drawable object associated with a particular resource ID and styled for the current theme.
/// Docs: <https://developer.android.com/reference/android/content/Context#getDrawable(int)>
pub fn Context::get_drawable(
  self : Context,
  id : Int32,
) -> @AndroidGraphicsDrawable.Drawable? {
  let value = m_context__get_drawable.invoke_obj_i32(self.0, id)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphicsDrawable.Drawable::from_jobject(obj))
  }
}

///|
let m_context__get_external_files_dir : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Context", b"getExternalFilesDir", b"(Ljava/lang/String;)Ljava/io/File;",
  false,
)

///|
/// Returns the absolute path to the directory on the primary shared/external storage device where the application can place persistent files it owns.
/// Docs: <https://developer.android.com/reference/android/content/Context#getExternalFilesDir(java.lang.String)>
pub fn Context::get_external_files_dir(
  self : Context,
  type_ : String?,
) -> @JavaIo.File? {
  let args = m_context__get_external_files_dir.borrow_args(1)
  args.set_string_opt(0, type_)
  let value = m_context__get_external_files_dir.invoke_obj(self.0, args)
  args.drop_locals()
  m_context__get_external_files_dir.release_args()
  match value {
    None => None
    Some(obj) => Some(@JavaIo.File::from_jobject(obj))
  }
}

///|
let m_context__get_external_files_dirs : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Context", b"getExternalFilesDirs", b"(Ljava/lang/String;)[Ljava/io/File;",
  false,
)

///|
/// Returns absolute paths to application-specific directories on all shared/external storage devices where the application can place persistent files it owns.
/// Docs: <https://developer.android.com/reference/android/content/Context#getExternalFilesDirs(java.lang.String)>
pub fn Context::get_external_files_dirs(
  self : Context,
  type_ : String,
) -> @JniRuntime.JObjectArray[@JavaIo.File]? {
  let args = m_context__get_external_files_dirs.borrow_args(1)
  args.set_string(0, type_)
  let value = m_context__get_external_files_dirs.invoke_obj(self.0, args)
  args.drop_locals()
  m_context__get_external_files_dirs.release_args()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_context__get_file_stream_path : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Context", b"getFileStreamPath", b"(Ljava/lang/String;)Ljava/io/File;",
  false,
)

///|
/// Returns the absolute path on the filesystem where a file created with `#openFileOutput` is stored.
/// Docs: <https://developer.android.com/reference/android/content/Context#getFileStreamPath(java.lang.String)>
pub fn Context::get_file_stream_path(
  self : Context,
  name : String,
) -> @JavaIo.File? {
  let args = m_context__get_file_stream_path.borrow_args(1)
  args.set_string(0, name)
  let value = m_context__get_file_stream_path.invoke_obj(self.0, args)
  args.drop_locals()
  m_context__get_file_stream_path.release_args()
  match value {
    None => None
    Some(obj) => Some(@JavaIo.File::from_jobject(obj))
  }
}

///|
let m_context__get_shared_preferences : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Context", b"getSharedPreferences", b"(Ljava/lang/String;I)Landroid/content/SharedPreferences;",
  false,
)

///|
/// Retrieve and hold the contents of the preferences file 'name', returning a SharedPreferences through which you can retrieve and modify its values.
/// Docs: <https://developer.android.com/reference/android/content/Context#getSharedPreferences(java.lang.String,%20int)>
pub fn Context::get_shared_preferences(
  self : Context,
  name : String,
  mode : Int32,
) -> SharedPreferences {
  let args = m_context__get_shared_preferences.borrow_args(2)
  args.set_string(0, name)
  args.set_i32(1, mode)
  let value = m_context__get_shared_preferences.invoke_obj(self.0, args)
  args.drop_locals()
  m_context__get_shared_preferences.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      SharedPreferences::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => SharedPreferences::from_jobject(obj)
  }
}

///|
let m_context__get_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Context", b"getString", b"(I)Ljava/lang/String;", false,
)

///|
/// Returns a localized string from the application's package's default string table.
/// Docs: <https://developer.android.com/reference/android/content/Context#getString(int)>
pub fn Context::get_string(self : Context, res_id : Int32) -> String {
  let value = m_context__get_string.invoke_string_i32(self.0, res_id)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_context__get_string_array_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Context", b"getString", b"(I[Ljava/lang/Object;)Ljava/lang/String;",
  false,
)

///|
/// Returns a localized formatted string from the application's package's default string table, substituting the format arguments as defined in `java.util.Formatter` and `java.lang.String#format`.
/// Docs: <https://developer.android.com/reference/android/content/Context#getString(int,%20java.lang.Object[])>
pub fn Context::get_string_array_object(
  self : Context,
  res_id : Int32,
  format_args : @JniRuntime.JObjectArray[@JavaLang.Object],
) -> String {
  let args = m_context__get_string_array_object.borrow_args(2)
  args.set_i32(0, res_id)
  let held1 = format_args.as_jobject()
  args.set_obj(1, held1)
  let value = m_context__get_string_array_object.invoke_string(self.0, args)
  m_context__get_string_array_object.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_context__get_system_service : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Context", b"getSystemService", b"(Ljava/lang/String;)Ljava/lang/Object;",
  false,
)

///|
/// Return the handle to a system-level service by name.
/// Docs: <https://developer.android.com/reference/android/content/Context#getSystemService(java.lang.String)>
pub fn Context::get_system_service(
  self : Context,
  name : String,
) -> @JavaLang.Object? {
  let args = m_context__get_system_service.borrow_args(1)
  args.set_string(0, name)
  let value = m_context__get_system_service.invoke_obj(self.0, args)
  args.drop_locals()
  m_context__get_system_service.release_args()
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
let m_context__get_system_service_class : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Context", b"getSystemService", b"(Ljava/lang/Class;)Ljava/lang/Object;",
  false,
)

///|
/// Return the handle to a system-level service by class.
/// signature: <T:Ljava/lang/Object;>(Ljava/lang/Class<TT;>;)TT;
/// Docs: <https://developer.android.com/reference/android/content/Context#getSystemService(java.lang.Class)>
pub fn[T : @JniRuntime.JavaObject] Context::get_system_service_class(
  self : Context,
  service_class : @JavaLang.Class[T],
) -> T? {
  let value = m_context__get_system_service_class.invoke_obj_obj(
    self.0,
    service_class.as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(T::from_jobject(obj))
  }
}

///|
let m_context__get_system_service_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Context", b"getSystemServiceName", b"(Ljava/lang/Class;)Ljava/lang/String;",
  false,
)

///|
/// Gets the name of the system-level service that is represented by the specified class.
/// signature: (Ljava/lang/Class<*>;)Ljava/lang/String;
/// Docs: <https://developer.android.com/reference/android/content/Context#getSystemServiceName(java.lang.Class)>
pub fn[T : @JavaLang.IsClass] Context::get_system_service_name(
  self : Context,
  service_class : T,
) -> String? {
  let value = m_context__get_system_service_name.invoke_string_obj(
    self.0,
    service_class.as_class().as_jobject(),
  )
  value
}

///|
let m_context__get_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Context", b"getText", b"(I)Ljava/lang/CharSequence;", false,
)

///|
/// Return a localized, styled CharSequence from the application's package's default string table.
/// Docs: <https://developer.android.com/reference/android/content/Context#getText(int)>
pub fn Context::get_text(
  self : Context,
  res_id : Int32,
) -> @JavaLang.CharSequence {
  let value = m_context__get_text.invoke_obj_i32(self.0, res_id)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaLang.CharSequence::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaLang.CharSequence::from_jobject(obj)
  }
}

///|
let m_context__grant_uri_permission : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Context", b"grantUriPermission", b"(Ljava/lang/String;Landroid/net/Uri;I)V",
  false,
)

///|
/// Grant permission to access a specific Uri to another package, regardless of whether that package has general permission to access the Uri's content provider.
/// Docs: <https://developer.android.com/reference/android/content/Context#grantUriPermission(java.lang.String,%20android.net.Uri,%20int)>
pub fn[T : @AndroidNet.IsUri] Context::grant_uri_permission(
  self : Context,
  to_package : String,
  uri : T,
  mode_flags : Int32,
) -> Unit {
  let args = m_context__grant_uri_permission.borrow_args(3)
  args.set_string(0, to_package)
  let held1 = uri.as_uri().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, mode_flags)
  m_context__grant_uri_permission.invoke_void(self.0, args)
  args.drop_locals()
  m_context__grant_uri_permission.release_args()
  @JniRuntime.keepalive(held1)
}

///|
let m_context__is_device_protected_storage : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Context", b"isDeviceProtectedStorage", b"()Z", false,
)

///|
/// Indicates if the storage APIs of this Context are backed by device-protected storage.
/// Docs: <https://developer.android.com/reference/android/content/Context#isDeviceProtectedStorage()>
pub fn Context::is_device_protected_storage(self : Context) -> Bool {
  let value = m_context__is_device_protected_storage.invoke_bool_0(self.0)
  value
}

///|
let m_context__is_restricted : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Context", b"isRestricted", b"()Z", false,
)

///|
/// Indicates whether this Context is restricted.
/// Docs: <https://developer.android.com/reference/android/content/Context#isRestricted()>
pub fn Context::is_restricted(self : Context) -> Bool {
  let value = m_context__is_restricted.invoke_bool_0(self.0)
  value
}

///|
let m_context__is_ui_context : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Context", b"isUiContext", b"()Z", false,
)

///|
/// Returns `true` if the context is a UI context which can access UI components such as `WindowManager`, `android.view.LayoutInflater LayoutInflater` or `android.app.WallpaperManager WallpaperManager`.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/Context#isUiContext()>
pub fn Context::is_ui_context(
  self : Context,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_context__is_ui_context.invoke_bool_0(self.0)
  value
}

///|
pub fn Context::is_ui_context_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_context__main_executor : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Context", b"getMainExecutor", b"()Ljava/util/concurrent/Executor;",
  false,
)

///|
/// Return an `Executor` that will run enqueued tasks on the main thread associated with this context.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/Context#getMainExecutor()>
pub fn Context::main_executor(
  self : Context,
) -> @JavaUtilConcurrent.Executor? raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_context__main_executor.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtilConcurrent.Executor::from_jobject(obj))
  }
}

///|
pub fn Context::main_executor_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_context__main_looper : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Context", b"getMainLooper", b"()Landroid/os/Looper;", false,
)

///|
/// Return the Looper for the main thread of the current process.
/// Docs: <https://developer.android.com/reference/android/content/Context#getMainLooper()>
pub fn Context::main_looper(self : Context) -> @AndroidOs.Looper {
  let value = m_context__main_looper.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Looper::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Looper::from_jobject(obj)
  }
}

///|
let m_context__move_database_from : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Context", b"moveDatabaseFrom", b"(Landroid/content/Context;Ljava/lang/String;)Z",
  false,
)

///|
/// Move an existing database file from the given source storage context to this context.
/// Docs: <https://developer.android.com/reference/android/content/Context#moveDatabaseFrom(android.content.Context,%20java.lang.String)>
pub fn[T : IsContext] Context::move_database_from(
  self : Context,
  source_context : T,
  name : String,
) -> Bool {
  let args = m_context__move_database_from.borrow_args(2)
  let held0 = source_context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, name)
  let value = m_context__move_database_from.invoke_bool(self.0, args)
  args.drop_locals()
  m_context__move_database_from.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_context__move_shared_preferences_from : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Context", b"moveSharedPreferencesFrom", b"(Landroid/content/Context;Ljava/lang/String;)Z",
  false,
)

///|
/// Move an existing shared preferences file from the given source storage context to this context.
/// Docs: <https://developer.android.com/reference/android/content/Context#moveSharedPreferencesFrom(android.content.Context,%20java.lang.String)>
pub fn[T : IsContext] Context::move_shared_preferences_from(
  self : Context,
  source_context : T,
  name : String,
) -> Bool {
  let args = m_context__move_shared_preferences_from.borrow_args(2)
  let held0 = source_context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, name)
  let value = m_context__move_shared_preferences_from.invoke_bool(self.0, args)
  args.drop_locals()
  m_context__move_shared_preferences_from.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_context__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Context", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/Context#Context()>
pub fn Context::new() -> Context {
  let made = m_context__new.invoke_new_0()
  match made {
    Some(obj) => Context::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Context::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_context__no_backup_files_dir : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Context", b"getNoBackupFilesDir", b"()Ljava/io/File;", false,
)

///|
/// Returns the absolute path to the directory on the filesystem similar to `#getFilesDir()`.
/// Docs: <https://developer.android.com/reference/android/content/Context#getNoBackupFilesDir()>
pub fn Context::no_backup_files_dir(self : Context) -> @JavaIo.File? {
  let value = m_context__no_backup_files_dir.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaIo.File::from_jobject(obj))
  }
}

///|
let m_context__obb_dir : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Context", b"getObbDir", b"()Ljava/io/File;", false,
)

///|
/// Return the primary shared/external storage directory where this application's OBB files (if there are any) can be found.
/// Docs: <https://developer.android.com/reference/android/content/Context#getObbDir()>
pub fn Context::obb_dir(self : Context) -> @JavaIo.File? {
  let value = m_context__obb_dir.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaIo.File::from_jobject(obj))
  }
}

///|
let m_context__obb_dirs : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Context", b"getObbDirs", b"()[Ljava/io/File;", false,
)

///|
/// Returns absolute paths to application-specific directories on all shared/external storage devices where the application's OBB files (if there are any) can be found.
/// Docs: <https://developer.android.com/reference/android/content/Context#getObbDirs()>
pub fn Context::obb_dirs(
  self : Context,
) -> @JniRuntime.JObjectArray[@JavaIo.File]? {
  let value = m_context__obb_dirs.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_context__obtain_styled_attributes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Context", b"obtainStyledAttributes", b"([I)Landroid/content/res/TypedArray;",
  false,
)

///|
/// Retrieve styled attribute information in this Context's theme.
/// Docs: <https://developer.android.com/reference/android/content/Context#obtainStyledAttributes(int[])>
pub fn Context::obtain_styled_attributes(
  self : Context,
  attrs : @JniRuntime.JIntArray,
) -> @AndroidContentRes.TypedArray {
  let value = m_context__obtain_styled_attributes.invoke_obj_obj(
    self.0,
    attrs.as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidContentRes.TypedArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidContentRes.TypedArray::from_jobject(obj)
  }
}

///|
let m_context__obtain_styled_attributes_attribute_set_array_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Context", b"obtainStyledAttributes", b"(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;",
  false,
)

///|
/// Retrieve styled attribute information in this Context's theme.
/// Docs: <https://developer.android.com/reference/android/content/Context#obtainStyledAttributes(android.util.AttributeSet,%20int[])>
pub fn[T : @AndroidUtil.IsAttributeSet] Context::obtain_styled_attributes_attribute_set_array_int(
  self : Context,
  set : T?,
  attrs : @JniRuntime.JIntArray,
) -> @AndroidContentRes.TypedArray {
  let held0 = match set {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_attribute_set().as_jobject()
  }
  let value = m_context__obtain_styled_attributes_attribute_set_array_int.invoke_obj_obj_obj(
    self.0,
    held0,
    attrs.as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidContentRes.TypedArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidContentRes.TypedArray::from_jobject(obj)
  }
}

///|
let m_context__obtain_styled_attributes_attribute_set_array_int_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Context", b"obtainStyledAttributes", b"(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;",
  false,
)

///|
/// Retrieve styled attribute information in this Context's theme.
/// Docs: <https://developer.android.com/reference/android/content/Context#obtainStyledAttributes(android.util.AttributeSet,%20int[],%20int,%20int)>
pub fn[T : @AndroidUtil.IsAttributeSet] Context::obtain_styled_attributes_attribute_set_array_int_int_int(
  self : Context,
  set : T?,
  attrs : @JniRuntime.JIntArray,
  def_style_attr : Int32,
  def_style_res : Int32,
) -> @AndroidContentRes.TypedArray {
  let args = m_context__obtain_styled_attributes_attribute_set_array_int_int_int.borrow_args(
    4,
  )
  let held0 = match set {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_attribute_set().as_jobject()
  }
  args.set_obj(0, held0)
  let held1 = attrs.as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, def_style_attr)
  args.set_i32(3, def_style_res)
  let value = m_context__obtain_styled_attributes_attribute_set_array_int_int_int.invoke_obj(
    self.0,
    args,
  )
  m_context__obtain_styled_attributes_attribute_set_array_int_int_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidContentRes.TypedArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidContentRes.TypedArray::from_jobject(obj)
  }
}

///|
let m_context__obtain_styled_attributes_int_array_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Context", b"obtainStyledAttributes", b"(I[I)Landroid/content/res/TypedArray;",
  false,
)

///|
/// Retrieve styled attribute information in this Context's theme.
/// Docs: <https://developer.android.com/reference/android/content/Context#obtainStyledAttributes(int,%20int[])>
pub fn Context::obtain_styled_attributes_int_array_int(
  self : Context,
  resid : Int32,
  attrs : @JniRuntime.JIntArray,
) -> @AndroidContentRes.TypedArray {
  let value = m_context__obtain_styled_attributes_int_array_int.invoke_obj_i32_obj(
    self.0,
    resid,
    attrs.as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidContentRes.TypedArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidContentRes.TypedArray::from_jobject(obj)
  }
}

///|
let m_context__op_package_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Context", b"getOpPackageName", b"()Ljava/lang/String;", false,
)

///|
/// Return the package name that should be used for `android.app.AppOpsManager` calls from this context, so that app ops manager's uid verification will work with the name.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/Context#getOpPackageName()>
pub fn Context::op_package_name(
  self : Context,
) -> String raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_context__op_package_name.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
pub fn Context::op_package_name_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_context__open_file_input : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Context", b"openFileInput", b"(Ljava/lang/String;)Ljava/io/FileInputStream;",
  false,
)

///|
/// Open a private file associated with this Context's application package for reading.
/// Docs: <https://developer.android.com/reference/android/content/Context#openFileInput(java.lang.String)>
pub fn Context::open_file_input(
  self : Context,
  name : String,
) -> @JavaIo.FileInputStream? raise @JniRuntime.JniError {
  let args = m_context__open_file_input.borrow_args(1)
  args.set_string(0, name)
  let value = m_context__open_file_input.invoke_obj(self.0, args)
  args.drop_locals()
  m_context__open_file_input.release_args()
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JavaIo.FileInputStream::from_jobject(obj))
  }
}

///|
let m_context__open_file_output : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Context", b"openFileOutput", b"(Ljava/lang/String;I)Ljava/io/FileOutputStream;",
  false,
)

///|
/// Open a private file associated with this Context's application package for writing.
/// Docs: <https://developer.android.com/reference/android/content/Context#openFileOutput(java.lang.String,%20int)>
pub fn Context::open_file_output(
  self : Context,
  name : String,
  mode : Int32,
) -> @JavaIo.FileOutputStream? raise @JniRuntime.JniError {
  let args = m_context__open_file_output.borrow_args(2)
  args.set_string(0, name)
  args.set_i32(1, mode)
  let value = m_context__open_file_output.invoke_obj(self.0, args)
  args.drop_locals()
  m_context__open_file_output.release_args()
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JavaIo.FileOutputStream::from_jobject(obj))
  }
}

///|
let m_context__open_or_create_database : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Context", b"openOrCreateDatabase", b"(Ljava/lang/String;ILandroid/database/sqlite/SQLiteDatabase$CursorFactory;)Landroid/database/sqlite/SQLiteDatabase;",
  false,
)

///|
/// Open a new private SQLiteDatabase associated with this Context's application package.
/// Docs: <https://developer.android.com/reference/android/content/Context#openOrCreateDatabase(java.lang.String,%20int,%20android.database.sqlite.SQLiteDatabase.CursorFactory)>
pub fn Context::open_or_create_database(
  self : Context,
  name : String,
  mode : Int32,
  factory : @JniRuntime.JObject,
) -> @JniRuntime.JObject? {
  let args = m_context__open_or_create_database.borrow_args(3)
  args.set_string(0, name)
  args.set_i32(1, mode)
  let held2 = factory.as_jobject()
  args.set_obj(2, held2)
  let value = m_context__open_or_create_database.invoke_obj(self.0, args)
  args.drop_locals()
  m_context__open_or_create_database.release_args()
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObject::from_jobject(obj))
  }
}

///|
let m_context__open_or_create_database_database_error_handler : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Context", b"openOrCreateDatabase", b"(Ljava/lang/String;ILandroid/database/sqlite/SQLiteDatabase$CursorFactory;Landroid/database/DatabaseErrorHandler;)Landroid/database/sqlite/SQLiteDatabase;",
  false,
)

///|
/// Open a new private SQLiteDatabase associated with this Context's application package.
/// Docs: <https://developer.android.com/reference/android/content/Context#openOrCreateDatabase(java.lang.String,%20int,%20android.database.sqlite.SQLiteDatabase.CursorFactory,%20android.database.DatabaseErrorHandler)>
pub fn Context::open_or_create_database_database_error_handler(
  self : Context,
  name : String,
  mode : Int32,
  factory : @JniRuntime.JObject,
  error_handler : @JniRuntime.JObject?,
) -> @JniRuntime.JObject? {
  let args = m_context__open_or_create_database_database_error_handler.borrow_args(
    4,
  )
  args.set_string(0, name)
  args.set_i32(1, mode)
  let held2 = factory.as_jobject()
  args.set_obj(2, held2)
  let held3 = match error_handler {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_jobject()
  }
  args.set_obj(3, held3)
  let value = m_context__open_or_create_database_database_error_handler.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_context__open_or_create_database_database_error_handler.release_args()
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObject::from_jobject(obj))
  }
}

///|
let m_context__package_code_path : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Context", b"getPackageCodePath", b"()Ljava/lang/String;", false,
)

///|
/// Return the full path to this context's primary Android package.
/// Docs: <https://developer.android.com/reference/android/content/Context#getPackageCodePath()>
pub fn Context::package_code_path(self : Context) -> String? {
  let value = m_context__package_code_path.invoke_string_0(self.0)
  value
}

///|
let m_context__package_manager : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Context", b"getPackageManager", b"()Landroid/content/pm/PackageManager;",
  false,
)

///|
/// Return PackageManager instance to find global package information.
/// Docs: <https://developer.android.com/reference/android/content/Context#getPackageManager()>
pub fn Context::package_manager(self : Context) -> @JniRuntime.JObject {
  let value = m_context__package_manager.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JObject::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JObject::from_jobject(obj)
  }
}

///|
let m_context__package_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Context", b"getPackageName", b"()Ljava/lang/String;", false,
)

///|
/// Return the name of this application's package.
/// Docs: <https://developer.android.com/reference/android/content/Context#getPackageName()>
pub fn Context::package_name(self : Context) -> String {
  let value = m_context__package_name.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_context__package_resource_path : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Context", b"getPackageResourcePath", b"()Ljava/lang/String;",
  false,
)

///|
/// Return the full path to this context's primary Android package.
/// Docs: <https://developer.android.com/reference/android/content/Context#getPackageResourcePath()>
pub fn Context::package_resource_path(self : Context) -> String? {
  let value = m_context__package_resource_path.invoke_string_0(self.0)
  value
}

///|
let m_context__params : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Context", b"getParams", b"()Landroid/content/ContextParams;",
  false,
)

///|
/// Return the set of parameters which this Context was created with, if it was created via `#createContext(ContextParams)`.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/Context#getParams()>
pub fn Context::params(
  self : Context,
) -> ContextParams? raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_context__params.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(ContextParams::from_jobject(obj))
  }
}

///|
pub fn Context::params_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_context__peek_wallpaper : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Context", b"peekWallpaper", b"()Landroid/graphics/drawable/Drawable;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/Context#peekWallpaper()>
pub fn Context::peek_wallpaper(
  self : Context,
) -> @AndroidGraphicsDrawable.Drawable? {
  let value = m_context__peek_wallpaper.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphicsDrawable.Drawable::from_jobject(obj))
  }
}

///|
let m_context__register_component_callbacks : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Context", b"registerComponentCallbacks", b"(Landroid/content/ComponentCallbacks;)V",
  false,
)

///|
/// Add a new `ComponentCallbacks` to the base application of the Context, which will be called at the same times as the ComponentCallbacks methods of activities and other components are
/// Docs: <https://developer.android.com/reference/android/content/Context#registerComponentCallbacks(android.content.ComponentCallbacks)>
pub fn[T : IsComponentCallbacks] Context::register_component_callbacks(
  self : Context,
  callback : T,
) -> Unit {
  m_context__register_component_callbacks.invoke_void_obj(
    self.0,
    callback.as_component_callbacks().as_jobject(),
  )
}

///|
let m_context__register_device_id_change_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Context", b"registerDeviceIdChangeListener", b"(Ljava/util/concurrent/Executor;Ljava/util/function/IntConsumer;)V",
  false,
)

///|
/// Adds a new device ID changed listener to the `Context`, which will be called when the device association is changed by the system.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/Context#registerDeviceIdChangeListener(java.util.concurrent.Executor,%20java.util.function.IntConsumer)>
pub fn[
  T0 : @JavaUtilConcurrent.IsExecutor,
  T1 : @JavaUtilFunction.IsIntConsumer,
] Context::register_device_id_change_listener(
  self : Context,
  executor : T0,
  listener : T1,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  m_context__register_device_id_change_listener.invoke_void_obj_obj(
    self.0,
    executor.as_executor().as_jobject(),
    listener.as_int_consumer().as_jobject(),
  )
}

///|
pub fn Context::register_device_id_change_listener_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_context__register_receiver : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Context", b"registerReceiver", b"(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;",
  false,
)

///|
/// Register a BroadcastReceiver to be run in the main activity thread.
/// Docs: <https://developer.android.com/reference/android/content/Context#registerReceiver(android.content.BroadcastReceiver,%20android.content.IntentFilter)>
pub fn[T0 : IsBroadcastReceiver, T1 : IsIntentFilter] Context::register_receiver(
  self : Context,
  receiver : T0?,
  filter : T1,
) -> Intent? {
  let held0 = match receiver {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_broadcast_receiver().as_jobject()
  }
  let value = m_context__register_receiver.invoke_obj_obj_obj(
    self.0,
    held0,
    filter.as_intent_filter().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(Intent::from_jobject(obj))
  }
}

///|
let m_context__register_receiver_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Context", b"registerReceiver", b"(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)Landroid/content/Intent;",
  false,
)

///|
/// Register to receive intent broadcasts, with the receiver optionally being exposed to Instant Apps.
/// Docs: <https://developer.android.com/reference/android/content/Context#registerReceiver(android.content.BroadcastReceiver,%20android.content.IntentFilter,%20int)>
pub fn[T0 : IsBroadcastReceiver, T1 : IsIntentFilter] Context::register_receiver_int(
  self : Context,
  receiver : T0?,
  filter : T1,
  flags : Int32,
) -> Intent? {
  let args = m_context__register_receiver_int.borrow_args(3)
  let held0 = match receiver {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_broadcast_receiver().as_jobject()
  }
  args.set_obj(0, held0)
  let held1 = filter.as_intent_filter().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, flags)
  let value = m_context__register_receiver_int.invoke_obj(self.0, args)
  m_context__register_receiver_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(Intent::from_jobject(obj))
  }
}

///|
let m_context__register_receiver_string_handler : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Context", b"registerReceiver", b"(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;)Landroid/content/Intent;",
  false,
)

///|
/// Register to receive intent broadcasts, to run in the context of scheduler.
/// Docs: <https://developer.android.com/reference/android/content/Context#registerReceiver(android.content.BroadcastReceiver,%20android.content.IntentFilter,%20java.lang.String,%20android.os.Handler)>
pub fn[T0 : IsBroadcastReceiver, T1 : IsIntentFilter, T3 : @AndroidOs.IsHandler] Context::register_receiver_string_handler(
  self : Context,
  receiver : T0,
  filter : T1,
  broadcast_permission : String?,
  scheduler : T3?,
) -> Intent? {
  let args = m_context__register_receiver_string_handler.borrow_args(4)
  let held0 = receiver.as_broadcast_receiver().as_jobject()
  args.set_obj(0, held0)
  let held1 = filter.as_intent_filter().as_jobject()
  args.set_obj(1, held1)
  args.set_string_opt(2, broadcast_permission)
  let held3 = match scheduler {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_handler().as_jobject()
  }
  args.set_obj(3, held3)
  let value = m_context__register_receiver_string_handler.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_context__register_receiver_string_handler.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held3)
  match value {
    None => None
    Some(obj) => Some(Intent::from_jobject(obj))
  }
}

///|
let m_context__register_receiver_string_handler_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Context", b"registerReceiver", b"(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;I)Landroid/content/Intent;",
  false,
)

///|
/// Register to receive intent broadcasts, to run in the context of scheduler.
/// Docs: <https://developer.android.com/reference/android/content/Context#registerReceiver(android.content.BroadcastReceiver,%20android.content.IntentFilter,%20java.lang.String,%20android.os.Handler,%20int)>
pub fn[T0 : IsBroadcastReceiver, T1 : IsIntentFilter, T3 : @AndroidOs.IsHandler] Context::register_receiver_string_handler_int(
  self : Context,
  receiver : T0,
  filter : T1,
  broadcast_permission : String?,
  scheduler : T3?,
  flags : Int32,
) -> Intent? {
  let args = m_context__register_receiver_string_handler_int.borrow_args(5)
  let held0 = receiver.as_broadcast_receiver().as_jobject()
  args.set_obj(0, held0)
  let held1 = filter.as_intent_filter().as_jobject()
  args.set_obj(1, held1)
  args.set_string_opt(2, broadcast_permission)
  let held3 = match scheduler {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_handler().as_jobject()
  }
  args.set_obj(3, held3)
  args.set_i32(4, flags)
  let value = m_context__register_receiver_string_handler_int.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_context__register_receiver_string_handler_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held3)
  match value {
    None => None
    Some(obj) => Some(Intent::from_jobject(obj))
  }
}

///|
let m_context__remove_sticky_broadcast : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Context", b"removeStickyBroadcast", b"(Landroid/content/Intent;)V",
  false,
)

///|
/// Remove the data previously sent with `#sendStickyBroadcast`, so that it is as if the sticky broadcast had never happened.
/// Docs: <https://developer.android.com/reference/android/content/Context#removeStickyBroadcast(android.content.Intent)>
pub fn[T : IsIntent] Context::remove_sticky_broadcast(
  self : Context,
  intent : T,
) -> Unit {
  m_context__remove_sticky_broadcast.invoke_void_obj(
    self.0,
    intent.as_intent().as_jobject(),
  )
}

///|
let m_context__remove_sticky_broadcast_as_user : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Context", b"removeStickyBroadcastAsUser", b"(Landroid/content/Intent;Landroid/os/UserHandle;)V",
  false,
)

///|
/// Version of `#removeStickyBroadcast(Intent)` that allows you to specify the user the broadcast will be sent to.
/// Docs: <https://developer.android.com/reference/android/content/Context#removeStickyBroadcastAsUser(android.content.Intent,%20android.os.UserHandle)>
pub fn[T0 : IsIntent, T1 : @AndroidOs.IsUserHandle] Context::remove_sticky_broadcast_as_user(
  self : Context,
  intent : T0,
  user : T1,
) -> Unit {
  m_context__remove_sticky_broadcast_as_user.invoke_void_obj_obj(
    self.0,
    intent.as_intent().as_jobject(),
    user.as_user_handle().as_jobject(),
  )
}

///|
let m_context__resources : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Context", b"getResources", b"()Landroid/content/res/Resources;",
  false,
)

///|
/// Returns a Resources instance for the application's package.
/// Docs: <https://developer.android.com/reference/android/content/Context#getResources()>
pub fn Context::resources(self : Context) -> @AndroidContentRes.Resources {
  let value = m_context__resources.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidContentRes.Resources::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidContentRes.Resources::from_jobject(obj)
  }
}

///|
let m_context__revoke_self_permission_on_kill : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Context", b"revokeSelfPermissionOnKill", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Triggers the asynchronous revocation of a runtime permission.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/Context#revokeSelfPermissionOnKill(java.lang.String)>
pub fn Context::revoke_self_permission_on_kill(
  self : Context,
  perm_name : String,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_context__revoke_self_permission_on_kill.borrow_args(1)
  args.set_string(0, perm_name)
  m_context__revoke_self_permission_on_kill.invoke_void(self.0, args)
  args.drop_locals()
  m_context__revoke_self_permission_on_kill.release_args()
}

///|
pub fn Context::revoke_self_permission_on_kill_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_context__revoke_self_permissions_on_kill : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Context", b"revokeSelfPermissionsOnKill", b"(Ljava/util/Collection;)V",
  false,
)

///|
/// Triggers the revocation of one or more permissions for the calling package.
/// signature: (Ljava/util/Collection<Ljava/lang/String;>;)V
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/Context#revokeSelfPermissionsOnKill(java.util.Collection)>
pub fn[T : @JavaUtil.IsCollection] Context::revoke_self_permissions_on_kill(
  self : Context,
  permissions : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  m_context__revoke_self_permissions_on_kill.invoke_void_obj(
    self.0,
    permissions.as_collection().as_jobject(),
  )
}

///|
pub fn Context::revoke_self_permissions_on_kill_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_context__revoke_uri_permission : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Context", b"revokeUriPermission", b"(Landroid/net/Uri;I)V", false,
)

///|
/// Remove all permissions to access a particular content provider Uri that were previously added with `#grantUriPermission` or any other mechanism.
/// Docs: <https://developer.android.com/reference/android/content/Context#revokeUriPermission(android.net.Uri,%20int)>
pub fn[T : @AndroidNet.IsUri] Context::revoke_uri_permission(
  self : Context,
  uri : T,
  mode_flags : Int32,
) -> Unit {
  m_context__revoke_uri_permission.invoke_void_obj_i32(
    self.0,
    uri.as_uri().as_jobject(),
    mode_flags,
  )
}

///|
let m_context__revoke_uri_permission_string_uri_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Context", b"revokeUriPermission", b"(Ljava/lang/String;Landroid/net/Uri;I)V",
  false,
)

///|
/// Remove permissions to access a particular content provider Uri that were previously added with `#grantUriPermission` for a specific target package.
/// Docs: <https://developer.android.com/reference/android/content/Context#revokeUriPermission(java.lang.String,%20android.net.Uri,%20int)>
pub fn[T : @AndroidNet.IsUri] Context::revoke_uri_permission_string_uri_int(
  self : Context,
  to_package : String,
  uri : T,
  mode_flags : Int32,
) -> Unit {
  let args = m_context__revoke_uri_permission_string_uri_int.borrow_args(3)
  args.set_string(0, to_package)
  let held1 = uri.as_uri().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, mode_flags)
  m_context__revoke_uri_permission_string_uri_int.invoke_void(self.0, args)
  args.drop_locals()
  m_context__revoke_uri_permission_string_uri_int.release_args()
  @JniRuntime.keepalive(held1)
}

///|
let m_context__send_broadcast : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Context", b"sendBroadcast", b"(Landroid/content/Intent;)V", false,
)

///|
/// Broadcast the given intent to all interested BroadcastReceivers.
/// Docs: <https://developer.android.com/reference/android/content/Context#sendBroadcast(android.content.Intent)>
pub fn[T : IsIntent] Context::send_broadcast(
  self : Context,
  intent : T,
) -> Unit {
  m_context__send_broadcast.invoke_void_obj(
    self.0,
    intent.as_intent().as_jobject(),
  )
}

///|
let m_context__send_broadcast_as_user : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Context", b"sendBroadcastAsUser", b"(Landroid/content/Intent;Landroid/os/UserHandle;)V",
  false,
)

///|
/// Version of `#sendBroadcast(Intent)` that allows you to specify the user the broadcast will be sent to.
/// Docs: <https://developer.android.com/reference/android/content/Context#sendBroadcastAsUser(android.content.Intent,%20android.os.UserHandle)>
pub fn[T0 : IsIntent, T1 : @AndroidOs.IsUserHandle] Context::send_broadcast_as_user(
  self : Context,
  intent : T0,
  user : T1,
) -> Unit {
  m_context__send_broadcast_as_user.invoke_void_obj_obj(
    self.0,
    intent.as_intent().as_jobject(),
    user.as_user_handle().as_jobject(),
  )
}

///|
let m_context__send_broadcast_as_user_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Context", b"sendBroadcastAsUser", b"(Landroid/content/Intent;Landroid/os/UserHandle;Ljava/lang/String;)V",
  false,
)

///|
/// Version of `#sendBroadcast(Intent, String)` that allows you to specify the user the broadcast will be sent to.
/// Docs: <https://developer.android.com/reference/android/content/Context#sendBroadcastAsUser(android.content.Intent,%20android.os.UserHandle,%20java.lang.String)>
pub fn[T0 : IsIntent, T1 : @AndroidOs.IsUserHandle] Context::send_broadcast_as_user_string(
  self : Context,
  intent : T0,
  user : T1,
  receiver_permission : String?,
) -> Unit {
  let args = m_context__send_broadcast_as_user_string.borrow_args(3)
  let held0 = intent.as_intent().as_jobject()
  args.set_obj(0, held0)
  let held1 = user.as_user_handle().as_jobject()
  args.set_obj(1, held1)
  args.set_string_opt(2, receiver_permission)
  m_context__send_broadcast_as_user_string.invoke_void(self.0, args)
  args.drop_locals()
  m_context__send_broadcast_as_user_string.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_context__send_broadcast_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Context", b"sendBroadcast", b"(Landroid/content/Intent;Ljava/lang/String;)V",
  false,
)

///|
/// Broadcast the given intent to all interested BroadcastReceivers, allowing an optional required permission to be enforced.
/// Docs: <https://developer.android.com/reference/android/content/Context#sendBroadcast(android.content.Intent,%20java.lang.String)>
pub fn[T : IsIntent] Context::send_broadcast_string(
  self : Context,
  intent : T,
  receiver_permission : String?,
) -> Unit {
  let args = m_context__send_broadcast_string.borrow_args(2)
  let held0 = intent.as_intent().as_jobject()
  args.set_obj(0, held0)
  args.set_string_opt(1, receiver_permission)
  m_context__send_broadcast_string.invoke_void(self.0, args)
  args.drop_locals()
  m_context__send_broadcast_string.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_context__send_broadcast_string_bundle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Context", b"sendBroadcast", b"(Landroid/content/Intent;Ljava/lang/String;Landroid/os/Bundle;)V",
  false,
)

///|
/// Broadcast the given intent to all interested BroadcastReceivers, allowing an optional required permission to be enforced.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/Context#sendBroadcast(android.content.Intent,%20java.lang.String,%20android.os.Bundle)>
pub fn[T0 : IsIntent, T2 : @AndroidOs.IsBundle] Context::send_broadcast_string_bundle(
  self : Context,
  intent : T0,
  receiver_permission : String?,
  options : T2?,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_context__send_broadcast_string_bundle.borrow_args(3)
  let held0 = intent.as_intent().as_jobject()
  args.set_obj(0, held0)
  args.set_string_opt(1, receiver_permission)
  let held2 = match options {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  args.set_obj(2, held2)
  m_context__send_broadcast_string_bundle.invoke_void(self.0, args)
  args.drop_locals()
  m_context__send_broadcast_string_bundle.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
}

///|
pub fn Context::send_broadcast_string_bundle_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_context__send_broadcast_with_multiple_permissions : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Context", b"sendBroadcastWithMultiplePermissions", b"(Landroid/content/Intent;[Ljava/lang/String;)V",
  false,
)

///|
/// Broadcast the given intent to all interested BroadcastReceivers, allowing an array of required permissions to be enforced.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/Context#sendBroadcastWithMultiplePermissions(android.content.Intent,%20java.lang.String[])>
pub fn[T : IsIntent] Context::send_broadcast_with_multiple_permissions(
  self : Context,
  intent : T,
  receiver_permissions : @JniRuntime.JObjectArray[@JavaLang.JString],
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  m_context__send_broadcast_with_multiple_permissions.invoke_void_obj_obj(
    self.0,
    intent.as_intent().as_jobject(),
    receiver_permissions.as_jobject(),
  )
}

///|
pub fn Context::send_broadcast_with_multiple_permissions_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_context__send_ordered_broadcast : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Context", b"sendOrderedBroadcast", b"(Landroid/content/Intent;Ljava/lang/String;)V",
  false,
)

///|
/// Broadcast the given intent to all interested BroadcastReceivers, delivering them one at a time to allow more preferred receivers to consume the broadcast before it is delivered to less
/// Docs: <https://developer.android.com/reference/android/content/Context#sendOrderedBroadcast(android.content.Intent,%20java.lang.String)>
pub fn[T : IsIntent] Context::send_ordered_broadcast(
  self : Context,
  intent : T,
  receiver_permission : String?,
) -> Unit {
  let args = m_context__send_ordered_broadcast.borrow_args(2)
  let held0 = intent.as_intent().as_jobject()
  args.set_obj(0, held0)
  args.set_string_opt(1, receiver_permission)
  m_context__send_ordered_broadcast.invoke_void(self.0, args)
  args.drop_locals()
  m_context__send_ordered_broadcast.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_context__send_ordered_broadcast_as_user : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Context", b"sendOrderedBroadcastAsUser", b"(Landroid/content/Intent;Landroid/os/UserHandle;Ljava/lang/String;Landroid/content/BroadcastReceiver;Landroid/os/Handler;ILjava/lang/String;Landroid/os/Bundle;)V",
  false,
)

///|
/// Version of `#sendOrderedBroadcast(Intent, String, BroadcastReceiver, Handler, int, String, Bundle)` that allows you to specify the user the broadcast will be sent to.
/// Docs: <https://developer.android.com/reference/android/content/Context#sendOrderedBroadcastAsUser(android.content.Intent,%20android.os.UserHandle,%20java.lang.String,%20android.content.BroadcastReceiver,%20android.os.Handler,%20int,%20java.lang.String,%20android.os.Bundle)>
pub fn[
  T0 : IsIntent,
  T1 : @AndroidOs.IsUserHandle,
  T3 : IsBroadcastReceiver,
  T4 : @AndroidOs.IsHandler,
  T7 : @AndroidOs.IsBundle,
] Context::send_ordered_broadcast_as_user(
  self : Context,
  intent : T0,
  user : T1,
  receiver_permission : String?,
  result_receiver : T3,
  scheduler : T4?,
  initial_code : Int32,
  initial_data : String?,
  initial_extras : T7?,
) -> Unit {
  let args = m_context__send_ordered_broadcast_as_user.borrow_args(8)
  let held0 = intent.as_intent().as_jobject()
  args.set_obj(0, held0)
  let held1 = user.as_user_handle().as_jobject()
  args.set_obj(1, held1)
  args.set_string_opt(2, receiver_permission)
  let held3 = result_receiver.as_broadcast_receiver().as_jobject()
  args.set_obj(3, held3)
  let held4 = match scheduler {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_handler().as_jobject()
  }
  args.set_obj(4, held4)
  args.set_i32(5, initial_code)
  args.set_string_opt(6, initial_data)
  let held7 = match initial_extras {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  args.set_obj(7, held7)
  m_context__send_ordered_broadcast_as_user.invoke_void(self.0, args)
  args.drop_locals()
  m_context__send_ordered_broadcast_as_user.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
  @JniRuntime.keepalive(held7)
}

///|
let m_context__send_ordered_broadcast_broadcast_receiver_handler_int_string_bundle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Context", b"sendOrderedBroadcast", b"(Landroid/content/Intent;Ljava/lang/String;Landroid/content/BroadcastReceiver;Landroid/os/Handler;ILjava/lang/String;Landroid/os/Bundle;)V",
  false,
)

///|
/// Version of `#sendBroadcast(Intent)` that allows you to receive data back from the broadcast.
/// Docs: <https://developer.android.com/reference/android/content/Context#sendOrderedBroadcast(android.content.Intent,%20java.lang.String,%20android.content.BroadcastReceiver,%20android.os.Handler,%20int,%20java.lang.String,%20android.os.Bundle)>
pub fn[
  T0 : IsIntent,
  T2 : IsBroadcastReceiver,
  T3 : @AndroidOs.IsHandler,
  T6 : @AndroidOs.IsBundle,
] Context::send_ordered_broadcast_broadcast_receiver_handler_int_string_bundle(
  self : Context,
  intent : T0,
  receiver_permission : String?,
  result_receiver : T2?,
  scheduler : T3?,
  initial_code : Int32,
  initial_data : String?,
  initial_extras : T6?,
) -> Unit {
  let args = m_context__send_ordered_broadcast_broadcast_receiver_handler_int_string_bundle.borrow_args(
    7,
  )
  let held0 = intent.as_intent().as_jobject()
  args.set_obj(0, held0)
  args.set_string_opt(1, receiver_permission)
  let held2 = match result_receiver {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_broadcast_receiver().as_jobject()
  }
  args.set_obj(2, held2)
  let held3 = match scheduler {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_handler().as_jobject()
  }
  args.set_obj(3, held3)
  args.set_i32(4, initial_code)
  args.set_string_opt(5, initial_data)
  let held6 = match initial_extras {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  args.set_obj(6, held6)
  m_context__send_ordered_broadcast_broadcast_receiver_handler_int_string_bundle.invoke_void(
    self.0,
    args,
  )
  args.drop_locals()
  m_context__send_ordered_broadcast_broadcast_receiver_handler_int_string_bundle.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held6)
}

///|
let m_context__send_ordered_broadcast_bundle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Context", b"sendOrderedBroadcast", b"(Landroid/content/Intent;Ljava/lang/String;Landroid/os/Bundle;)V",
  false,
)

///|
/// Broadcast the given intent to all interested BroadcastReceivers, delivering them one at a time to allow more preferred receivers to consume the broadcast before it is delivered to less
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/Context#sendOrderedBroadcast(android.content.Intent,%20java.lang.String,%20android.os.Bundle)>
pub fn[T0 : IsIntent, T2 : @AndroidOs.IsBundle] Context::send_ordered_broadcast_bundle(
  self : Context,
  intent : T0,
  receiver_permission : String?,
  options : T2?,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_context__send_ordered_broadcast_bundle.borrow_args(3)
  let held0 = intent.as_intent().as_jobject()
  args.set_obj(0, held0)
  args.set_string_opt(1, receiver_permission)
  let held2 = match options {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  args.set_obj(2, held2)
  m_context__send_ordered_broadcast_bundle.invoke_void(self.0, args)
  args.drop_locals()
  m_context__send_ordered_broadcast_bundle.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
}

///|
pub fn Context::send_ordered_broadcast_bundle_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_context__send_ordered_broadcast_bundle_broadcast_receiver_handler_int_string_bundle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Context", b"sendOrderedBroadcast", b"(Landroid/content/Intent;Ljava/lang/String;Landroid/os/Bundle;Landroid/content/BroadcastReceiver;Landroid/os/Handler;ILjava/lang/String;Landroid/os/Bundle;)V",
  false,
)

///|
/// Version of `#sendBroadcast(Intent)` that allows you to receive data back from the broadcast.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/Context#sendOrderedBroadcast(android.content.Intent,%20java.lang.String,%20android.os.Bundle,%20android.content.BroadcastReceiver,%20android.os.Handler,%20int,%20java.lang.String,%20android.os.Bundle)>
pub fn[
  T0 : IsIntent,
  T2 : @AndroidOs.IsBundle,
  T3 : IsBroadcastReceiver,
  T4 : @AndroidOs.IsHandler,
  T7 : @AndroidOs.IsBundle,
] Context::send_ordered_broadcast_bundle_broadcast_receiver_handler_int_string_bundle(
  self : Context,
  intent : T0,
  receiver_permission : String?,
  options : T2?,
  result_receiver : T3?,
  scheduler : T4?,
  initial_code : Int32,
  initial_data : String?,
  initial_extras : T7?,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_context__send_ordered_broadcast_bundle_broadcast_receiver_handler_int_string_bundle.borrow_args(
    8,
  )
  let held0 = intent.as_intent().as_jobject()
  args.set_obj(0, held0)
  args.set_string_opt(1, receiver_permission)
  let held2 = match options {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  args.set_obj(2, held2)
  let held3 = match result_receiver {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_broadcast_receiver().as_jobject()
  }
  args.set_obj(3, held3)
  let held4 = match scheduler {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_handler().as_jobject()
  }
  args.set_obj(4, held4)
  args.set_i32(5, initial_code)
  args.set_string_opt(6, initial_data)
  let held7 = match initial_extras {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  args.set_obj(7, held7)
  m_context__send_ordered_broadcast_bundle_broadcast_receiver_handler_int_string_bundle.invoke_void(
    self.0,
    args,
  )
  args.drop_locals()
  m_context__send_ordered_broadcast_bundle_broadcast_receiver_handler_int_string_bundle.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
  @JniRuntime.keepalive(held7)
}

///|
pub fn Context::send_ordered_broadcast_bundle_broadcast_receiver_handler_int_string_bundle_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_context__send_ordered_broadcast_string_broadcast_receiver_handler_int_string_bundle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Context", b"sendOrderedBroadcast", b"(Landroid/content/Intent;Ljava/lang/String;Ljava/lang/String;Landroid/content/BroadcastReceiver;Landroid/os/Handler;ILjava/lang/String;Landroid/os/Bundle;)V",
  false,
)

///|
/// Version of `#sendOrderedBroadcast(Intent, String, BroadcastReceiver, Handler, int, String,` Bundle)} that allows you to specify the App Op to enforce restrictions on which receivers the
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/Context#sendOrderedBroadcast(android.content.Intent,%20java.lang.String,%20java.lang.String,%20android.content.BroadcastReceiver,%20android.os.Handler,%20int,%20java.lang.String,%20android.os.Bundle)>
pub fn[
  T0 : IsIntent,
  T3 : IsBroadcastReceiver,
  T4 : @AndroidOs.IsHandler,
  T7 : @AndroidOs.IsBundle,
] Context::send_ordered_broadcast_string_broadcast_receiver_handler_int_string_bundle(
  self : Context,
  intent : T0,
  receiver_permission : String?,
  receiver_app_op : String?,
  result_receiver : T3?,
  scheduler : T4?,
  initial_code : Int32,
  initial_data : String?,
  initial_extras : T7?,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_context__send_ordered_broadcast_string_broadcast_receiver_handler_int_string_bundle.borrow_args(
    8,
  )
  let held0 = intent.as_intent().as_jobject()
  args.set_obj(0, held0)
  args.set_string_opt(1, receiver_permission)
  args.set_string_opt(2, receiver_app_op)
  let held3 = match result_receiver {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_broadcast_receiver().as_jobject()
  }
  args.set_obj(3, held3)
  let held4 = match scheduler {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_handler().as_jobject()
  }
  args.set_obj(4, held4)
  args.set_i32(5, initial_code)
  args.set_string_opt(6, initial_data)
  let held7 = match initial_extras {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  args.set_obj(7, held7)
  m_context__send_ordered_broadcast_string_broadcast_receiver_handler_int_string_bundle.invoke_void(
    self.0,
    args,
  )
  args.drop_locals()
  m_context__send_ordered_broadcast_string_broadcast_receiver_handler_int_string_bundle.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
  @JniRuntime.keepalive(held7)
}

///|
pub fn Context::send_ordered_broadcast_string_broadcast_receiver_handler_int_string_bundle_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_context__send_sticky_broadcast : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Context", b"sendStickyBroadcast", b"(Landroid/content/Intent;)V",
  false,
)

///|
/// Perform a `#sendBroadcast(Intent)` that is "sticky," meaning the Intent you are sending stays around after the broadcast is complete, so that others can quickly retrieve that data through
/// Docs: <https://developer.android.com/reference/android/content/Context#sendStickyBroadcast(android.content.Intent)>
pub fn[T : IsIntent] Context::send_sticky_broadcast(
  self : Context,
  intent : T,
) -> Unit {
  m_context__send_sticky_broadcast.invoke_void_obj(
    self.0,
    intent.as_intent().as_jobject(),
  )
}

///|
let m_context__send_sticky_broadcast_as_user : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Context", b"sendStickyBroadcastAsUser", b"(Landroid/content/Intent;Landroid/os/UserHandle;)V",
  false,
)

///|
/// Version of `#sendStickyBroadcast(Intent)` that allows you to specify the user the broadcast will be sent to.
/// Docs: <https://developer.android.com/reference/android/content/Context#sendStickyBroadcastAsUser(android.content.Intent,%20android.os.UserHandle)>
pub fn[T0 : IsIntent, T1 : @AndroidOs.IsUserHandle] Context::send_sticky_broadcast_as_user(
  self : Context,
  intent : T0,
  user : T1,
) -> Unit {
  m_context__send_sticky_broadcast_as_user.invoke_void_obj_obj(
    self.0,
    intent.as_intent().as_jobject(),
    user.as_user_handle().as_jobject(),
  )
}

///|
let m_context__send_sticky_broadcast_bundle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Context", b"sendStickyBroadcast", b"(Landroid/content/Intent;Landroid/os/Bundle;)V",
  false,
)

///|
/// Perform a `#sendBroadcast(Intent)` that is "sticky," meaning the Intent you are sending stays around after the broadcast is complete, so that others can quickly retrieve that data through
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/Context#sendStickyBroadcast(android.content.Intent,%20android.os.Bundle)>
pub fn[T0 : IsIntent, T1 : @AndroidOs.IsBundle] Context::send_sticky_broadcast_bundle(
  self : Context,
  intent : T0,
  options : T1?,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let held1 = match options {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  m_context__send_sticky_broadcast_bundle.invoke_void_obj_obj(
    self.0,
    intent.as_intent().as_jobject(),
    held1,
  )
}

///|
pub fn Context::send_sticky_broadcast_bundle_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_context__send_sticky_ordered_broadcast : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Context", b"sendStickyOrderedBroadcast", b"(Landroid/content/Intent;Landroid/content/BroadcastReceiver;Landroid/os/Handler;ILjava/lang/String;Landroid/os/Bundle;)V",
  false,
)

///|
/// Version of `#sendStickyBroadcast` that allows you to receive data back from the broadcast.
/// Docs: <https://developer.android.com/reference/android/content/Context#sendStickyOrderedBroadcast(android.content.Intent,%20android.content.BroadcastReceiver,%20android.os.Handler,%20int,%20java.lang.String,%20android.os.Bundle)>
pub fn[
  T0 : IsIntent,
  T1 : IsBroadcastReceiver,
  T2 : @AndroidOs.IsHandler,
  T5 : @AndroidOs.IsBundle,
] Context::send_sticky_ordered_broadcast(
  self : Context,
  intent : T0,
  result_receiver : T1,
  scheduler : T2?,
  initial_code : Int32,
  initial_data : String?,
  initial_extras : T5?,
) -> Unit {
  let args = m_context__send_sticky_ordered_broadcast.borrow_args(6)
  let held0 = intent.as_intent().as_jobject()
  args.set_obj(0, held0)
  let held1 = result_receiver.as_broadcast_receiver().as_jobject()
  args.set_obj(1, held1)
  let held2 = match scheduler {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_handler().as_jobject()
  }
  args.set_obj(2, held2)
  args.set_i32(3, initial_code)
  args.set_string_opt(4, initial_data)
  let held5 = match initial_extras {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  args.set_obj(5, held5)
  m_context__send_sticky_ordered_broadcast.invoke_void(self.0, args)
  args.drop_locals()
  m_context__send_sticky_ordered_broadcast.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held5)
}

///|
let m_context__send_sticky_ordered_broadcast_as_user : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Context", b"sendStickyOrderedBroadcastAsUser", b"(Landroid/content/Intent;Landroid/os/UserHandle;Landroid/content/BroadcastReceiver;Landroid/os/Handler;ILjava/lang/String;Landroid/os/Bundle;)V",
  false,
)

///|
/// Version of `#sendStickyOrderedBroadcast(Intent, BroadcastReceiver, Handler, int, String, Bundle)` that allows you to specify the user the broadcast will be sent to.
/// Docs: <https://developer.android.com/reference/android/content/Context#sendStickyOrderedBroadcastAsUser(android.content.Intent,%20android.os.UserHandle,%20android.content.BroadcastReceiver,%20android.os.Handler,%20int,%20java.lang.String,%20android.os.Bundle)>
pub fn[
  T0 : IsIntent,
  T1 : @AndroidOs.IsUserHandle,
  T2 : IsBroadcastReceiver,
  T3 : @AndroidOs.IsHandler,
  T6 : @AndroidOs.IsBundle,
] Context::send_sticky_ordered_broadcast_as_user(
  self : Context,
  intent : T0,
  user : T1,
  result_receiver : T2,
  scheduler : T3?,
  initial_code : Int32,
  initial_data : String?,
  initial_extras : T6?,
) -> Unit {
  let args = m_context__send_sticky_ordered_broadcast_as_user.borrow_args(7)
  let held0 = intent.as_intent().as_jobject()
  args.set_obj(0, held0)
  let held1 = user.as_user_handle().as_jobject()
  args.set_obj(1, held1)
  let held2 = result_receiver.as_broadcast_receiver().as_jobject()
  args.set_obj(2, held2)
  let held3 = match scheduler {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_handler().as_jobject()
  }
  args.set_obj(3, held3)
  args.set_i32(4, initial_code)
  args.set_string_opt(5, initial_data)
  let held6 = match initial_extras {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  args.set_obj(6, held6)
  m_context__send_sticky_ordered_broadcast_as_user.invoke_void(self.0, args)
  args.drop_locals()
  m_context__send_sticky_ordered_broadcast_as_user.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held6)
}

///|
let m_context__set_theme : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Context", b"setTheme", b"(I)V", false,
)

///|
/// Set the base theme for this context.
/// Docs: <https://developer.android.com/reference/android/content/Context#setTheme(int)>
pub fn Context::set_theme(self : Context, resid : Int32) -> Unit {
  m_context__set_theme.invoke_void_i32(self.0, resid)
}

///|
let m_context__set_wallpaper : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Context", b"setWallpaper", b"(Landroid/graphics/Bitmap;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/Context#setWallpaper(android.graphics.Bitmap)>
pub fn[T : @AndroidGraphics.IsBitmap] Context::set_wallpaper(
  self : Context,
  bitmap : T,
) -> Unit raise @JniRuntime.JniError {
  m_context__set_wallpaper.invoke_void_obj(
    self.0,
    bitmap.as_bitmap().as_jobject(),
  )
  @JniRuntime.check_jni()
}

///|
let m_context__set_wallpaper_input_stream : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Context", b"setWallpaper", b"(Ljava/io/InputStream;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/Context#setWallpaper(java.io.InputStream)>
pub fn[T : @JavaIo.IsInputStream] Context::set_wallpaper_input_stream(
  self : Context,
  data : T,
) -> Unit raise @JniRuntime.JniError {
  m_context__set_wallpaper_input_stream.invoke_void_obj(
    self.0,
    data.as_input_stream().as_jobject(),
  )
  @JniRuntime.check_jni()
}

///|
let m_context__start_activities : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Context", b"startActivities", b"([Landroid/content/Intent;)V",
  false,
)

///|
/// Same as `#startActivities(Intent[], Bundle)` with no options specified.
/// Docs: <https://developer.android.com/reference/android/content/Context#startActivities(android.content.Intent[])>
pub fn Context::start_activities(
  self : Context,
  intents : @JniRuntime.JObjectArray[Intent],
) -> Unit {
  m_context__start_activities.invoke_void_obj(self.0, intents.as_jobject())
}

///|
let m_context__start_activities_bundle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Context", b"startActivities", b"([Landroid/content/Intent;Landroid/os/Bundle;)V",
  false,
)

///|
/// Launch multiple new activities.
/// Docs: <https://developer.android.com/reference/android/content/Context#startActivities(android.content.Intent[],%20android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] Context::start_activities_bundle(
  self : Context,
  intents : @JniRuntime.JObjectArray[Intent],
  options : T,
) -> Unit {
  m_context__start_activities_bundle.invoke_void_obj_obj(
    self.0,
    intents.as_jobject(),
    options.as_bundle().as_jobject(),
  )
}

///|
let m_context__start_activity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Context", b"startActivity", b"(Landroid/content/Intent;)V", false,
)

///|
/// Same as `#startActivity(Intent, Bundle)` with no options specified.
/// Docs: <https://developer.android.com/reference/android/content/Context#startActivity(android.content.Intent)>
pub fn[T : IsIntent] Context::start_activity(
  self : Context,
  intent : T,
) -> Unit {
  m_context__start_activity.invoke_void_obj(
    self.0,
    intent.as_intent().as_jobject(),
  )
}

///|
let m_context__start_activity_bundle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Context", b"startActivity", b"(Landroid/content/Intent;Landroid/os/Bundle;)V",
  false,
)

///|
/// Launch a new activity.
/// Docs: <https://developer.android.com/reference/android/content/Context#startActivity(android.content.Intent,%20android.os.Bundle)>
pub fn[T0 : IsIntent, T1 : @AndroidOs.IsBundle] Context::start_activity_bundle(
  self : Context,
  intent : T0,
  options : T1?,
) -> Unit {
  let held1 = match options {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  m_context__start_activity_bundle.invoke_void_obj_obj(
    self.0,
    intent.as_intent().as_jobject(),
    held1,
  )
}

///|
let m_context__start_foreground_service : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Context", b"startForegroundService", b"(Landroid/content/Intent;)Landroid/content/ComponentName;",
  false,
)

///|
/// Similar to `#startService(Intent)`, but with an implicit promise that the Service will call `android.app.Service#startForeground(int, android.app.Notification)` startForeground(int,
/// Docs: <https://developer.android.com/reference/android/content/Context#startForegroundService(android.content.Intent)>
pub fn[T : IsIntent] Context::start_foreground_service(
  self : Context,
  service : T,
) -> ComponentName? {
  let value = m_context__start_foreground_service.invoke_obj_obj(
    self.0,
    service.as_intent().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(ComponentName::from_jobject(obj))
  }
}

///|
let m_context__start_instrumentation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Context", b"startInstrumentation", b"(Landroid/content/ComponentName;Ljava/lang/String;Landroid/os/Bundle;)Z",
  false,
)

///|
/// Start executing an `android.app.Instrumentation` class.
/// Docs: <https://developer.android.com/reference/android/content/Context#startInstrumentation(android.content.ComponentName,%20java.lang.String,%20android.os.Bundle)>
pub fn[T0 : IsComponentName, T2 : @AndroidOs.IsBundle] Context::start_instrumentation(
  self : Context,
  class_name : T0,
  profile_file : String?,
  arguments : T2?,
) -> Bool {
  let args = m_context__start_instrumentation.borrow_args(3)
  let held0 = class_name.as_component_name().as_jobject()
  args.set_obj(0, held0)
  args.set_string_opt(1, profile_file)
  let held2 = match arguments {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  args.set_obj(2, held2)
  let value = m_context__start_instrumentation.invoke_bool(self.0, args)
  args.drop_locals()
  m_context__start_instrumentation.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  value
}

///|
let m_context__start_intent_sender : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Context", b"startIntentSender", b"(Landroid/content/IntentSender;Landroid/content/Intent;III)V",
  false,
)

///|
/// Same as `#startIntentSender(IntentSender, Intent, int, int, int, Bundle)` with no options specified.
/// Docs: <https://developer.android.com/reference/android/content/Context#startIntentSender(android.content.IntentSender,%20android.content.Intent,%20int,%20int,%20int)>
pub fn[T0 : IsIntentSender, T1 : IsIntent] Context::start_intent_sender(
  self : Context,
  intent : T0,
  fill_in_intent : T1?,
  flags_mask : Int32,
  flags_values : Int32,
  extra_flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  let args = m_context__start_intent_sender.borrow_args(5)
  let held0 = intent.as_intent_sender().as_jobject()
  args.set_obj(0, held0)
  let held1 = match fill_in_intent {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_intent().as_jobject()
  }
  args.set_obj(1, held1)
  args.set_i32(2, flags_mask)
  args.set_i32(3, flags_values)
  args.set_i32(4, extra_flags)
  m_context__start_intent_sender.invoke_void(self.0, args)
  m_context__start_intent_sender.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
}

///|
let m_context__start_intent_sender_bundle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Context", b"startIntentSender", b"(Landroid/content/IntentSender;Landroid/content/Intent;IIILandroid/os/Bundle;)V",
  false,
)

///|
/// Like `#startActivity(Intent, Bundle)`, but taking a IntentSender to start.
/// Docs: <https://developer.android.com/reference/android/content/Context#startIntentSender(android.content.IntentSender,%20android.content.Intent,%20int,%20int,%20int,%20android.os.Bundle)>
pub fn[T0 : IsIntentSender, T1 : IsIntent, T5 : @AndroidOs.IsBundle] Context::start_intent_sender_bundle(
  self : Context,
  intent : T0,
  fill_in_intent : T1?,
  flags_mask : Int32,
  flags_values : Int32,
  extra_flags : Int32,
  options : T5?,
) -> Unit raise @JniRuntime.JniError {
  let args = m_context__start_intent_sender_bundle.borrow_args(6)
  let held0 = intent.as_intent_sender().as_jobject()
  args.set_obj(0, held0)
  let held1 = match fill_in_intent {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_intent().as_jobject()
  }
  args.set_obj(1, held1)
  args.set_i32(2, flags_mask)
  args.set_i32(3, flags_values)
  args.set_i32(4, extra_flags)
  let held5 = match options {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  args.set_obj(5, held5)
  m_context__start_intent_sender_bundle.invoke_void(self.0, args)
  m_context__start_intent_sender_bundle.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held5)
  @JniRuntime.check_jni()
}

///|
let m_context__start_service : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Context", b"startService", b"(Landroid/content/Intent;)Landroid/content/ComponentName;",
  false,
)

///|
/// Request that a given application service be started.
/// Docs: <https://developer.android.com/reference/android/content/Context#startService(android.content.Intent)>
pub fn[T : IsIntent] Context::start_service(
  self : Context,
  service : T,
) -> ComponentName? {
  let value = m_context__start_service.invoke_obj_obj(
    self.0,
    service.as_intent().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(ComponentName::from_jobject(obj))
  }
}

///|
let m_context__stop_service : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Context", b"stopService", b"(Landroid/content/Intent;)Z", false,
)

///|
/// Request that a given application service be stopped.
/// Docs: <https://developer.android.com/reference/android/content/Context#stopService(android.content.Intent)>
pub fn[T : IsIntent] Context::stop_service(self : Context, service : T) -> Bool {
  let value = m_context__stop_service.invoke_bool_obj(
    self.0,
    service.as_intent().as_jobject(),
  )
  value
}

///|
let m_context__theme : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Context", b"getTheme", b"()Landroid/content/res/Resources$Theme;",
  false,
)

///|
/// Return the Theme object associated with this Context.
/// Docs: <https://developer.android.com/reference/android/content/Context#getTheme()>
pub fn Context::theme(self : Context) -> @AndroidContentRes.Resources_Theme {
  let value = m_context__theme.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidContentRes.Resources_Theme::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => @AndroidContentRes.Resources_Theme::from_jobject(obj)
  }
}

///|
let m_context__unbind_service : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Context", b"unbindService", b"(Landroid/content/ServiceConnection;)V",
  false,
)

///|
/// Disconnect from an application service.
/// Docs: <https://developer.android.com/reference/android/content/Context#unbindService(android.content.ServiceConnection)>
pub fn[T : IsServiceConnection] Context::unbind_service(
  self : Context,
  conn : T,
) -> Unit {
  m_context__unbind_service.invoke_void_obj(
    self.0,
    conn.as_service_connection().as_jobject(),
  )
}

///|
let m_context__unregister_component_callbacks : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Context", b"unregisterComponentCallbacks", b"(Landroid/content/ComponentCallbacks;)V",
  false,
)

///|
/// Remove a `ComponentCallbacks` object that was previously registered with `#registerComponentCallbacks(ComponentCallbacks)`.
/// Docs: <https://developer.android.com/reference/android/content/Context#unregisterComponentCallbacks(android.content.ComponentCallbacks)>
pub fn[T : IsComponentCallbacks] Context::unregister_component_callbacks(
  self : Context,
  callback : T,
) -> Unit {
  m_context__unregister_component_callbacks.invoke_void_obj(
    self.0,
    callback.as_component_callbacks().as_jobject(),
  )
}

///|
let m_context__unregister_device_id_change_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Context", b"unregisterDeviceIdChangeListener", b"(Ljava/util/function/IntConsumer;)V",
  false,
)

///|
/// Removes a device ID changed listener from the Context.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/Context#unregisterDeviceIdChangeListener(java.util.function.IntConsumer)>
pub fn[T : @JavaUtilFunction.IsIntConsumer] Context::unregister_device_id_change_listener(
  self : Context,
  listener : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  m_context__unregister_device_id_change_listener.invoke_void_obj(
    self.0,
    listener.as_int_consumer().as_jobject(),
  )
}

///|
pub fn Context::unregister_device_id_change_listener_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_context__unregister_receiver : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Context", b"unregisterReceiver", b"(Landroid/content/BroadcastReceiver;)V",
  false,
)

///|
/// Unregister a previously registered BroadcastReceiver.
/// Docs: <https://developer.android.com/reference/android/content/Context#unregisterReceiver(android.content.BroadcastReceiver)>
pub fn[T : IsBroadcastReceiver] Context::unregister_receiver(
  self : Context,
  receiver : T,
) -> Unit {
  m_context__unregister_receiver.invoke_void_obj(
    self.0,
    receiver.as_broadcast_receiver().as_jobject(),
  )
}

///|
let m_context__update_service_group : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Context", b"updateServiceGroup", b"(Landroid/content/ServiceConnection;II)V",
  false,
)

///|
/// For a service previously bound with `#bindService` or a related method, change how the system manages that service's process in relation to other processes.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/Context#updateServiceGroup(android.content.ServiceConnection,%20int,%20int)>
pub fn[T : IsServiceConnection] Context::update_service_group(
  self : Context,
  conn : T,
  group : Int32,
  importance : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_context__update_service_group.invoke_void_obj_i32_i32(
    self.0,
    conn.as_service_connection().as_jobject(),
    group,
    importance,
  )
}

///|
pub fn Context::update_service_group_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_context__wallpaper : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Context", b"getWallpaper", b"()Landroid/graphics/drawable/Drawable;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/Context#getWallpaper()>
pub fn Context::wallpaper(self : Context) -> @AndroidGraphicsDrawable.Drawable? {
  let value = m_context__wallpaper.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphicsDrawable.Drawable::from_jobject(obj))
  }
}

///|
let m_context__wallpaper_desired_minimum_height : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Context", b"getWallpaperDesiredMinimumHeight", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/Context#getWallpaperDesiredMinimumHeight()>
pub fn Context::wallpaper_desired_minimum_height(self : Context) -> Int32 {
  let value = m_context__wallpaper_desired_minimum_height.invoke_i32_0(self.0)
  value
}

///|
let m_context__wallpaper_desired_minimum_width : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Context", b"getWallpaperDesiredMinimumWidth", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/Context#getWallpaperDesiredMinimumWidth()>
pub fn Context::wallpaper_desired_minimum_width(self : Context) -> Int32 {
  let value = m_context__wallpaper_desired_minimum_width.invoke_i32_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] Context::cast(obj : T) -> Context? {
  @JniRuntime.cast(obj.as_jobject())
}
