///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission>
/// java: android.Manifest$permission
pub struct Manifest_permission(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Manifest_permission with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Manifest_permission with fn from_jobject(
  obj,
) {
  Manifest_permission(obj)
}

///|
pub impl @JniRuntime.JavaObject for Manifest_permission with fn static_class_name() {
  Some(b"android/Manifest$permission")
}

///|
pub impl Eq for Manifest_permission with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Manifest_permission with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Manifest_permission with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Manifest_permission with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Manifest_permission with Eq::{equal, not_equal}

///|
pub extend Manifest_permission with Hash::{hash_combine, hash}

///|
pub extend Manifest_permission with Show::{output, to_string}

///|
pub impl @debug.Debug for Manifest_permission with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Manifest_permission",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Manifest_permission with @debug.Debug::{to_repr}

///|
pub(open) trait IsManifest_permission {
  fn as_manifest_permission(Self) -> Manifest_permission
}

///|
pub impl IsManifest_permission for Manifest_permission with fn as_manifest_permission(
  self,
) {
  self
}

///|
pub extend Manifest_permission with IsManifest_permission::{
  as_manifest_permission,
}

///|
pub impl @JavaLang.IsObject for Manifest_permission with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Manifest_permission with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#ACCEPT_HANDOVER>
pub const Manifest_permission_ACCEPT_HANDOVER : String = "android.permission.ACCEPT_HANDOVER"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#ACCESS_BACKGROUND_LOCATION>
pub const Manifest_permission_ACCESS_BACKGROUND_LOCATION : String = "android.permission.ACCESS_BACKGROUND_LOCATION"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#ACCESS_BLOBS_ACROSS_USERS>
pub const Manifest_permission_ACCESS_BLOBS_ACROSS_USERS : String = "android.permission.ACCESS_BLOBS_ACROSS_USERS"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#ACCESS_CHECKIN_PROPERTIES>
pub const Manifest_permission_ACCESS_CHECKIN_PROPERTIES : String = "android.permission.ACCESS_CHECKIN_PROPERTIES"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#ACCESS_COARSE_LOCATION>
pub const Manifest_permission_ACCESS_COARSE_LOCATION : String = "android.permission.ACCESS_COARSE_LOCATION"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#ACCESS_FINE_LOCATION>
pub const Manifest_permission_ACCESS_FINE_LOCATION : String = "android.permission.ACCESS_FINE_LOCATION"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#ACCESS_HIDDEN_PROFILES>
pub const Manifest_permission_ACCESS_HIDDEN_PROFILES : String = "android.permission.ACCESS_HIDDEN_PROFILES"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#ACCESS_LOCATION_EXTRA_COMMANDS>
pub const Manifest_permission_ACCESS_LOCATION_EXTRA_COMMANDS : String = "android.permission.ACCESS_LOCATION_EXTRA_COMMANDS"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#ACCESS_MEDIA_LOCATION>
pub const Manifest_permission_ACCESS_MEDIA_LOCATION : String = "android.permission.ACCESS_MEDIA_LOCATION"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#ACCESS_NETWORK_STATE>
pub const Manifest_permission_ACCESS_NETWORK_STATE : String = "android.permission.ACCESS_NETWORK_STATE"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#ACCESS_NOTIFICATION_POLICY>
pub const Manifest_permission_ACCESS_NOTIFICATION_POLICY : String = "android.permission.ACCESS_NOTIFICATION_POLICY"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#ACCESS_WIFI_STATE>
pub const Manifest_permission_ACCESS_WIFI_STATE : String = "android.permission.ACCESS_WIFI_STATE"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#ACCOUNT_MANAGER>
pub const Manifest_permission_ACCOUNT_MANAGER : String = "android.permission.ACCOUNT_MANAGER"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#ACTIVITY_RECOGNITION>
pub const Manifest_permission_ACTIVITY_RECOGNITION : String = "android.permission.ACTIVITY_RECOGNITION"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#ADD_VOICEMAIL>
pub const Manifest_permission_ADD_VOICEMAIL : String = "com.android.voicemail.permission.ADD_VOICEMAIL"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#ANSWER_PHONE_CALLS>
pub const Manifest_permission_ANSWER_PHONE_CALLS : String = "android.permission.ANSWER_PHONE_CALLS"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#BATTERY_STATS>
pub const Manifest_permission_BATTERY_STATS : String = "android.permission.BATTERY_STATS"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#BIND_ACCESSIBILITY_SERVICE>
pub const Manifest_permission_BIND_ACCESSIBILITY_SERVICE : String = "android.permission.BIND_ACCESSIBILITY_SERVICE"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#BIND_APPWIDGET>
pub const Manifest_permission_BIND_APPWIDGET : String = "android.permission.BIND_APPWIDGET"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#BIND_AUTOFILL_SERVICE>
pub const Manifest_permission_BIND_AUTOFILL_SERVICE : String = "android.permission.BIND_AUTOFILL_SERVICE"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#BIND_CALL_REDIRECTION_SERVICE>
pub const Manifest_permission_BIND_CALL_REDIRECTION_SERVICE : String = "android.permission.BIND_CALL_REDIRECTION_SERVICE"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#BIND_CARRIER_MESSAGING_CLIENT_SERVICE>
pub const Manifest_permission_BIND_CARRIER_MESSAGING_CLIENT_SERVICE : String = "android.permission.BIND_CARRIER_MESSAGING_CLIENT_SERVICE"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#BIND_CARRIER_MESSAGING_SERVICE>
pub const Manifest_permission_BIND_CARRIER_MESSAGING_SERVICE : String = "android.permission.BIND_CARRIER_MESSAGING_SERVICE"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#BIND_CARRIER_SERVICES>
pub const Manifest_permission_BIND_CARRIER_SERVICES : String = "android.permission.BIND_CARRIER_SERVICES"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#BIND_CHOOSER_TARGET_SERVICE>
pub const Manifest_permission_BIND_CHOOSER_TARGET_SERVICE : String = "android.permission.BIND_CHOOSER_TARGET_SERVICE"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#BIND_COMPANION_DEVICE_SERVICE>
pub const Manifest_permission_BIND_COMPANION_DEVICE_SERVICE : String = "android.permission.BIND_COMPANION_DEVICE_SERVICE"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#BIND_CONDITION_PROVIDER_SERVICE>
pub const Manifest_permission_BIND_CONDITION_PROVIDER_SERVICE : String = "android.permission.BIND_CONDITION_PROVIDER_SERVICE"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#BIND_CONTROLS>
pub const Manifest_permission_BIND_CONTROLS : String = "android.permission.BIND_CONTROLS"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#BIND_CREDENTIAL_PROVIDER_SERVICE>
pub const Manifest_permission_BIND_CREDENTIAL_PROVIDER_SERVICE : String = "android.permission.BIND_CREDENTIAL_PROVIDER_SERVICE"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#BIND_DEVICE_ADMIN>
pub const Manifest_permission_BIND_DEVICE_ADMIN : String = "android.permission.BIND_DEVICE_ADMIN"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#BIND_DREAM_SERVICE>
pub const Manifest_permission_BIND_DREAM_SERVICE : String = "android.permission.BIND_DREAM_SERVICE"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#BIND_INCALL_SERVICE>
pub const Manifest_permission_BIND_INCALL_SERVICE : String = "android.permission.BIND_INCALL_SERVICE"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#BIND_INPUT_METHOD>
pub const Manifest_permission_BIND_INPUT_METHOD : String = "android.permission.BIND_INPUT_METHOD"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#BIND_MIDI_DEVICE_SERVICE>
pub const Manifest_permission_BIND_MIDI_DEVICE_SERVICE : String = "android.permission.BIND_MIDI_DEVICE_SERVICE"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#BIND_NFC_SERVICE>
pub const Manifest_permission_BIND_NFC_SERVICE : String = "android.permission.BIND_NFC_SERVICE"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#BIND_NOTIFICATION_LISTENER_SERVICE>
pub const Manifest_permission_BIND_NOTIFICATION_LISTENER_SERVICE : String = "android.permission.BIND_NOTIFICATION_LISTENER_SERVICE"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#BIND_PRINT_SERVICE>
pub const Manifest_permission_BIND_PRINT_SERVICE : String = "android.permission.BIND_PRINT_SERVICE"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#BIND_QUICK_ACCESS_WALLET_SERVICE>
pub const Manifest_permission_BIND_QUICK_ACCESS_WALLET_SERVICE : String = "android.permission.BIND_QUICK_ACCESS_WALLET_SERVICE"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#BIND_QUICK_SETTINGS_TILE>
pub const Manifest_permission_BIND_QUICK_SETTINGS_TILE : String = "android.permission.BIND_QUICK_SETTINGS_TILE"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#BIND_REMOTEVIEWS>
pub const Manifest_permission_BIND_REMOTEVIEWS : String = "android.permission.BIND_REMOTEVIEWS"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#BIND_SCREENING_SERVICE>
pub const Manifest_permission_BIND_SCREENING_SERVICE : String = "android.permission.BIND_SCREENING_SERVICE"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#BIND_TELECOM_CONNECTION_SERVICE>
pub const Manifest_permission_BIND_TELECOM_CONNECTION_SERVICE : String = "android.permission.BIND_TELECOM_CONNECTION_SERVICE"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#BIND_TEXT_SERVICE>
pub const Manifest_permission_BIND_TEXT_SERVICE : String = "android.permission.BIND_TEXT_SERVICE"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#BIND_TV_INPUT>
pub const Manifest_permission_BIND_TV_INPUT : String = "android.permission.BIND_TV_INPUT"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#BIND_TV_INTERACTIVE_APP>
pub const Manifest_permission_BIND_TV_INTERACTIVE_APP : String = "android.permission.BIND_TV_INTERACTIVE_APP"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#BIND_VISUAL_VOICEMAIL_SERVICE>
pub const Manifest_permission_BIND_VISUAL_VOICEMAIL_SERVICE : String = "android.permission.BIND_VISUAL_VOICEMAIL_SERVICE"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#BIND_VOICE_INTERACTION>
pub const Manifest_permission_BIND_VOICE_INTERACTION : String = "android.permission.BIND_VOICE_INTERACTION"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#BIND_VPN_SERVICE>
pub const Manifest_permission_BIND_VPN_SERVICE : String = "android.permission.BIND_VPN_SERVICE"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#BIND_VR_LISTENER_SERVICE>
pub const Manifest_permission_BIND_VR_LISTENER_SERVICE : String = "android.permission.BIND_VR_LISTENER_SERVICE"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#BIND_WALLPAPER>
pub const Manifest_permission_BIND_WALLPAPER : String = "android.permission.BIND_WALLPAPER"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#BLUETOOTH>
pub const Manifest_permission_BLUETOOTH : String = "android.permission.BLUETOOTH"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#BLUETOOTH_ADMIN>
pub const Manifest_permission_BLUETOOTH_ADMIN : String = "android.permission.BLUETOOTH_ADMIN"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#BLUETOOTH_ADVERTISE>
pub const Manifest_permission_BLUETOOTH_ADVERTISE : String = "android.permission.BLUETOOTH_ADVERTISE"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#BLUETOOTH_CONNECT>
pub const Manifest_permission_BLUETOOTH_CONNECT : String = "android.permission.BLUETOOTH_CONNECT"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#BLUETOOTH_PRIVILEGED>
pub const Manifest_permission_BLUETOOTH_PRIVILEGED : String = "android.permission.BLUETOOTH_PRIVILEGED"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#BLUETOOTH_SCAN>
pub const Manifest_permission_BLUETOOTH_SCAN : String = "android.permission.BLUETOOTH_SCAN"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#BODY_SENSORS>
pub const Manifest_permission_BODY_SENSORS : String = "android.permission.BODY_SENSORS"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#BODY_SENSORS_BACKGROUND>
pub const Manifest_permission_BODY_SENSORS_BACKGROUND : String = "android.permission.BODY_SENSORS_BACKGROUND"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#BROADCAST_PACKAGE_REMOVED>
pub const Manifest_permission_BROADCAST_PACKAGE_REMOVED : String = "android.permission.BROADCAST_PACKAGE_REMOVED"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#BROADCAST_SMS>
pub const Manifest_permission_BROADCAST_SMS : String = "android.permission.BROADCAST_SMS"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#BROADCAST_STICKY>
pub const Manifest_permission_BROADCAST_STICKY : String = "android.permission.BROADCAST_STICKY"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#BROADCAST_WAP_PUSH>
pub const Manifest_permission_BROADCAST_WAP_PUSH : String = "android.permission.BROADCAST_WAP_PUSH"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#CALL_COMPANION_APP>
pub const Manifest_permission_CALL_COMPANION_APP : String = "android.permission.CALL_COMPANION_APP"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#CALL_PHONE>
pub const Manifest_permission_CALL_PHONE : String = "android.permission.CALL_PHONE"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#CALL_PRIVILEGED>
pub const Manifest_permission_CALL_PRIVILEGED : String = "android.permission.CALL_PRIVILEGED"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#CAMERA>
pub const Manifest_permission_CAMERA : String = "android.permission.CAMERA"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#CAPTURE_AUDIO_OUTPUT>
pub const Manifest_permission_CAPTURE_AUDIO_OUTPUT : String = "android.permission.CAPTURE_AUDIO_OUTPUT"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#CHANGE_COMPONENT_ENABLED_STATE>
pub const Manifest_permission_CHANGE_COMPONENT_ENABLED_STATE : String = "android.permission.CHANGE_COMPONENT_ENABLED_STATE"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#CHANGE_CONFIGURATION>
pub const Manifest_permission_CHANGE_CONFIGURATION : String = "android.permission.CHANGE_CONFIGURATION"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#CHANGE_NETWORK_STATE>
pub const Manifest_permission_CHANGE_NETWORK_STATE : String = "android.permission.CHANGE_NETWORK_STATE"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#CHANGE_WIFI_MULTICAST_STATE>
pub const Manifest_permission_CHANGE_WIFI_MULTICAST_STATE : String = "android.permission.CHANGE_WIFI_MULTICAST_STATE"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#CHANGE_WIFI_STATE>
pub const Manifest_permission_CHANGE_WIFI_STATE : String = "android.permission.CHANGE_WIFI_STATE"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#CLEAR_APP_CACHE>
pub const Manifest_permission_CLEAR_APP_CACHE : String = "android.permission.CLEAR_APP_CACHE"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#CONFIGURE_WIFI_DISPLAY>
pub const Manifest_permission_CONFIGURE_WIFI_DISPLAY : String = "android.permission.CONFIGURE_WIFI_DISPLAY"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#CONTROL_LOCATION_UPDATES>
pub const Manifest_permission_CONTROL_LOCATION_UPDATES : String = "android.permission.CONTROL_LOCATION_UPDATES"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#CREDENTIAL_MANAGER_QUERY_CANDIDATE_CREDENTIALS>
pub const Manifest_permission_CREDENTIAL_MANAGER_QUERY_CANDIDATE_CREDENTIALS : String = "android.permission.CREDENTIAL_MANAGER_QUERY_CANDIDATE_CREDENTIALS"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#CREDENTIAL_MANAGER_SET_ALLOWED_PROVIDERS>
pub const Manifest_permission_CREDENTIAL_MANAGER_SET_ALLOWED_PROVIDERS : String = "android.permission.CREDENTIAL_MANAGER_SET_ALLOWED_PROVIDERS"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#CREDENTIAL_MANAGER_SET_ORIGIN>
pub const Manifest_permission_CREDENTIAL_MANAGER_SET_ORIGIN : String = "android.permission.CREDENTIAL_MANAGER_SET_ORIGIN"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#DELETE_CACHE_FILES>
pub const Manifest_permission_DELETE_CACHE_FILES : String = "android.permission.DELETE_CACHE_FILES"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#DELETE_PACKAGES>
pub const Manifest_permission_DELETE_PACKAGES : String = "android.permission.DELETE_PACKAGES"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#DELIVER_COMPANION_MESSAGES>
pub const Manifest_permission_DELIVER_COMPANION_MESSAGES : String = "android.permission.DELIVER_COMPANION_MESSAGES"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#DETECT_SCREEN_CAPTURE>
pub const Manifest_permission_DETECT_SCREEN_CAPTURE : String = "android.permission.DETECT_SCREEN_CAPTURE"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#DETECT_SCREEN_RECORDING>
pub const Manifest_permission_DETECT_SCREEN_RECORDING : String = "android.permission.DETECT_SCREEN_RECORDING"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#DIAGNOSTIC>
pub const Manifest_permission_DIAGNOSTIC : String = "android.permission.DIAGNOSTIC"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#DISABLE_KEYGUARD>
pub const Manifest_permission_DISABLE_KEYGUARD : String = "android.permission.DISABLE_KEYGUARD"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#DUMP>
pub const Manifest_permission_DUMP : String = "android.permission.DUMP"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#ENFORCE_UPDATE_OWNERSHIP>
pub const Manifest_permission_ENFORCE_UPDATE_OWNERSHIP : String = "android.permission.ENFORCE_UPDATE_OWNERSHIP"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#EXECUTE_APP_ACTION>
pub const Manifest_permission_EXECUTE_APP_ACTION : String = "android.permission.EXECUTE_APP_ACTION"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#EXPAND_STATUS_BAR>
pub const Manifest_permission_EXPAND_STATUS_BAR : String = "android.permission.EXPAND_STATUS_BAR"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#FACTORY_TEST>
pub const Manifest_permission_FACTORY_TEST : String = "android.permission.FACTORY_TEST"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#FOREGROUND_SERVICE>
pub const Manifest_permission_FOREGROUND_SERVICE : String = "android.permission.FOREGROUND_SERVICE"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#FOREGROUND_SERVICE_CAMERA>
pub const Manifest_permission_FOREGROUND_SERVICE_CAMERA : String = "android.permission.FOREGROUND_SERVICE_CAMERA"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#FOREGROUND_SERVICE_CONNECTED_DEVICE>
pub const Manifest_permission_FOREGROUND_SERVICE_CONNECTED_DEVICE : String = "android.permission.FOREGROUND_SERVICE_CONNECTED_DEVICE"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#FOREGROUND_SERVICE_DATA_SYNC>
pub const Manifest_permission_FOREGROUND_SERVICE_DATA_SYNC : String = "android.permission.FOREGROUND_SERVICE_DATA_SYNC"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#FOREGROUND_SERVICE_HEALTH>
pub const Manifest_permission_FOREGROUND_SERVICE_HEALTH : String = "android.permission.FOREGROUND_SERVICE_HEALTH"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#FOREGROUND_SERVICE_LOCATION>
pub const Manifest_permission_FOREGROUND_SERVICE_LOCATION : String = "android.permission.FOREGROUND_SERVICE_LOCATION"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#FOREGROUND_SERVICE_MEDIA_PLAYBACK>
pub const Manifest_permission_FOREGROUND_SERVICE_MEDIA_PLAYBACK : String = "android.permission.FOREGROUND_SERVICE_MEDIA_PLAYBACK"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#FOREGROUND_SERVICE_MEDIA_PROCESSING>
pub const Manifest_permission_FOREGROUND_SERVICE_MEDIA_PROCESSING : String = "android.permission.FOREGROUND_SERVICE_MEDIA_PROCESSING"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#FOREGROUND_SERVICE_MEDIA_PROJECTION>
pub const Manifest_permission_FOREGROUND_SERVICE_MEDIA_PROJECTION : String = "android.permission.FOREGROUND_SERVICE_MEDIA_PROJECTION"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#FOREGROUND_SERVICE_MICROPHONE>
pub const Manifest_permission_FOREGROUND_SERVICE_MICROPHONE : String = "android.permission.FOREGROUND_SERVICE_MICROPHONE"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#FOREGROUND_SERVICE_PHONE_CALL>
pub const Manifest_permission_FOREGROUND_SERVICE_PHONE_CALL : String = "android.permission.FOREGROUND_SERVICE_PHONE_CALL"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#FOREGROUND_SERVICE_REMOTE_MESSAGING>
pub const Manifest_permission_FOREGROUND_SERVICE_REMOTE_MESSAGING : String = "android.permission.FOREGROUND_SERVICE_REMOTE_MESSAGING"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#FOREGROUND_SERVICE_SPECIAL_USE>
pub const Manifest_permission_FOREGROUND_SERVICE_SPECIAL_USE : String = "android.permission.FOREGROUND_SERVICE_SPECIAL_USE"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#FOREGROUND_SERVICE_SYSTEM_EXEMPTED>
pub const Manifest_permission_FOREGROUND_SERVICE_SYSTEM_EXEMPTED : String = "android.permission.FOREGROUND_SERVICE_SYSTEM_EXEMPTED"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#GET_ACCOUNTS>
pub const Manifest_permission_GET_ACCOUNTS : String = "android.permission.GET_ACCOUNTS"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#GET_ACCOUNTS_PRIVILEGED>
pub const Manifest_permission_GET_ACCOUNTS_PRIVILEGED : String = "android.permission.GET_ACCOUNTS_PRIVILEGED"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#GET_PACKAGE_SIZE>
pub const Manifest_permission_GET_PACKAGE_SIZE : String = "android.permission.GET_PACKAGE_SIZE"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#GET_TASKS>
pub const Manifest_permission_GET_TASKS : String = "android.permission.GET_TASKS"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#GLOBAL_SEARCH>
pub const Manifest_permission_GLOBAL_SEARCH : String = "android.permission.GLOBAL_SEARCH"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#HIDE_OVERLAY_WINDOWS>
pub const Manifest_permission_HIDE_OVERLAY_WINDOWS : String = "android.permission.HIDE_OVERLAY_WINDOWS"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#HIGH_SAMPLING_RATE_SENSORS>
pub const Manifest_permission_HIGH_SAMPLING_RATE_SENSORS : String = "android.permission.HIGH_SAMPLING_RATE_SENSORS"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#INSTALL_LOCATION_PROVIDER>
pub const Manifest_permission_INSTALL_LOCATION_PROVIDER : String = "android.permission.INSTALL_LOCATION_PROVIDER"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#INSTALL_PACKAGES>
pub const Manifest_permission_INSTALL_PACKAGES : String = "android.permission.INSTALL_PACKAGES"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#INSTALL_SHORTCUT>
pub const Manifest_permission_INSTALL_SHORTCUT : String = "com.android.launcher.permission.INSTALL_SHORTCUT"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#INSTANT_APP_FOREGROUND_SERVICE>
pub const Manifest_permission_INSTANT_APP_FOREGROUND_SERVICE : String = "android.permission.INSTANT_APP_FOREGROUND_SERVICE"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#INTERACT_ACROSS_PROFILES>
pub const Manifest_permission_INTERACT_ACROSS_PROFILES : String = "android.permission.INTERACT_ACROSS_PROFILES"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#INTERNET>
pub const Manifest_permission_INTERNET : String = "android.permission.INTERNET"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#KILL_BACKGROUND_PROCESSES>
pub const Manifest_permission_KILL_BACKGROUND_PROCESSES : String = "android.permission.KILL_BACKGROUND_PROCESSES"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#LAUNCH_CAPTURE_CONTENT_ACTIVITY_FOR_NOTE>
pub const Manifest_permission_LAUNCH_CAPTURE_CONTENT_ACTIVITY_FOR_NOTE : String = "android.permission.LAUNCH_CAPTURE_CONTENT_ACTIVITY_FOR_NOTE"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#LAUNCH_MULTI_PANE_SETTINGS_DEEP_LINK>
pub const Manifest_permission_LAUNCH_MULTI_PANE_SETTINGS_DEEP_LINK : String = "android.permission.LAUNCH_MULTI_PANE_SETTINGS_DEEP_LINK"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#LOADER_USAGE_STATS>
pub const Manifest_permission_LOADER_USAGE_STATS : String = "android.permission.LOADER_USAGE_STATS"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#LOCATION_HARDWARE>
pub const Manifest_permission_LOCATION_HARDWARE : String = "android.permission.LOCATION_HARDWARE"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#MANAGE_DEVICE_LOCK_STATE>
pub const Manifest_permission_MANAGE_DEVICE_LOCK_STATE : String = "android.permission.MANAGE_DEVICE_LOCK_STATE"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#MANAGE_DEVICE_POLICY_ACCESSIBILITY>
pub const Manifest_permission_MANAGE_DEVICE_POLICY_ACCESSIBILITY : String = "android.permission.MANAGE_DEVICE_POLICY_ACCESSIBILITY"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#MANAGE_DEVICE_POLICY_ACCOUNT_MANAGEMENT>
pub const Manifest_permission_MANAGE_DEVICE_POLICY_ACCOUNT_MANAGEMENT : String = "android.permission.MANAGE_DEVICE_POLICY_ACCOUNT_MANAGEMENT"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#MANAGE_DEVICE_POLICY_ACROSS_USERS>
pub const Manifest_permission_MANAGE_DEVICE_POLICY_ACROSS_USERS : String = "android.permission.MANAGE_DEVICE_POLICY_ACROSS_USERS"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#MANAGE_DEVICE_POLICY_ACROSS_USERS_FULL>
pub const Manifest_permission_MANAGE_DEVICE_POLICY_ACROSS_USERS_FULL : String = "android.permission.MANAGE_DEVICE_POLICY_ACROSS_USERS_FULL"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#MANAGE_DEVICE_POLICY_ACROSS_USERS_SECURITY_CRITICAL>
pub const Manifest_permission_MANAGE_DEVICE_POLICY_ACROSS_USERS_SECURITY_CRITICAL : String = "android.permission.MANAGE_DEVICE_POLICY_ACROSS_USERS_SECURITY_CRITICAL"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#MANAGE_DEVICE_POLICY_AIRPLANE_MODE>
pub const Manifest_permission_MANAGE_DEVICE_POLICY_AIRPLANE_MODE : String = "android.permission.MANAGE_DEVICE_POLICY_AIRPLANE_MODE"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#MANAGE_DEVICE_POLICY_APPS_CONTROL>
pub const Manifest_permission_MANAGE_DEVICE_POLICY_APPS_CONTROL : String = "android.permission.MANAGE_DEVICE_POLICY_APPS_CONTROL"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#MANAGE_DEVICE_POLICY_APP_RESTRICTIONS>
pub const Manifest_permission_MANAGE_DEVICE_POLICY_APP_RESTRICTIONS : String = "android.permission.MANAGE_DEVICE_POLICY_APP_RESTRICTIONS"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#MANAGE_DEVICE_POLICY_APP_USER_DATA>
pub const Manifest_permission_MANAGE_DEVICE_POLICY_APP_USER_DATA : String = "android.permission.MANAGE_DEVICE_POLICY_APP_USER_DATA"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#MANAGE_DEVICE_POLICY_ASSIST_CONTENT>
pub const Manifest_permission_MANAGE_DEVICE_POLICY_ASSIST_CONTENT : String = "android.permission.MANAGE_DEVICE_POLICY_ASSIST_CONTENT"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#MANAGE_DEVICE_POLICY_AUDIO_OUTPUT>
pub const Manifest_permission_MANAGE_DEVICE_POLICY_AUDIO_OUTPUT : String = "android.permission.MANAGE_DEVICE_POLICY_AUDIO_OUTPUT"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#MANAGE_DEVICE_POLICY_AUTOFILL>
pub const Manifest_permission_MANAGE_DEVICE_POLICY_AUTOFILL : String = "android.permission.MANAGE_DEVICE_POLICY_AUTOFILL"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#MANAGE_DEVICE_POLICY_BACKUP_SERVICE>
pub const Manifest_permission_MANAGE_DEVICE_POLICY_BACKUP_SERVICE : String = "android.permission.MANAGE_DEVICE_POLICY_BACKUP_SERVICE"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#MANAGE_DEVICE_POLICY_BLOCK_UNINSTALL>
pub const Manifest_permission_MANAGE_DEVICE_POLICY_BLOCK_UNINSTALL : String = "android.permission.MANAGE_DEVICE_POLICY_BLOCK_UNINSTALL"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#MANAGE_DEVICE_POLICY_BLUETOOTH>
pub const Manifest_permission_MANAGE_DEVICE_POLICY_BLUETOOTH : String = "android.permission.MANAGE_DEVICE_POLICY_BLUETOOTH"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#MANAGE_DEVICE_POLICY_BUGREPORT>
pub const Manifest_permission_MANAGE_DEVICE_POLICY_BUGREPORT : String = "android.permission.MANAGE_DEVICE_POLICY_BUGREPORT"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#MANAGE_DEVICE_POLICY_CALLS>
pub const Manifest_permission_MANAGE_DEVICE_POLICY_CALLS : String = "android.permission.MANAGE_DEVICE_POLICY_CALLS"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#MANAGE_DEVICE_POLICY_CAMERA>
pub const Manifest_permission_MANAGE_DEVICE_POLICY_CAMERA : String = "android.permission.MANAGE_DEVICE_POLICY_CAMERA"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#MANAGE_DEVICE_POLICY_CAMERA_TOGGLE>
pub const Manifest_permission_MANAGE_DEVICE_POLICY_CAMERA_TOGGLE : String = "android.permission.MANAGE_DEVICE_POLICY_CAMERA_TOGGLE"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#MANAGE_DEVICE_POLICY_CERTIFICATES>
pub const Manifest_permission_MANAGE_DEVICE_POLICY_CERTIFICATES : String = "android.permission.MANAGE_DEVICE_POLICY_CERTIFICATES"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#MANAGE_DEVICE_POLICY_COMMON_CRITERIA_MODE>
pub const Manifest_permission_MANAGE_DEVICE_POLICY_COMMON_CRITERIA_MODE : String = "android.permission.MANAGE_DEVICE_POLICY_COMMON_CRITERIA_MODE"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#MANAGE_DEVICE_POLICY_CONTENT_PROTECTION>
pub const Manifest_permission_MANAGE_DEVICE_POLICY_CONTENT_PROTECTION : String = "android.permission.MANAGE_DEVICE_POLICY_CONTENT_PROTECTION"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#MANAGE_DEVICE_POLICY_DEBUGGING_FEATURES>
pub const Manifest_permission_MANAGE_DEVICE_POLICY_DEBUGGING_FEATURES : String = "android.permission.MANAGE_DEVICE_POLICY_DEBUGGING_FEATURES"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#MANAGE_DEVICE_POLICY_DEFAULT_SMS>
pub const Manifest_permission_MANAGE_DEVICE_POLICY_DEFAULT_SMS : String = "android.permission.MANAGE_DEVICE_POLICY_DEFAULT_SMS"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#MANAGE_DEVICE_POLICY_DEVICE_IDENTIFIERS>
pub const Manifest_permission_MANAGE_DEVICE_POLICY_DEVICE_IDENTIFIERS : String = "android.permission.MANAGE_DEVICE_POLICY_DEVICE_IDENTIFIERS"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#MANAGE_DEVICE_POLICY_DISPLAY>
pub const Manifest_permission_MANAGE_DEVICE_POLICY_DISPLAY : String = "android.permission.MANAGE_DEVICE_POLICY_DISPLAY"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#MANAGE_DEVICE_POLICY_FACTORY_RESET>
pub const Manifest_permission_MANAGE_DEVICE_POLICY_FACTORY_RESET : String = "android.permission.MANAGE_DEVICE_POLICY_FACTORY_RESET"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#MANAGE_DEVICE_POLICY_FUN>
pub const Manifest_permission_MANAGE_DEVICE_POLICY_FUN : String = "android.permission.MANAGE_DEVICE_POLICY_FUN"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#MANAGE_DEVICE_POLICY_INPUT_METHODS>
pub const Manifest_permission_MANAGE_DEVICE_POLICY_INPUT_METHODS : String = "android.permission.MANAGE_DEVICE_POLICY_INPUT_METHODS"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#MANAGE_DEVICE_POLICY_INSTALL_UNKNOWN_SOURCES>
pub const Manifest_permission_MANAGE_DEVICE_POLICY_INSTALL_UNKNOWN_SOURCES : String = "android.permission.MANAGE_DEVICE_POLICY_INSTALL_UNKNOWN_SOURCES"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#MANAGE_DEVICE_POLICY_KEEP_UNINSTALLED_PACKAGES>
pub const Manifest_permission_MANAGE_DEVICE_POLICY_KEEP_UNINSTALLED_PACKAGES : String = "android.permission.MANAGE_DEVICE_POLICY_KEEP_UNINSTALLED_PACKAGES"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#MANAGE_DEVICE_POLICY_KEYGUARD>
pub const Manifest_permission_MANAGE_DEVICE_POLICY_KEYGUARD : String = "android.permission.MANAGE_DEVICE_POLICY_KEYGUARD"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#MANAGE_DEVICE_POLICY_LOCALE>
pub const Manifest_permission_MANAGE_DEVICE_POLICY_LOCALE : String = "android.permission.MANAGE_DEVICE_POLICY_LOCALE"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#MANAGE_DEVICE_POLICY_LOCATION>
pub const Manifest_permission_MANAGE_DEVICE_POLICY_LOCATION : String = "android.permission.MANAGE_DEVICE_POLICY_LOCATION"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#MANAGE_DEVICE_POLICY_LOCK>
pub const Manifest_permission_MANAGE_DEVICE_POLICY_LOCK : String = "android.permission.MANAGE_DEVICE_POLICY_LOCK"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#MANAGE_DEVICE_POLICY_LOCK_CREDENTIALS>
pub const Manifest_permission_MANAGE_DEVICE_POLICY_LOCK_CREDENTIALS : String = "android.permission.MANAGE_DEVICE_POLICY_LOCK_CREDENTIALS"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#MANAGE_DEVICE_POLICY_LOCK_TASK>
pub const Manifest_permission_MANAGE_DEVICE_POLICY_LOCK_TASK : String = "android.permission.MANAGE_DEVICE_POLICY_LOCK_TASK"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#MANAGE_DEVICE_POLICY_MANAGED_SUBSCRIPTIONS>
pub const Manifest_permission_MANAGE_DEVICE_POLICY_MANAGED_SUBSCRIPTIONS : String = "android.permission.MANAGE_DEVICE_POLICY_MANAGED_SUBSCRIPTIONS"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#MANAGE_DEVICE_POLICY_METERED_DATA>
pub const Manifest_permission_MANAGE_DEVICE_POLICY_METERED_DATA : String = "android.permission.MANAGE_DEVICE_POLICY_METERED_DATA"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#MANAGE_DEVICE_POLICY_MICROPHONE>
pub const Manifest_permission_MANAGE_DEVICE_POLICY_MICROPHONE : String = "android.permission.MANAGE_DEVICE_POLICY_MICROPHONE"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#MANAGE_DEVICE_POLICY_MICROPHONE_TOGGLE>
pub const Manifest_permission_MANAGE_DEVICE_POLICY_MICROPHONE_TOGGLE : String = "android.permission.MANAGE_DEVICE_POLICY_MICROPHONE_TOGGLE"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#MANAGE_DEVICE_POLICY_MOBILE_NETWORK>
pub const Manifest_permission_MANAGE_DEVICE_POLICY_MOBILE_NETWORK : String = "android.permission.MANAGE_DEVICE_POLICY_MOBILE_NETWORK"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#MANAGE_DEVICE_POLICY_MODIFY_USERS>
pub const Manifest_permission_MANAGE_DEVICE_POLICY_MODIFY_USERS : String = "android.permission.MANAGE_DEVICE_POLICY_MODIFY_USERS"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#MANAGE_DEVICE_POLICY_MTE>
pub const Manifest_permission_MANAGE_DEVICE_POLICY_MTE : String = "android.permission.MANAGE_DEVICE_POLICY_MTE"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#MANAGE_DEVICE_POLICY_NEARBY_COMMUNICATION>
pub const Manifest_permission_MANAGE_DEVICE_POLICY_NEARBY_COMMUNICATION : String = "android.permission.MANAGE_DEVICE_POLICY_NEARBY_COMMUNICATION"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#MANAGE_DEVICE_POLICY_NETWORK_LOGGING>
pub const Manifest_permission_MANAGE_DEVICE_POLICY_NETWORK_LOGGING : String = "android.permission.MANAGE_DEVICE_POLICY_NETWORK_LOGGING"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#MANAGE_DEVICE_POLICY_ORGANIZATION_IDENTITY>
pub const Manifest_permission_MANAGE_DEVICE_POLICY_ORGANIZATION_IDENTITY : String = "android.permission.MANAGE_DEVICE_POLICY_ORGANIZATION_IDENTITY"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#MANAGE_DEVICE_POLICY_OVERRIDE_APN>
pub const Manifest_permission_MANAGE_DEVICE_POLICY_OVERRIDE_APN : String = "android.permission.MANAGE_DEVICE_POLICY_OVERRIDE_APN"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#MANAGE_DEVICE_POLICY_PACKAGE_STATE>
pub const Manifest_permission_MANAGE_DEVICE_POLICY_PACKAGE_STATE : String = "android.permission.MANAGE_DEVICE_POLICY_PACKAGE_STATE"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#MANAGE_DEVICE_POLICY_PHYSICAL_MEDIA>
pub const Manifest_permission_MANAGE_DEVICE_POLICY_PHYSICAL_MEDIA : String = "android.permission.MANAGE_DEVICE_POLICY_PHYSICAL_MEDIA"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#MANAGE_DEVICE_POLICY_PRINTING>
pub const Manifest_permission_MANAGE_DEVICE_POLICY_PRINTING : String = "android.permission.MANAGE_DEVICE_POLICY_PRINTING"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#MANAGE_DEVICE_POLICY_PRIVATE_DNS>
pub const Manifest_permission_MANAGE_DEVICE_POLICY_PRIVATE_DNS : String = "android.permission.MANAGE_DEVICE_POLICY_PRIVATE_DNS"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#MANAGE_DEVICE_POLICY_PROFILES>
pub const Manifest_permission_MANAGE_DEVICE_POLICY_PROFILES : String = "android.permission.MANAGE_DEVICE_POLICY_PROFILES"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#MANAGE_DEVICE_POLICY_PROFILE_INTERACTION>
pub const Manifest_permission_MANAGE_DEVICE_POLICY_PROFILE_INTERACTION : String = "android.permission.MANAGE_DEVICE_POLICY_PROFILE_INTERACTION"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#MANAGE_DEVICE_POLICY_PROXY>
pub const Manifest_permission_MANAGE_DEVICE_POLICY_PROXY : String = "android.permission.MANAGE_DEVICE_POLICY_PROXY"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#MANAGE_DEVICE_POLICY_QUERY_SYSTEM_UPDATES>
pub const Manifest_permission_MANAGE_DEVICE_POLICY_QUERY_SYSTEM_UPDATES : String = "android.permission.MANAGE_DEVICE_POLICY_QUERY_SYSTEM_UPDATES"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#MANAGE_DEVICE_POLICY_RESET_PASSWORD>
pub const Manifest_permission_MANAGE_DEVICE_POLICY_RESET_PASSWORD : String = "android.permission.MANAGE_DEVICE_POLICY_RESET_PASSWORD"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#MANAGE_DEVICE_POLICY_RESTRICT_PRIVATE_DNS>
pub const Manifest_permission_MANAGE_DEVICE_POLICY_RESTRICT_PRIVATE_DNS : String = "android.permission.MANAGE_DEVICE_POLICY_RESTRICT_PRIVATE_DNS"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#MANAGE_DEVICE_POLICY_RUNTIME_PERMISSIONS>
pub const Manifest_permission_MANAGE_DEVICE_POLICY_RUNTIME_PERMISSIONS : String = "android.permission.MANAGE_DEVICE_POLICY_RUNTIME_PERMISSIONS"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#MANAGE_DEVICE_POLICY_RUN_IN_BACKGROUND>
pub const Manifest_permission_MANAGE_DEVICE_POLICY_RUN_IN_BACKGROUND : String = "android.permission.MANAGE_DEVICE_POLICY_RUN_IN_BACKGROUND"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#MANAGE_DEVICE_POLICY_SAFE_BOOT>
pub const Manifest_permission_MANAGE_DEVICE_POLICY_SAFE_BOOT : String = "android.permission.MANAGE_DEVICE_POLICY_SAFE_BOOT"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#MANAGE_DEVICE_POLICY_SCREEN_CAPTURE>
pub const Manifest_permission_MANAGE_DEVICE_POLICY_SCREEN_CAPTURE : String = "android.permission.MANAGE_DEVICE_POLICY_SCREEN_CAPTURE"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#MANAGE_DEVICE_POLICY_SCREEN_CONTENT>
pub const Manifest_permission_MANAGE_DEVICE_POLICY_SCREEN_CONTENT : String = "android.permission.MANAGE_DEVICE_POLICY_SCREEN_CONTENT"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#MANAGE_DEVICE_POLICY_SECURITY_LOGGING>
pub const Manifest_permission_MANAGE_DEVICE_POLICY_SECURITY_LOGGING : String = "android.permission.MANAGE_DEVICE_POLICY_SECURITY_LOGGING"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#MANAGE_DEVICE_POLICY_SETTINGS>
pub const Manifest_permission_MANAGE_DEVICE_POLICY_SETTINGS : String = "android.permission.MANAGE_DEVICE_POLICY_SETTINGS"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#MANAGE_DEVICE_POLICY_SMS>
pub const Manifest_permission_MANAGE_DEVICE_POLICY_SMS : String = "android.permission.MANAGE_DEVICE_POLICY_SMS"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#MANAGE_DEVICE_POLICY_STATUS_BAR>
pub const Manifest_permission_MANAGE_DEVICE_POLICY_STATUS_BAR : String = "android.permission.MANAGE_DEVICE_POLICY_STATUS_BAR"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#MANAGE_DEVICE_POLICY_SUPPORT_MESSAGE>
pub const Manifest_permission_MANAGE_DEVICE_POLICY_SUPPORT_MESSAGE : String = "android.permission.MANAGE_DEVICE_POLICY_SUPPORT_MESSAGE"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#MANAGE_DEVICE_POLICY_SUSPEND_PERSONAL_APPS>
pub const Manifest_permission_MANAGE_DEVICE_POLICY_SUSPEND_PERSONAL_APPS : String = "android.permission.MANAGE_DEVICE_POLICY_SUSPEND_PERSONAL_APPS"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#MANAGE_DEVICE_POLICY_SYSTEM_APPS>
pub const Manifest_permission_MANAGE_DEVICE_POLICY_SYSTEM_APPS : String = "android.permission.MANAGE_DEVICE_POLICY_SYSTEM_APPS"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#MANAGE_DEVICE_POLICY_SYSTEM_DIALOGS>
pub const Manifest_permission_MANAGE_DEVICE_POLICY_SYSTEM_DIALOGS : String = "android.permission.MANAGE_DEVICE_POLICY_SYSTEM_DIALOGS"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#MANAGE_DEVICE_POLICY_SYSTEM_UPDATES>
pub const Manifest_permission_MANAGE_DEVICE_POLICY_SYSTEM_UPDATES : String = "android.permission.MANAGE_DEVICE_POLICY_SYSTEM_UPDATES"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#MANAGE_DEVICE_POLICY_TIME>
pub const Manifest_permission_MANAGE_DEVICE_POLICY_TIME : String = "android.permission.MANAGE_DEVICE_POLICY_TIME"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#MANAGE_DEVICE_POLICY_USB_DATA_SIGNALLING>
pub const Manifest_permission_MANAGE_DEVICE_POLICY_USB_DATA_SIGNALLING : String = "android.permission.MANAGE_DEVICE_POLICY_USB_DATA_SIGNALLING"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#MANAGE_DEVICE_POLICY_USB_FILE_TRANSFER>
pub const Manifest_permission_MANAGE_DEVICE_POLICY_USB_FILE_TRANSFER : String = "android.permission.MANAGE_DEVICE_POLICY_USB_FILE_TRANSFER"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#MANAGE_DEVICE_POLICY_USERS>
pub const Manifest_permission_MANAGE_DEVICE_POLICY_USERS : String = "android.permission.MANAGE_DEVICE_POLICY_USERS"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#MANAGE_DEVICE_POLICY_VPN>
pub const Manifest_permission_MANAGE_DEVICE_POLICY_VPN : String = "android.permission.MANAGE_DEVICE_POLICY_VPN"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#MANAGE_DEVICE_POLICY_WALLPAPER>
pub const Manifest_permission_MANAGE_DEVICE_POLICY_WALLPAPER : String = "android.permission.MANAGE_DEVICE_POLICY_WALLPAPER"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#MANAGE_DEVICE_POLICY_WIFI>
pub const Manifest_permission_MANAGE_DEVICE_POLICY_WIFI : String = "android.permission.MANAGE_DEVICE_POLICY_WIFI"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#MANAGE_DEVICE_POLICY_WINDOWS>
pub const Manifest_permission_MANAGE_DEVICE_POLICY_WINDOWS : String = "android.permission.MANAGE_DEVICE_POLICY_WINDOWS"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#MANAGE_DEVICE_POLICY_WIPE_DATA>
pub const Manifest_permission_MANAGE_DEVICE_POLICY_WIPE_DATA : String = "android.permission.MANAGE_DEVICE_POLICY_WIPE_DATA"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#MANAGE_DOCUMENTS>
pub const Manifest_permission_MANAGE_DOCUMENTS : String = "android.permission.MANAGE_DOCUMENTS"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#MANAGE_EXTERNAL_STORAGE>
pub const Manifest_permission_MANAGE_EXTERNAL_STORAGE : String = "android.permission.MANAGE_EXTERNAL_STORAGE"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#MANAGE_MEDIA>
pub const Manifest_permission_MANAGE_MEDIA : String = "android.permission.MANAGE_MEDIA"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#MANAGE_ONGOING_CALLS>
pub const Manifest_permission_MANAGE_ONGOING_CALLS : String = "android.permission.MANAGE_ONGOING_CALLS"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#MANAGE_OWN_CALLS>
pub const Manifest_permission_MANAGE_OWN_CALLS : String = "android.permission.MANAGE_OWN_CALLS"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#MANAGE_WIFI_INTERFACES>
pub const Manifest_permission_MANAGE_WIFI_INTERFACES : String = "android.permission.MANAGE_WIFI_INTERFACES"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#MANAGE_WIFI_NETWORK_SELECTION>
pub const Manifest_permission_MANAGE_WIFI_NETWORK_SELECTION : String = "android.permission.MANAGE_WIFI_NETWORK_SELECTION"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#MASTER_CLEAR>
pub const Manifest_permission_MASTER_CLEAR : String = "android.permission.MASTER_CLEAR"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#MEDIA_CONTENT_CONTROL>
pub const Manifest_permission_MEDIA_CONTENT_CONTROL : String = "android.permission.MEDIA_CONTENT_CONTROL"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#MEDIA_ROUTING_CONTROL>
pub const Manifest_permission_MEDIA_ROUTING_CONTROL : String = "android.permission.MEDIA_ROUTING_CONTROL"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#MODIFY_AUDIO_SETTINGS>
pub const Manifest_permission_MODIFY_AUDIO_SETTINGS : String = "android.permission.MODIFY_AUDIO_SETTINGS"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#MODIFY_PHONE_STATE>
pub const Manifest_permission_MODIFY_PHONE_STATE : String = "android.permission.MODIFY_PHONE_STATE"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#MOUNT_FORMAT_FILESYSTEMS>
pub const Manifest_permission_MOUNT_FORMAT_FILESYSTEMS : String = "android.permission.MOUNT_FORMAT_FILESYSTEMS"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#MOUNT_UNMOUNT_FILESYSTEMS>
pub const Manifest_permission_MOUNT_UNMOUNT_FILESYSTEMS : String = "android.permission.MOUNT_UNMOUNT_FILESYSTEMS"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#NEARBY_WIFI_DEVICES>
pub const Manifest_permission_NEARBY_WIFI_DEVICES : String = "android.permission.NEARBY_WIFI_DEVICES"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#NFC>
pub const Manifest_permission_NFC : String = "android.permission.NFC"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#NFC_PREFERRED_PAYMENT_INFO>
pub const Manifest_permission_NFC_PREFERRED_PAYMENT_INFO : String = "android.permission.NFC_PREFERRED_PAYMENT_INFO"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#NFC_TRANSACTION_EVENT>
pub const Manifest_permission_NFC_TRANSACTION_EVENT : String = "android.permission.NFC_TRANSACTION_EVENT"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#OVERRIDE_WIFI_CONFIG>
pub const Manifest_permission_OVERRIDE_WIFI_CONFIG : String = "android.permission.OVERRIDE_WIFI_CONFIG"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#PACKAGE_USAGE_STATS>
pub const Manifest_permission_PACKAGE_USAGE_STATS : String = "android.permission.PACKAGE_USAGE_STATS"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#PERSISTENT_ACTIVITY>
pub const Manifest_permission_PERSISTENT_ACTIVITY : String = "android.permission.PERSISTENT_ACTIVITY"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#POST_NOTIFICATIONS>
pub const Manifest_permission_POST_NOTIFICATIONS : String = "android.permission.POST_NOTIFICATIONS"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#PROCESS_OUTGOING_CALLS>
pub const Manifest_permission_PROCESS_OUTGOING_CALLS : String = "android.permission.PROCESS_OUTGOING_CALLS"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#PROVIDE_OWN_AUTOFILL_SUGGESTIONS>
pub const Manifest_permission_PROVIDE_OWN_AUTOFILL_SUGGESTIONS : String = "android.permission.PROVIDE_OWN_AUTOFILL_SUGGESTIONS"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#PROVIDE_REMOTE_CREDENTIALS>
pub const Manifest_permission_PROVIDE_REMOTE_CREDENTIALS : String = "android.permission.PROVIDE_REMOTE_CREDENTIALS"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#QUERY_ALL_PACKAGES>
pub const Manifest_permission_QUERY_ALL_PACKAGES : String = "android.permission.QUERY_ALL_PACKAGES"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#READ_ASSISTANT_APP_SEARCH_DATA>
pub const Manifest_permission_READ_ASSISTANT_APP_SEARCH_DATA : String = "android.permission.READ_ASSISTANT_APP_SEARCH_DATA"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#READ_BASIC_PHONE_STATE>
pub const Manifest_permission_READ_BASIC_PHONE_STATE : String = "android.permission.READ_BASIC_PHONE_STATE"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#READ_CALENDAR>
pub const Manifest_permission_READ_CALENDAR : String = "android.permission.READ_CALENDAR"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#READ_CALL_LOG>
pub const Manifest_permission_READ_CALL_LOG : String = "android.permission.READ_CALL_LOG"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#READ_CONTACTS>
pub const Manifest_permission_READ_CONTACTS : String = "android.permission.READ_CONTACTS"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#READ_DROPBOX_DATA>
pub const Manifest_permission_READ_DROPBOX_DATA : String = "android.permission.READ_DROPBOX_DATA"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#READ_EXTERNAL_STORAGE>
pub const Manifest_permission_READ_EXTERNAL_STORAGE : String = "android.permission.READ_EXTERNAL_STORAGE"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#READ_HOME_APP_SEARCH_DATA>
pub const Manifest_permission_READ_HOME_APP_SEARCH_DATA : String = "android.permission.READ_HOME_APP_SEARCH_DATA"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#READ_INPUT_STATE>
pub const Manifest_permission_READ_INPUT_STATE : String = "android.permission.READ_INPUT_STATE"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#READ_LOGS>
pub const Manifest_permission_READ_LOGS : String = "android.permission.READ_LOGS"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#READ_MEDIA_AUDIO>
pub const Manifest_permission_READ_MEDIA_AUDIO : String = "android.permission.READ_MEDIA_AUDIO"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#READ_MEDIA_IMAGES>
pub const Manifest_permission_READ_MEDIA_IMAGES : String = "android.permission.READ_MEDIA_IMAGES"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#READ_MEDIA_VIDEO>
pub const Manifest_permission_READ_MEDIA_VIDEO : String = "android.permission.READ_MEDIA_VIDEO"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#READ_MEDIA_VISUAL_USER_SELECTED>
pub const Manifest_permission_READ_MEDIA_VISUAL_USER_SELECTED : String = "android.permission.READ_MEDIA_VISUAL_USER_SELECTED"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#READ_NEARBY_STREAMING_POLICY>
pub const Manifest_permission_READ_NEARBY_STREAMING_POLICY : String = "android.permission.READ_NEARBY_STREAMING_POLICY"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#READ_PHONE_NUMBERS>
pub const Manifest_permission_READ_PHONE_NUMBERS : String = "android.permission.READ_PHONE_NUMBERS"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#READ_PHONE_STATE>
pub const Manifest_permission_READ_PHONE_STATE : String = "android.permission.READ_PHONE_STATE"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#READ_PRECISE_PHONE_STATE>
pub const Manifest_permission_READ_PRECISE_PHONE_STATE : String = "android.permission.READ_PRECISE_PHONE_STATE"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#READ_SMS>
pub const Manifest_permission_READ_SMS : String = "android.permission.READ_SMS"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#READ_SYNC_SETTINGS>
pub const Manifest_permission_READ_SYNC_SETTINGS : String = "android.permission.READ_SYNC_SETTINGS"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#READ_SYNC_STATS>
pub const Manifest_permission_READ_SYNC_STATS : String = "android.permission.READ_SYNC_STATS"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#READ_VOICEMAIL>
pub const Manifest_permission_READ_VOICEMAIL : String = "com.android.voicemail.permission.READ_VOICEMAIL"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#REBOOT>
pub const Manifest_permission_REBOOT : String = "android.permission.REBOOT"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#RECEIVE_BOOT_COMPLETED>
pub const Manifest_permission_RECEIVE_BOOT_COMPLETED : String = "android.permission.RECEIVE_BOOT_COMPLETED"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#RECEIVE_MMS>
pub const Manifest_permission_RECEIVE_MMS : String = "android.permission.RECEIVE_MMS"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#RECEIVE_SMS>
pub const Manifest_permission_RECEIVE_SMS : String = "android.permission.RECEIVE_SMS"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#RECEIVE_WAP_PUSH>
pub const Manifest_permission_RECEIVE_WAP_PUSH : String = "android.permission.RECEIVE_WAP_PUSH"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#RECORD_AUDIO>
pub const Manifest_permission_RECORD_AUDIO : String = "android.permission.RECORD_AUDIO"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#REORDER_TASKS>
pub const Manifest_permission_REORDER_TASKS : String = "android.permission.REORDER_TASKS"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#REQUEST_COMPANION_PROFILE_APP_STREAMING>
pub const Manifest_permission_REQUEST_COMPANION_PROFILE_APP_STREAMING : String = "android.permission.REQUEST_COMPANION_PROFILE_APP_STREAMING"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#REQUEST_COMPANION_PROFILE_AUTOMOTIVE_PROJECTION>
pub const Manifest_permission_REQUEST_COMPANION_PROFILE_AUTOMOTIVE_PROJECTION : String = "android.permission.REQUEST_COMPANION_PROFILE_AUTOMOTIVE_PROJECTION"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#REQUEST_COMPANION_PROFILE_COMPUTER>
pub const Manifest_permission_REQUEST_COMPANION_PROFILE_COMPUTER : String = "android.permission.REQUEST_COMPANION_PROFILE_COMPUTER"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#REQUEST_COMPANION_PROFILE_GLASSES>
pub const Manifest_permission_REQUEST_COMPANION_PROFILE_GLASSES : String = "android.permission.REQUEST_COMPANION_PROFILE_GLASSES"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#REQUEST_COMPANION_PROFILE_NEARBY_DEVICE_STREAMING>
pub const Manifest_permission_REQUEST_COMPANION_PROFILE_NEARBY_DEVICE_STREAMING : String = "android.permission.REQUEST_COMPANION_PROFILE_NEARBY_DEVICE_STREAMING"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#REQUEST_COMPANION_PROFILE_WATCH>
pub const Manifest_permission_REQUEST_COMPANION_PROFILE_WATCH : String = "android.permission.REQUEST_COMPANION_PROFILE_WATCH"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#REQUEST_COMPANION_RUN_IN_BACKGROUND>
pub const Manifest_permission_REQUEST_COMPANION_RUN_IN_BACKGROUND : String = "android.permission.REQUEST_COMPANION_RUN_IN_BACKGROUND"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#REQUEST_COMPANION_SELF_MANAGED>
pub const Manifest_permission_REQUEST_COMPANION_SELF_MANAGED : String = "android.permission.REQUEST_COMPANION_SELF_MANAGED"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#REQUEST_COMPANION_START_FOREGROUND_SERVICES_FROM_BACKGROUND>
pub const Manifest_permission_REQUEST_COMPANION_START_FOREGROUND_SERVICES_FROM_BACKGROUND : String = "android.permission.REQUEST_COMPANION_START_FOREGROUND_SERVICES_FROM_BACKGROUND"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#REQUEST_COMPANION_USE_DATA_IN_BACKGROUND>
pub const Manifest_permission_REQUEST_COMPANION_USE_DATA_IN_BACKGROUND : String = "android.permission.REQUEST_COMPANION_USE_DATA_IN_BACKGROUND"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#REQUEST_DELETE_PACKAGES>
pub const Manifest_permission_REQUEST_DELETE_PACKAGES : String = "android.permission.REQUEST_DELETE_PACKAGES"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#REQUEST_IGNORE_BATTERY_OPTIMIZATIONS>
pub const Manifest_permission_REQUEST_IGNORE_BATTERY_OPTIMIZATIONS : String = "android.permission.REQUEST_IGNORE_BATTERY_OPTIMIZATIONS"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#REQUEST_INSTALL_PACKAGES>
pub const Manifest_permission_REQUEST_INSTALL_PACKAGES : String = "android.permission.REQUEST_INSTALL_PACKAGES"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#REQUEST_OBSERVE_COMPANION_DEVICE_PRESENCE>
pub const Manifest_permission_REQUEST_OBSERVE_COMPANION_DEVICE_PRESENCE : String = "android.permission.REQUEST_OBSERVE_COMPANION_DEVICE_PRESENCE"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#REQUEST_PASSWORD_COMPLEXITY>
pub const Manifest_permission_REQUEST_PASSWORD_COMPLEXITY : String = "android.permission.REQUEST_PASSWORD_COMPLEXITY"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#RESTART_PACKAGES>
pub const Manifest_permission_RESTART_PACKAGES : String = "android.permission.RESTART_PACKAGES"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#RUN_USER_INITIATED_JOBS>
pub const Manifest_permission_RUN_USER_INITIATED_JOBS : String = "android.permission.RUN_USER_INITIATED_JOBS"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#SCHEDULE_EXACT_ALARM>
pub const Manifest_permission_SCHEDULE_EXACT_ALARM : String = "android.permission.SCHEDULE_EXACT_ALARM"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#SEND_RESPOND_VIA_MESSAGE>
pub const Manifest_permission_SEND_RESPOND_VIA_MESSAGE : String = "android.permission.SEND_RESPOND_VIA_MESSAGE"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#SEND_SMS>
pub const Manifest_permission_SEND_SMS : String = "android.permission.SEND_SMS"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#SET_ALARM>
pub const Manifest_permission_SET_ALARM : String = "com.android.alarm.permission.SET_ALARM"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#SET_ALWAYS_FINISH>
pub const Manifest_permission_SET_ALWAYS_FINISH : String = "android.permission.SET_ALWAYS_FINISH"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#SET_ANIMATION_SCALE>
pub const Manifest_permission_SET_ANIMATION_SCALE : String = "android.permission.SET_ANIMATION_SCALE"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#SET_BIOMETRIC_DIALOG_ADVANCED>
pub const Manifest_permission_SET_BIOMETRIC_DIALOG_ADVANCED : String = "android.permission.SET_BIOMETRIC_DIALOG_ADVANCED"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#SET_DEBUG_APP>
pub const Manifest_permission_SET_DEBUG_APP : String = "android.permission.SET_DEBUG_APP"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#SET_PREFERRED_APPLICATIONS>
pub const Manifest_permission_SET_PREFERRED_APPLICATIONS : String = "android.permission.SET_PREFERRED_APPLICATIONS"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#SET_PROCESS_LIMIT>
pub const Manifest_permission_SET_PROCESS_LIMIT : String = "android.permission.SET_PROCESS_LIMIT"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#SET_TIME>
pub const Manifest_permission_SET_TIME : String = "android.permission.SET_TIME"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#SET_TIME_ZONE>
pub const Manifest_permission_SET_TIME_ZONE : String = "android.permission.SET_TIME_ZONE"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#SET_WALLPAPER>
pub const Manifest_permission_SET_WALLPAPER : String = "android.permission.SET_WALLPAPER"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#SET_WALLPAPER_HINTS>
pub const Manifest_permission_SET_WALLPAPER_HINTS : String = "android.permission.SET_WALLPAPER_HINTS"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#SIGNAL_PERSISTENT_PROCESSES>
pub const Manifest_permission_SIGNAL_PERSISTENT_PROCESSES : String = "android.permission.SIGNAL_PERSISTENT_PROCESSES"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#SMS_FINANCIAL_TRANSACTIONS>
pub const Manifest_permission_SMS_FINANCIAL_TRANSACTIONS : String = "android.permission.SMS_FINANCIAL_TRANSACTIONS"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#START_FOREGROUND_SERVICES_FROM_BACKGROUND>
pub const Manifest_permission_START_FOREGROUND_SERVICES_FROM_BACKGROUND : String = "android.permission.START_FOREGROUND_SERVICES_FROM_BACKGROUND"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#START_VIEW_APP_FEATURES>
pub const Manifest_permission_START_VIEW_APP_FEATURES : String = "android.permission.START_VIEW_APP_FEATURES"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#START_VIEW_PERMISSION_USAGE>
pub const Manifest_permission_START_VIEW_PERMISSION_USAGE : String = "android.permission.START_VIEW_PERMISSION_USAGE"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#STATUS_BAR>
pub const Manifest_permission_STATUS_BAR : String = "android.permission.STATUS_BAR"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#SUBSCRIBE_TO_KEYGUARD_LOCKED_STATE>
pub const Manifest_permission_SUBSCRIBE_TO_KEYGUARD_LOCKED_STATE : String = "android.permission.SUBSCRIBE_TO_KEYGUARD_LOCKED_STATE"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#SYSTEM_ALERT_WINDOW>
pub const Manifest_permission_SYSTEM_ALERT_WINDOW : String = "android.permission.SYSTEM_ALERT_WINDOW"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#TRANSMIT_IR>
pub const Manifest_permission_TRANSMIT_IR : String = "android.permission.TRANSMIT_IR"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#TURN_SCREEN_ON>
pub const Manifest_permission_TURN_SCREEN_ON : String = "android.permission.TURN_SCREEN_ON"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#UNINSTALL_SHORTCUT>
pub const Manifest_permission_UNINSTALL_SHORTCUT : String = "com.android.launcher.permission.UNINSTALL_SHORTCUT"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#UPDATE_DEVICE_STATS>
pub const Manifest_permission_UPDATE_DEVICE_STATS : String = "android.permission.UPDATE_DEVICE_STATS"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#UPDATE_PACKAGES_WITHOUT_USER_ACTION>
pub const Manifest_permission_UPDATE_PACKAGES_WITHOUT_USER_ACTION : String = "android.permission.UPDATE_PACKAGES_WITHOUT_USER_ACTION"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#USE_BIOMETRIC>
pub const Manifest_permission_USE_BIOMETRIC : String = "android.permission.USE_BIOMETRIC"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#USE_EXACT_ALARM>
pub const Manifest_permission_USE_EXACT_ALARM : String = "android.permission.USE_EXACT_ALARM"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#USE_FINGERPRINT>
pub const Manifest_permission_USE_FINGERPRINT : String = "android.permission.USE_FINGERPRINT"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#USE_FULL_SCREEN_INTENT>
pub const Manifest_permission_USE_FULL_SCREEN_INTENT : String = "android.permission.USE_FULL_SCREEN_INTENT"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#USE_ICC_AUTH_WITH_DEVICE_IDENTIFIER>
pub const Manifest_permission_USE_ICC_AUTH_WITH_DEVICE_IDENTIFIER : String = "android.permission.USE_ICC_AUTH_WITH_DEVICE_IDENTIFIER"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#USE_SIP>
pub const Manifest_permission_USE_SIP : String = "android.permission.USE_SIP"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#UWB_RANGING>
pub const Manifest_permission_UWB_RANGING : String = "android.permission.UWB_RANGING"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#VIBRATE>
pub const Manifest_permission_VIBRATE : String = "android.permission.VIBRATE"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#WAKE_LOCK>
pub const Manifest_permission_WAKE_LOCK : String = "android.permission.WAKE_LOCK"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#WRITE_APN_SETTINGS>
pub const Manifest_permission_WRITE_APN_SETTINGS : String = "android.permission.WRITE_APN_SETTINGS"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#WRITE_CALENDAR>
pub const Manifest_permission_WRITE_CALENDAR : String = "android.permission.WRITE_CALENDAR"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#WRITE_CALL_LOG>
pub const Manifest_permission_WRITE_CALL_LOG : String = "android.permission.WRITE_CALL_LOG"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#WRITE_CONTACTS>
pub const Manifest_permission_WRITE_CONTACTS : String = "android.permission.WRITE_CONTACTS"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#WRITE_EXTERNAL_STORAGE>
pub const Manifest_permission_WRITE_EXTERNAL_STORAGE : String = "android.permission.WRITE_EXTERNAL_STORAGE"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#WRITE_GSERVICES>
pub const Manifest_permission_WRITE_GSERVICES : String = "android.permission.WRITE_GSERVICES"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#WRITE_SECURE_SETTINGS>
pub const Manifest_permission_WRITE_SECURE_SETTINGS : String = "android.permission.WRITE_SECURE_SETTINGS"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#WRITE_SETTINGS>
pub const Manifest_permission_WRITE_SETTINGS : String = "android.permission.WRITE_SETTINGS"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#WRITE_SYNC_SETTINGS>
pub const Manifest_permission_WRITE_SYNC_SETTINGS : String = "android.permission.WRITE_SYNC_SETTINGS"

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#WRITE_VOICEMAIL>
pub const Manifest_permission_WRITE_VOICEMAIL : String = "com.android.voicemail.permission.WRITE_VOICEMAIL"

///|
let m_manifest_permission__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/Manifest$permission", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/Manifest.permission#permission()>
pub fn Manifest_permission::new() -> Manifest_permission {
  let made = m_manifest_permission__new.invoke_new_0()
  match made {
    Some(obj) => Manifest_permission::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Manifest_permission::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] Manifest_permission::cast(
  obj : T,
) -> Manifest_permission? {
  @JniRuntime.cast(obj.as_jobject())
}
