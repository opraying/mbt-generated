///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager>
/// java: android.content.pm.PackageManager
pub struct PackageManager(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PackageManager with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PackageManager with fn from_jobject(obj) {
  PackageManager(obj)
}

///|
pub impl @JniRuntime.JavaObject for PackageManager with fn static_class_name() {
  Some(b"android/content/pm/PackageManager")
}

///|
pub impl Eq for PackageManager with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PackageManager with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PackageManager with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PackageManager with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PackageManager with Eq::{equal, not_equal}

///|
pub extend PackageManager with Hash::{hash_combine, hash}

///|
pub extend PackageManager with Show::{output, to_string}

///|
pub impl @debug.Debug for PackageManager with fn to_repr(self) {
  @debug.Repr::opaque_(
    "PackageManager",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PackageManager with @debug.Debug::{to_repr}

///|
pub(open) trait IsPackageManager {
  fn as_package_manager(Self) -> PackageManager
}

///|
pub impl IsPackageManager for PackageManager with fn as_package_manager(self) {
  self
}

///|
pub extend PackageManager with IsPackageManager::{as_package_manager}

///|
pub impl @JavaLang.IsObject for PackageManager with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PackageManager with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#CERT_INPUT_RAW_X509>
pub const PackageManager_CERT_INPUT_RAW_X509 : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#CERT_INPUT_SHA256>
pub const PackageManager_CERT_INPUT_SHA256 : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#COMPONENT_ENABLED_STATE_DEFAULT>
pub const PackageManager_COMPONENT_ENABLED_STATE_DEFAULT : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#COMPONENT_ENABLED_STATE_DISABLED>
pub const PackageManager_COMPONENT_ENABLED_STATE_DISABLED : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#COMPONENT_ENABLED_STATE_DISABLED_UNTIL_USED>
pub const PackageManager_COMPONENT_ENABLED_STATE_DISABLED_UNTIL_USED : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#COMPONENT_ENABLED_STATE_DISABLED_USER>
pub const PackageManager_COMPONENT_ENABLED_STATE_DISABLED_USER : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#COMPONENT_ENABLED_STATE_ENABLED>
pub const PackageManager_COMPONENT_ENABLED_STATE_ENABLED : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#DELETE_ARCHIVE>
pub const PackageManager_DELETE_ARCHIVE : Int32 = 16

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#DONT_KILL_APP>
pub const PackageManager_DONT_KILL_APP : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#EXTRA_VERIFICATION_ID>
pub const PackageManager_EXTRA_VERIFICATION_ID : String = "android.content.pm.extra.VERIFICATION_ID"

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#EXTRA_VERIFICATION_RESULT>
pub const PackageManager_EXTRA_VERIFICATION_RESULT : String = "android.content.pm.extra.VERIFICATION_RESULT"

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#FEATURE_ACTIVITIES_ON_SECONDARY_DISPLAYS>
pub const PackageManager_FEATURE_ACTIVITIES_ON_SECONDARY_DISPLAYS : String = "android.software.activities_on_secondary_displays"

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#FEATURE_APP_WIDGETS>
pub const PackageManager_FEATURE_APP_WIDGETS : String = "android.software.app_widgets"

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#FEATURE_AUDIO_LOW_LATENCY>
pub const PackageManager_FEATURE_AUDIO_LOW_LATENCY : String = "android.hardware.audio.low_latency"

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#FEATURE_AUDIO_OUTPUT>
pub const PackageManager_FEATURE_AUDIO_OUTPUT : String = "android.hardware.audio.output"

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#FEATURE_AUDIO_PRO>
pub const PackageManager_FEATURE_AUDIO_PRO : String = "android.hardware.audio.pro"

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#FEATURE_AUTOFILL>
pub const PackageManager_FEATURE_AUTOFILL : String = "android.software.autofill"

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#FEATURE_AUTOMOTIVE>
pub const PackageManager_FEATURE_AUTOMOTIVE : String = "android.hardware.type.automotive"

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#FEATURE_BACKUP>
pub const PackageManager_FEATURE_BACKUP : String = "android.software.backup"

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#FEATURE_BLUETOOTH>
pub const PackageManager_FEATURE_BLUETOOTH : String = "android.hardware.bluetooth"

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#FEATURE_BLUETOOTH_LE>
pub const PackageManager_FEATURE_BLUETOOTH_LE : String = "android.hardware.bluetooth_le"

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#FEATURE_CAMERA>
pub const PackageManager_FEATURE_CAMERA : String = "android.hardware.camera"

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#FEATURE_CAMERA_ANY>
pub const PackageManager_FEATURE_CAMERA_ANY : String = "android.hardware.camera.any"

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#FEATURE_CAMERA_AR>
pub const PackageManager_FEATURE_CAMERA_AR : String = "android.hardware.camera.ar"

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#FEATURE_CAMERA_AUTOFOCUS>
pub const PackageManager_FEATURE_CAMERA_AUTOFOCUS : String = "android.hardware.camera.autofocus"

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#FEATURE_CAMERA_CAPABILITY_MANUAL_POST_PROCESSING>
pub const PackageManager_FEATURE_CAMERA_CAPABILITY_MANUAL_POST_PROCESSING : String = "android.hardware.camera.capability.manual_post_processing"

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#FEATURE_CAMERA_CAPABILITY_MANUAL_SENSOR>
pub const PackageManager_FEATURE_CAMERA_CAPABILITY_MANUAL_SENSOR : String = "android.hardware.camera.capability.manual_sensor"

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#FEATURE_CAMERA_CAPABILITY_RAW>
pub const PackageManager_FEATURE_CAMERA_CAPABILITY_RAW : String = "android.hardware.camera.capability.raw"

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#FEATURE_CAMERA_CONCURRENT>
pub const PackageManager_FEATURE_CAMERA_CONCURRENT : String = "android.hardware.camera.concurrent"

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#FEATURE_CAMERA_EXTERNAL>
pub const PackageManager_FEATURE_CAMERA_EXTERNAL : String = "android.hardware.camera.external"

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#FEATURE_CAMERA_FLASH>
pub const PackageManager_FEATURE_CAMERA_FLASH : String = "android.hardware.camera.flash"

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#FEATURE_CAMERA_FRONT>
pub const PackageManager_FEATURE_CAMERA_FRONT : String = "android.hardware.camera.front"

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#FEATURE_CAMERA_LEVEL_FULL>
pub const PackageManager_FEATURE_CAMERA_LEVEL_FULL : String = "android.hardware.camera.level.full"

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#FEATURE_CANT_SAVE_STATE>
pub const PackageManager_FEATURE_CANT_SAVE_STATE : String = "android.software.cant_save_state"

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#FEATURE_COMPANION_DEVICE_SETUP>
pub const PackageManager_FEATURE_COMPANION_DEVICE_SETUP : String = "android.software.companion_device_setup"

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#FEATURE_CONNECTION_SERVICE>
pub const PackageManager_FEATURE_CONNECTION_SERVICE : String = "android.software.connectionservice"

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#FEATURE_CONSUMER_IR>
pub const PackageManager_FEATURE_CONSUMER_IR : String = "android.hardware.consumerir"

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#FEATURE_CONTROLS>
pub const PackageManager_FEATURE_CONTROLS : String = "android.software.controls"

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#FEATURE_CREDENTIALS>
pub const PackageManager_FEATURE_CREDENTIALS : String = "android.software.credentials"

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#FEATURE_DEVICE_ADMIN>
pub const PackageManager_FEATURE_DEVICE_ADMIN : String = "android.software.device_admin"

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#FEATURE_DEVICE_LOCK>
pub const PackageManager_FEATURE_DEVICE_LOCK : String = "android.software.device_lock"

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#FEATURE_EMBEDDED>
pub const PackageManager_FEATURE_EMBEDDED : String = "android.hardware.type.embedded"

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#FEATURE_ETHERNET>
pub const PackageManager_FEATURE_ETHERNET : String = "android.hardware.ethernet"

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#FEATURE_EXPANDED_PICTURE_IN_PICTURE>
pub const PackageManager_FEATURE_EXPANDED_PICTURE_IN_PICTURE : String = "android.software.expanded_picture_in_picture"

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#FEATURE_FACE>
pub const PackageManager_FEATURE_FACE : String = "android.hardware.biometrics.face"

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#FEATURE_FAKETOUCH>
pub const PackageManager_FEATURE_FAKETOUCH : String = "android.hardware.faketouch"

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#FEATURE_FAKETOUCH_MULTITOUCH_DISTINCT>
pub const PackageManager_FEATURE_FAKETOUCH_MULTITOUCH_DISTINCT : String = "android.hardware.faketouch.multitouch.distinct"

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#FEATURE_FAKETOUCH_MULTITOUCH_JAZZHAND>
pub const PackageManager_FEATURE_FAKETOUCH_MULTITOUCH_JAZZHAND : String = "android.hardware.faketouch.multitouch.jazzhand"

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#FEATURE_FINGERPRINT>
pub const PackageManager_FEATURE_FINGERPRINT : String = "android.hardware.fingerprint"

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#FEATURE_FREEFORM_WINDOW_MANAGEMENT>
pub const PackageManager_FEATURE_FREEFORM_WINDOW_MANAGEMENT : String = "android.software.freeform_window_management"

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#FEATURE_GAMEPAD>
pub const PackageManager_FEATURE_GAMEPAD : String = "android.hardware.gamepad"

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#FEATURE_HARDWARE_KEYSTORE>
pub const PackageManager_FEATURE_HARDWARE_KEYSTORE : String = "android.hardware.hardware_keystore"

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#FEATURE_HIFI_SENSORS>
pub const PackageManager_FEATURE_HIFI_SENSORS : String = "android.hardware.sensor.hifi_sensors"

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#FEATURE_HOME_SCREEN>
pub const PackageManager_FEATURE_HOME_SCREEN : String = "android.software.home_screen"

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#FEATURE_IDENTITY_CREDENTIAL_HARDWARE>
pub const PackageManager_FEATURE_IDENTITY_CREDENTIAL_HARDWARE : String = "android.hardware.identity_credential"

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#FEATURE_IDENTITY_CREDENTIAL_HARDWARE_DIRECT_ACCESS>
pub const PackageManager_FEATURE_IDENTITY_CREDENTIAL_HARDWARE_DIRECT_ACCESS : String = "android.hardware.identity_credential_direct_access"

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#FEATURE_INPUT_METHODS>
pub const PackageManager_FEATURE_INPUT_METHODS : String = "android.software.input_methods"

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#FEATURE_IPSEC_TUNNELS>
pub const PackageManager_FEATURE_IPSEC_TUNNELS : String = "android.software.ipsec_tunnels"

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#FEATURE_IPSEC_TUNNEL_MIGRATION>
pub const PackageManager_FEATURE_IPSEC_TUNNEL_MIGRATION : String = "android.software.ipsec_tunnel_migration"

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#FEATURE_IRIS>
pub const PackageManager_FEATURE_IRIS : String = "android.hardware.biometrics.iris"

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#FEATURE_KEYSTORE_APP_ATTEST_KEY>
pub const PackageManager_FEATURE_KEYSTORE_APP_ATTEST_KEY : String = "android.hardware.keystore.app_attest_key"

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#FEATURE_KEYSTORE_LIMITED_USE_KEY>
pub const PackageManager_FEATURE_KEYSTORE_LIMITED_USE_KEY : String = "android.hardware.keystore.limited_use_key"

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#FEATURE_KEYSTORE_SINGLE_USE_KEY>
pub const PackageManager_FEATURE_KEYSTORE_SINGLE_USE_KEY : String = "android.hardware.keystore.single_use_key"

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#FEATURE_LEANBACK>
pub const PackageManager_FEATURE_LEANBACK : String = "android.software.leanback"

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#FEATURE_LEANBACK_ONLY>
pub const PackageManager_FEATURE_LEANBACK_ONLY : String = "android.software.leanback_only"

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#FEATURE_LIVE_TV>
pub const PackageManager_FEATURE_LIVE_TV : String = "android.software.live_tv"

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#FEATURE_LIVE_WALLPAPER>
pub const PackageManager_FEATURE_LIVE_WALLPAPER : String = "android.software.live_wallpaper"

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#FEATURE_LOCATION>
pub const PackageManager_FEATURE_LOCATION : String = "android.hardware.location"

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#FEATURE_LOCATION_GPS>
pub const PackageManager_FEATURE_LOCATION_GPS : String = "android.hardware.location.gps"

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#FEATURE_LOCATION_NETWORK>
pub const PackageManager_FEATURE_LOCATION_NETWORK : String = "android.hardware.location.network"

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#FEATURE_MANAGED_USERS>
pub const PackageManager_FEATURE_MANAGED_USERS : String = "android.software.managed_users"

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#FEATURE_MICROPHONE>
pub const PackageManager_FEATURE_MICROPHONE : String = "android.hardware.microphone"

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#FEATURE_MIDI>
pub const PackageManager_FEATURE_MIDI : String = "android.software.midi"

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#FEATURE_NFC>
pub const PackageManager_FEATURE_NFC : String = "android.hardware.nfc"

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#FEATURE_NFC_BEAM>
pub const PackageManager_FEATURE_NFC_BEAM : String = "android.sofware.nfc.beam"

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#FEATURE_NFC_HOST_CARD_EMULATION>
pub const PackageManager_FEATURE_NFC_HOST_CARD_EMULATION : String = "android.hardware.nfc.hce"

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#FEATURE_NFC_HOST_CARD_EMULATION_NFCF>
pub const PackageManager_FEATURE_NFC_HOST_CARD_EMULATION_NFCF : String = "android.hardware.nfc.hcef"

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#FEATURE_NFC_OFF_HOST_CARD_EMULATION_ESE>
pub const PackageManager_FEATURE_NFC_OFF_HOST_CARD_EMULATION_ESE : String = "android.hardware.nfc.ese"

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#FEATURE_NFC_OFF_HOST_CARD_EMULATION_UICC>
pub const PackageManager_FEATURE_NFC_OFF_HOST_CARD_EMULATION_UICC : String = "android.hardware.nfc.uicc"

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#FEATURE_OPENGLES_DEQP_LEVEL>
pub const PackageManager_FEATURE_OPENGLES_DEQP_LEVEL : String = "android.software.opengles.deqp.level"

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#FEATURE_OPENGLES_EXTENSION_PACK>
pub const PackageManager_FEATURE_OPENGLES_EXTENSION_PACK : String = "android.hardware.opengles.aep"

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#FEATURE_PC>
pub const PackageManager_FEATURE_PC : String = "android.hardware.type.pc"

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#FEATURE_PICTURE_IN_PICTURE>
pub const PackageManager_FEATURE_PICTURE_IN_PICTURE : String = "android.software.picture_in_picture"

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#FEATURE_PRINTING>
pub const PackageManager_FEATURE_PRINTING : String = "android.software.print"

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#FEATURE_RAM_LOW>
pub const PackageManager_FEATURE_RAM_LOW : String = "android.hardware.ram.low"

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#FEATURE_RAM_NORMAL>
pub const PackageManager_FEATURE_RAM_NORMAL : String = "android.hardware.ram.normal"

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#FEATURE_SCREEN_LANDSCAPE>
pub const PackageManager_FEATURE_SCREEN_LANDSCAPE : String = "android.hardware.screen.landscape"

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#FEATURE_SCREEN_PORTRAIT>
pub const PackageManager_FEATURE_SCREEN_PORTRAIT : String = "android.hardware.screen.portrait"

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#FEATURE_SECURELY_REMOVES_USERS>
pub const PackageManager_FEATURE_SECURELY_REMOVES_USERS : String = "android.software.securely_removes_users"

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#FEATURE_SECURE_LOCK_SCREEN>
pub const PackageManager_FEATURE_SECURE_LOCK_SCREEN : String = "android.software.secure_lock_screen"

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#FEATURE_SECURITY_MODEL_COMPATIBLE>
pub const PackageManager_FEATURE_SECURITY_MODEL_COMPATIBLE : String = "android.hardware.security.model.compatible"

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#FEATURE_SENSOR_ACCELEROMETER>
pub const PackageManager_FEATURE_SENSOR_ACCELEROMETER : String = "android.hardware.sensor.accelerometer"

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#FEATURE_SENSOR_ACCELEROMETER_LIMITED_AXES>
pub const PackageManager_FEATURE_SENSOR_ACCELEROMETER_LIMITED_AXES : String = "android.hardware.sensor.accelerometer_limited_axes"

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#FEATURE_SENSOR_ACCELEROMETER_LIMITED_AXES_UNCALIBRATED>
pub const PackageManager_FEATURE_SENSOR_ACCELEROMETER_LIMITED_AXES_UNCALIBRATED : String = "android.hardware.sensor.accelerometer_limited_axes_uncalibrated"

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#FEATURE_SENSOR_AMBIENT_TEMPERATURE>
pub const PackageManager_FEATURE_SENSOR_AMBIENT_TEMPERATURE : String = "android.hardware.sensor.ambient_temperature"

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#FEATURE_SENSOR_BAROMETER>
pub const PackageManager_FEATURE_SENSOR_BAROMETER : String = "android.hardware.sensor.barometer"

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#FEATURE_SENSOR_COMPASS>
pub const PackageManager_FEATURE_SENSOR_COMPASS : String = "android.hardware.sensor.compass"

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#FEATURE_SENSOR_DYNAMIC_HEAD_TRACKER>
pub const PackageManager_FEATURE_SENSOR_DYNAMIC_HEAD_TRACKER : String = "android.hardware.sensor.dynamic.head_tracker"

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#FEATURE_SENSOR_GYROSCOPE>
pub const PackageManager_FEATURE_SENSOR_GYROSCOPE : String = "android.hardware.sensor.gyroscope"

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#FEATURE_SENSOR_GYROSCOPE_LIMITED_AXES>
pub const PackageManager_FEATURE_SENSOR_GYROSCOPE_LIMITED_AXES : String = "android.hardware.sensor.gyroscope_limited_axes"

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#FEATURE_SENSOR_GYROSCOPE_LIMITED_AXES_UNCALIBRATED>
pub const PackageManager_FEATURE_SENSOR_GYROSCOPE_LIMITED_AXES_UNCALIBRATED : String = "android.hardware.sensor.gyroscope_limited_axes_uncalibrated"

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#FEATURE_SENSOR_HEADING>
pub const PackageManager_FEATURE_SENSOR_HEADING : String = "android.hardware.sensor.heading"

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#FEATURE_SENSOR_HEART_RATE>
pub const PackageManager_FEATURE_SENSOR_HEART_RATE : String = "android.hardware.sensor.heartrate"

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#FEATURE_SENSOR_HEART_RATE_ECG>
pub const PackageManager_FEATURE_SENSOR_HEART_RATE_ECG : String = "android.hardware.sensor.heartrate.ecg"

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#FEATURE_SENSOR_HINGE_ANGLE>
pub const PackageManager_FEATURE_SENSOR_HINGE_ANGLE : String = "android.hardware.sensor.hinge_angle"

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#FEATURE_SENSOR_LIGHT>
pub const PackageManager_FEATURE_SENSOR_LIGHT : String = "android.hardware.sensor.light"

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#FEATURE_SENSOR_PROXIMITY>
pub const PackageManager_FEATURE_SENSOR_PROXIMITY : String = "android.hardware.sensor.proximity"

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#FEATURE_SENSOR_RELATIVE_HUMIDITY>
pub const PackageManager_FEATURE_SENSOR_RELATIVE_HUMIDITY : String = "android.hardware.sensor.relative_humidity"

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#FEATURE_SENSOR_STEP_COUNTER>
pub const PackageManager_FEATURE_SENSOR_STEP_COUNTER : String = "android.hardware.sensor.stepcounter"

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#FEATURE_SENSOR_STEP_DETECTOR>
pub const PackageManager_FEATURE_SENSOR_STEP_DETECTOR : String = "android.hardware.sensor.stepdetector"

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#FEATURE_SE_OMAPI_ESE>
pub const PackageManager_FEATURE_SE_OMAPI_ESE : String = "android.hardware.se.omapi.ese"

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#FEATURE_SE_OMAPI_SD>
pub const PackageManager_FEATURE_SE_OMAPI_SD : String = "android.hardware.se.omapi.sd"

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#FEATURE_SE_OMAPI_UICC>
pub const PackageManager_FEATURE_SE_OMAPI_UICC : String = "android.hardware.se.omapi.uicc"

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#FEATURE_SIP>
pub const PackageManager_FEATURE_SIP : String = "android.software.sip"

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#FEATURE_SIP_VOIP>
pub const PackageManager_FEATURE_SIP_VOIP : String = "android.software.sip.voip"

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#FEATURE_STRONGBOX_KEYSTORE>
pub const PackageManager_FEATURE_STRONGBOX_KEYSTORE : String = "android.hardware.strongbox_keystore"

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#FEATURE_TELECOM>
pub const PackageManager_FEATURE_TELECOM : String = "android.software.telecom"

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#FEATURE_TELEPHONY>
pub const PackageManager_FEATURE_TELEPHONY : String = "android.hardware.telephony"

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#FEATURE_TELEPHONY_CALLING>
pub const PackageManager_FEATURE_TELEPHONY_CALLING : String = "android.hardware.telephony.calling"

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#FEATURE_TELEPHONY_CDMA>
pub const PackageManager_FEATURE_TELEPHONY_CDMA : String = "android.hardware.telephony.cdma"

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#FEATURE_TELEPHONY_DATA>
pub const PackageManager_FEATURE_TELEPHONY_DATA : String = "android.hardware.telephony.data"

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#FEATURE_TELEPHONY_EUICC>
pub const PackageManager_FEATURE_TELEPHONY_EUICC : String = "android.hardware.telephony.euicc"

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#FEATURE_TELEPHONY_EUICC_MEP>
pub const PackageManager_FEATURE_TELEPHONY_EUICC_MEP : String = "android.hardware.telephony.euicc.mep"

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#FEATURE_TELEPHONY_GSM>
pub const PackageManager_FEATURE_TELEPHONY_GSM : String = "android.hardware.telephony.gsm"

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#FEATURE_TELEPHONY_IMS>
pub const PackageManager_FEATURE_TELEPHONY_IMS : String = "android.hardware.telephony.ims"

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#FEATURE_TELEPHONY_MBMS>
pub const PackageManager_FEATURE_TELEPHONY_MBMS : String = "android.hardware.telephony.mbms"

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#FEATURE_TELEPHONY_MESSAGING>
pub const PackageManager_FEATURE_TELEPHONY_MESSAGING : String = "android.hardware.telephony.messaging"

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#FEATURE_TELEPHONY_RADIO_ACCESS>
pub const PackageManager_FEATURE_TELEPHONY_RADIO_ACCESS : String = "android.hardware.telephony.radio.access"

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#FEATURE_TELEPHONY_SUBSCRIPTION>
pub const PackageManager_FEATURE_TELEPHONY_SUBSCRIPTION : String = "android.hardware.telephony.subscription"

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#FEATURE_TELEVISION>
pub const PackageManager_FEATURE_TELEVISION : String = "android.hardware.type.television"

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#FEATURE_TOUCHSCREEN>
pub const PackageManager_FEATURE_TOUCHSCREEN : String = "android.hardware.touchscreen"

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#FEATURE_TOUCHSCREEN_MULTITOUCH>
pub const PackageManager_FEATURE_TOUCHSCREEN_MULTITOUCH : String = "android.hardware.touchscreen.multitouch"

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#FEATURE_TOUCHSCREEN_MULTITOUCH_DISTINCT>
pub const PackageManager_FEATURE_TOUCHSCREEN_MULTITOUCH_DISTINCT : String = "android.hardware.touchscreen.multitouch.distinct"

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#FEATURE_TOUCHSCREEN_MULTITOUCH_JAZZHAND>
pub const PackageManager_FEATURE_TOUCHSCREEN_MULTITOUCH_JAZZHAND : String = "android.hardware.touchscreen.multitouch.jazzhand"

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#FEATURE_USB_ACCESSORY>
pub const PackageManager_FEATURE_USB_ACCESSORY : String = "android.hardware.usb.accessory"

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#FEATURE_USB_HOST>
pub const PackageManager_FEATURE_USB_HOST : String = "android.hardware.usb.host"

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#FEATURE_UWB>
pub const PackageManager_FEATURE_UWB : String = "android.hardware.uwb"

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#FEATURE_VERIFIED_BOOT>
pub const PackageManager_FEATURE_VERIFIED_BOOT : String = "android.software.verified_boot"

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#FEATURE_VR_HEADTRACKING>
pub const PackageManager_FEATURE_VR_HEADTRACKING : String = "android.hardware.vr.headtracking"

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#FEATURE_VR_MODE>
pub const PackageManager_FEATURE_VR_MODE : String = "android.software.vr.mode"

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#FEATURE_VR_MODE_HIGH_PERFORMANCE>
pub const PackageManager_FEATURE_VR_MODE_HIGH_PERFORMANCE : String = "android.hardware.vr.high_performance"

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#FEATURE_VULKAN_DEQP_LEVEL>
pub const PackageManager_FEATURE_VULKAN_DEQP_LEVEL : String = "android.software.vulkan.deqp.level"

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#FEATURE_VULKAN_HARDWARE_COMPUTE>
pub const PackageManager_FEATURE_VULKAN_HARDWARE_COMPUTE : String = "android.hardware.vulkan.compute"

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#FEATURE_VULKAN_HARDWARE_LEVEL>
pub const PackageManager_FEATURE_VULKAN_HARDWARE_LEVEL : String = "android.hardware.vulkan.level"

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#FEATURE_VULKAN_HARDWARE_VERSION>
pub const PackageManager_FEATURE_VULKAN_HARDWARE_VERSION : String = "android.hardware.vulkan.version"

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#FEATURE_WALLET_LOCATION_BASED_SUGGESTIONS>
pub const PackageManager_FEATURE_WALLET_LOCATION_BASED_SUGGESTIONS : String = "android.software.wallet_location_based_suggestions"

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#FEATURE_WATCH>
pub const PackageManager_FEATURE_WATCH : String = "android.hardware.type.watch"

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#FEATURE_WEBVIEW>
pub const PackageManager_FEATURE_WEBVIEW : String = "android.software.webview"

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#FEATURE_WIFI>
pub const PackageManager_FEATURE_WIFI : String = "android.hardware.wifi"

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#FEATURE_WIFI_AWARE>
pub const PackageManager_FEATURE_WIFI_AWARE : String = "android.hardware.wifi.aware"

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#FEATURE_WIFI_DIRECT>
pub const PackageManager_FEATURE_WIFI_DIRECT : String = "android.hardware.wifi.direct"

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#FEATURE_WIFI_PASSPOINT>
pub const PackageManager_FEATURE_WIFI_PASSPOINT : String = "android.hardware.wifi.passpoint"

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#FEATURE_WIFI_RTT>
pub const PackageManager_FEATURE_WIFI_RTT : String = "android.hardware.wifi.rtt"

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#FEATURE_WINDOW_MAGNIFICATION>
pub const PackageManager_FEATURE_WINDOW_MAGNIFICATION : String = "android.software.window_magnification"

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#FLAG_PERMISSION_WHITELIST_INSTALLER>
pub const PackageManager_FLAG_PERMISSION_WHITELIST_INSTALLER : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#FLAG_PERMISSION_WHITELIST_SYSTEM>
pub const PackageManager_FLAG_PERMISSION_WHITELIST_SYSTEM : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#FLAG_PERMISSION_WHITELIST_UPGRADE>
pub const PackageManager_FLAG_PERMISSION_WHITELIST_UPGRADE : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#GET_ACTIVITIES>
pub const PackageManager_GET_ACTIVITIES : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#GET_ATTRIBUTIONS>
pub const PackageManager_GET_ATTRIBUTIONS : Int32 = -2147483648

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#GET_ATTRIBUTIONS_LONG>
pub const PackageManager_GET_ATTRIBUTIONS_LONG : Int64 = 2147483648L

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#GET_CONFIGURATIONS>
pub const PackageManager_GET_CONFIGURATIONS : Int32 = 16384

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#GET_DISABLED_COMPONENTS>
pub const PackageManager_GET_DISABLED_COMPONENTS : Int32 = 512

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#GET_DISABLED_UNTIL_USED_COMPONENTS>
pub const PackageManager_GET_DISABLED_UNTIL_USED_COMPONENTS : Int32 = 32768

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#GET_GIDS>
pub const PackageManager_GET_GIDS : Int32 = 256

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#GET_INSTRUMENTATION>
pub const PackageManager_GET_INSTRUMENTATION : Int32 = 16

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#GET_INTENT_FILTERS>
pub const PackageManager_GET_INTENT_FILTERS : Int32 = 32

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#GET_META_DATA>
pub const PackageManager_GET_META_DATA : Int32 = 128

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#GET_PERMISSIONS>
pub const PackageManager_GET_PERMISSIONS : Int32 = 4096

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#GET_PROVIDERS>
pub const PackageManager_GET_PROVIDERS : Int32 = 8

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#GET_RECEIVERS>
pub const PackageManager_GET_RECEIVERS : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#GET_RESOLVED_FILTER>
pub const PackageManager_GET_RESOLVED_FILTER : Int32 = 64

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#GET_SERVICES>
pub const PackageManager_GET_SERVICES : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#GET_SHARED_LIBRARY_FILES>
pub const PackageManager_GET_SHARED_LIBRARY_FILES : Int32 = 1024

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#GET_SIGNATURES>
pub const PackageManager_GET_SIGNATURES : Int32 = 64

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#GET_SIGNING_CERTIFICATES>
pub const PackageManager_GET_SIGNING_CERTIFICATES : Int32 = 134217728

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#GET_UNINSTALLED_PACKAGES>
pub const PackageManager_GET_UNINSTALLED_PACKAGES : Int32 = 8192

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#GET_URI_PERMISSION_PATTERNS>
pub const PackageManager_GET_URI_PERMISSION_PATTERNS : Int32 = 2048

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#INSTALL_REASON_DEVICE_RESTORE>
pub const PackageManager_INSTALL_REASON_DEVICE_RESTORE : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#INSTALL_REASON_DEVICE_SETUP>
pub const PackageManager_INSTALL_REASON_DEVICE_SETUP : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#INSTALL_REASON_POLICY>
pub const PackageManager_INSTALL_REASON_POLICY : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#INSTALL_REASON_UNKNOWN>
pub const PackageManager_INSTALL_REASON_UNKNOWN : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#INSTALL_REASON_USER>
pub const PackageManager_INSTALL_REASON_USER : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#INSTALL_SCENARIO_BULK>
pub const PackageManager_INSTALL_SCENARIO_BULK : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#INSTALL_SCENARIO_BULK_SECONDARY>
pub const PackageManager_INSTALL_SCENARIO_BULK_SECONDARY : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#INSTALL_SCENARIO_DEFAULT>
pub const PackageManager_INSTALL_SCENARIO_DEFAULT : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#INSTALL_SCENARIO_FAST>
pub const PackageManager_INSTALL_SCENARIO_FAST : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#MATCH_ALL>
pub const PackageManager_MATCH_ALL : Int32 = 131072

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#MATCH_APEX>
pub const PackageManager_MATCH_APEX : Int32 = 1073741824

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#MATCH_ARCHIVED_PACKAGES>
pub const PackageManager_MATCH_ARCHIVED_PACKAGES : Int64 = 4294967296L

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#MATCH_DEFAULT_ONLY>
pub const PackageManager_MATCH_DEFAULT_ONLY : Int32 = 65536

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#MATCH_DIRECT_BOOT_AUTO>
pub const PackageManager_MATCH_DIRECT_BOOT_AUTO : Int32 = 268435456

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#MATCH_DIRECT_BOOT_AWARE>
pub const PackageManager_MATCH_DIRECT_BOOT_AWARE : Int32 = 524288

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#MATCH_DIRECT_BOOT_UNAWARE>
pub const PackageManager_MATCH_DIRECT_BOOT_UNAWARE : Int32 = 262144

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#MATCH_DISABLED_COMPONENTS>
pub const PackageManager_MATCH_DISABLED_COMPONENTS : Int32 = 512

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#MATCH_DISABLED_UNTIL_USED_COMPONENTS>
pub const PackageManager_MATCH_DISABLED_UNTIL_USED_COMPONENTS : Int32 = 32768

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#MATCH_SYSTEM_ONLY>
pub const PackageManager_MATCH_SYSTEM_ONLY : Int32 = 1048576

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#MATCH_UNINSTALLED_PACKAGES>
pub const PackageManager_MATCH_UNINSTALLED_PACKAGES : Int32 = 8192

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#MAXIMUM_VERIFICATION_TIMEOUT>
pub const PackageManager_MAXIMUM_VERIFICATION_TIMEOUT : Int64 = 3600000L

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#PERMISSION_DENIED>
pub const PackageManager_PERMISSION_DENIED : Int32 = -1

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#PERMISSION_GRANTED>
pub const PackageManager_PERMISSION_GRANTED : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#PROPERTY_COMPAT_OVERRIDE_LANDSCAPE_TO_PORTRAIT>
pub const PackageManager_PROPERTY_COMPAT_OVERRIDE_LANDSCAPE_TO_PORTRAIT : String = "android.camera.PROPERTY_COMPAT_OVERRIDE_LANDSCAPE_TO_PORTRAIT"

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#PROPERTY_MEDIA_CAPABILITIES>
pub const PackageManager_PROPERTY_MEDIA_CAPABILITIES : String = "android.media.PROPERTY_MEDIA_CAPABILITIES"

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#PROPERTY_SELF_CERTIFIED_NETWORK_CAPABILITIES>
pub const PackageManager_PROPERTY_SELF_CERTIFIED_NETWORK_CAPABILITIES : String = "android.net.PROPERTY_SELF_CERTIFIED_NETWORK_CAPABILITIES"

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#PROPERTY_SPECIAL_USE_FGS_SUBTYPE>
pub const PackageManager_PROPERTY_SPECIAL_USE_FGS_SUBTYPE : String = "android.app.PROPERTY_SPECIAL_USE_FGS_SUBTYPE"

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#SIGNATURE_FIRST_NOT_SIGNED>
pub const PackageManager_SIGNATURE_FIRST_NOT_SIGNED : Int32 = -1

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#SIGNATURE_MATCH>
pub const PackageManager_SIGNATURE_MATCH : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#SIGNATURE_NEITHER_SIGNED>
pub const PackageManager_SIGNATURE_NEITHER_SIGNED : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#SIGNATURE_NO_MATCH>
pub const PackageManager_SIGNATURE_NO_MATCH : Int32 = -3

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#SIGNATURE_SECOND_NOT_SIGNED>
pub const PackageManager_SIGNATURE_SECOND_NOT_SIGNED : Int32 = -2

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#SIGNATURE_UNKNOWN_PACKAGE>
pub const PackageManager_SIGNATURE_UNKNOWN_PACKAGE : Int32 = -4

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#SYNCHRONOUS>
pub const PackageManager_SYNCHRONOUS : Int32 = 2

///|
let f_package_manager__trust_all : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/PackageManager", b"TRUST_ALL", b"Ljava/util/List;", true,
)

///|
/// signature: Ljava/util/List<Ljava/security/cert/Certificate;>;
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#TRUST_ALL>
pub fn PackageManager::get_trust_all() -> @JavaUtil.List[@JniRuntime.JObject] raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  match f_package_manager__trust_all.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
pub fn PackageManager::trust_all_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let f_package_manager__trust_none : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/PackageManager", b"TRUST_NONE", b"Ljava/util/List;", true,
)

///|
/// signature: Ljava/util/List<Ljava/security/cert/Certificate;>;
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#TRUST_NONE>
pub fn PackageManager::get_trust_none() -> @JavaUtil.List[@JniRuntime.JObject] raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  match f_package_manager__trust_none.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
pub fn PackageManager::trust_none_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#VERIFICATION_ALLOW>
pub const PackageManager_VERIFICATION_ALLOW : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#VERIFICATION_REJECT>
pub const PackageManager_VERIFICATION_REJECT : Int32 = -1

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#VERSION_CODE_HIGHEST>
pub const PackageManager_VERSION_CODE_HIGHEST : Int32 = -1

///|
let m_package_manager__add_package_to_preferred : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager", b"addPackageToPreferred", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#addPackageToPreferred(java.lang.String)>
pub fn PackageManager::add_package_to_preferred(
  self : PackageManager,
  arg0 : String,
) -> Unit {
  let args = m_package_manager__add_package_to_preferred.borrow_args(1)
  args.set_string(0, arg0)
  m_package_manager__add_package_to_preferred.invoke_void(self.0, args)
  args.drop_locals()
  m_package_manager__add_package_to_preferred.release_args()
}

///|
let m_package_manager__add_permission : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager", b"addPermission", b"(Landroid/content/pm/PermissionInfo;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#addPermission(android.content.pm.PermissionInfo)>
pub fn[T : IsPermissionInfo] PackageManager::add_permission(
  self : PackageManager,
  arg0 : T,
) -> Bool {
  let value = m_package_manager__add_permission.invoke_bool_obj(
    self.0,
    arg0.as_permission_info().as_jobject(),
  )
  value
}

///|
let m_package_manager__add_permission_async : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager", b"addPermissionAsync", b"(Landroid/content/pm/PermissionInfo;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#addPermissionAsync(android.content.pm.PermissionInfo)>
pub fn[T : IsPermissionInfo] PackageManager::add_permission_async(
  self : PackageManager,
  arg0 : T,
) -> Bool {
  let value = m_package_manager__add_permission_async.invoke_bool_obj(
    self.0,
    arg0.as_permission_info().as_jobject(),
  )
  value
}

///|
let m_package_manager__add_preferred_activity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager", b"addPreferredActivity", b"(Landroid/content/IntentFilter;I[Landroid/content/ComponentName;Landroid/content/ComponentName;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#addPreferredActivity(android.content.IntentFilter,%20int,%20android.content.ComponentName[],%20android.content.ComponentName)>
pub fn[
  T0 : @AndroidContent.IsIntentFilter,
  T3 : @AndroidContent.IsComponentName,
] PackageManager::add_preferred_activity(
  self : PackageManager,
  arg0 : T0,
  arg1 : Int32,
  arg2 : @JniRuntime.JObjectArray[@AndroidContent.ComponentName]?,
  arg3 : T3,
) -> Unit {
  let args = m_package_manager__add_preferred_activity.borrow_args(4)
  let held0 = arg0.as_intent_filter().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, arg1)
  let held2 = match arg2 {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(2, held2)
  let held3 = arg3.as_component_name().as_jobject()
  args.set_obj(3, held3)
  m_package_manager__add_preferred_activity.invoke_void(self.0, args)
  m_package_manager__add_preferred_activity.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
}

///|
let m_package_manager__add_whitelisted_restricted_permission : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager", b"addWhitelistedRestrictedPermission", b"(Ljava/lang/String;Ljava/lang/String;I)Z",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#addWhitelistedRestrictedPermission(java.lang.String,%20java.lang.String,%20int)>
pub fn PackageManager::add_whitelisted_restricted_permission(
  self : PackageManager,
  package_name : String,
  perm_name : String,
  whitelist_flags : Int32,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_package_manager__add_whitelisted_restricted_permission.borrow_args(
    3,
  )
  args.set_string(0, package_name)
  args.set_string(1, perm_name)
  args.set_i32(2, whitelist_flags)
  let value = m_package_manager__add_whitelisted_restricted_permission.invoke_bool(
    self.0,
    args,
  )
  args.drop_locals()
  m_package_manager__add_whitelisted_restricted_permission.release_args()
  value
}

///|
pub fn PackageManager::add_whitelisted_restricted_permission_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_package_manager__background_permission_option_label : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager", b"getBackgroundPermissionOptionLabel", b"()Ljava/lang/CharSequence;",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#getBackgroundPermissionOptionLabel()>
pub fn PackageManager::background_permission_option_label(
  self : PackageManager,
) -> @JavaLang.CharSequence raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_package_manager__background_permission_option_label.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaLang.CharSequence::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaLang.CharSequence::from_jobject(obj)
  }
}

///|
pub fn PackageManager::background_permission_option_label_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_package_manager__can_package_query : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager", b"canPackageQuery", b"(Ljava/lang/String;Ljava/lang/String;)Z",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#canPackageQuery(java.lang.String,%20java.lang.String)>
pub fn PackageManager::can_package_query(
  self : PackageManager,
  source_package_name : String,
  target_package_name : String,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_package_manager__can_package_query.borrow_args(2)
  args.set_string(0, source_package_name)
  args.set_string(1, target_package_name)
  let value = m_package_manager__can_package_query.invoke_bool(self.0, args)
  args.drop_locals()
  m_package_manager__can_package_query.release_args()
  @JniRuntime.check_jni()
  value
}

///|
pub fn PackageManager::can_package_query_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_package_manager__can_package_query_array_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager", b"canPackageQuery", b"(Ljava/lang/String;[Ljava/lang/String;)[Z",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#canPackageQuery(java.lang.String,%20java.lang.String[])>
pub fn PackageManager::can_package_query_array_string(
  self : PackageManager,
  source_package_name : String,
  target_package_names : @JniRuntime.JObjectArray[@JavaLang.JString],
) -> @JniRuntime.JBooleanArray raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_package_manager__can_package_query_array_string.borrow_args(2)
  args.set_string(0, source_package_name)
  let held1 = target_package_names.as_jobject()
  args.set_obj(1, held1)
  let value = m_package_manager__can_package_query_array_string.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_package_manager__can_package_query_array_string.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JBooleanArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JBooleanArray::from_jobject(obj)
  }
}

///|
pub fn PackageManager::can_package_query_array_string_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_package_manager__can_request_package_installs : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager", b"canRequestPackageInstalls", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#canRequestPackageInstalls()>
pub fn PackageManager::can_request_package_installs(
  self : PackageManager,
) -> Bool {
  let value = m_package_manager__can_request_package_installs.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_package_manager__canonical_to_current_package_names : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager", b"canonicalToCurrentPackageNames", b"([Ljava/lang/String;)[Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#canonicalToCurrentPackageNames(java.lang.String[])>
pub fn PackageManager::canonical_to_current_package_names(
  self : PackageManager,
  arg0 : @JniRuntime.JObjectArray[@JavaLang.JString],
) -> @JniRuntime.JObjectArray[@JavaLang.JString]? {
  let value = m_package_manager__canonical_to_current_package_names.invoke_obj_obj(
    self.0,
    arg0.as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_package_manager__check_permission : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager", b"checkPermission", b"(Ljava/lang/String;Ljava/lang/String;)I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#checkPermission(java.lang.String,%20java.lang.String)>
pub fn PackageManager::check_permission(
  self : PackageManager,
  arg0 : String,
  arg1 : String,
) -> Int32 {
  let args = m_package_manager__check_permission.borrow_args(2)
  args.set_string(0, arg0)
  args.set_string(1, arg1)
  let value = m_package_manager__check_permission.invoke_i32(self.0, args)
  args.drop_locals()
  m_package_manager__check_permission.release_args()
  value
}

///|
let m_package_manager__check_signatures : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager", b"checkSignatures", b"(Ljava/lang/String;Ljava/lang/String;)I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#checkSignatures(java.lang.String,%20java.lang.String)>
pub fn PackageManager::check_signatures(
  self : PackageManager,
  arg0 : String,
  arg1 : String,
) -> Int32 {
  let args = m_package_manager__check_signatures.borrow_args(2)
  args.set_string(0, arg0)
  args.set_string(1, arg1)
  let value = m_package_manager__check_signatures.invoke_i32(self.0, args)
  args.drop_locals()
  m_package_manager__check_signatures.release_args()
  value
}

///|
let m_package_manager__check_signatures_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager", b"checkSignatures", b"(II)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#checkSignatures(int,%20int)>
pub fn PackageManager::check_signatures_int_int(
  self : PackageManager,
  arg0 : Int32,
  arg1 : Int32,
) -> Int32 {
  let value = m_package_manager__check_signatures_int_int.invoke_i32_i32_i32(
    self.0,
    arg0,
    arg1,
  )
  value
}

///|
let m_package_manager__clear_instant_app_cookie : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager", b"clearInstantAppCookie", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#clearInstantAppCookie()>
pub fn PackageManager::clear_instant_app_cookie(self : PackageManager) -> Unit {
  m_package_manager__clear_instant_app_cookie.invoke_void_0(self.0)
}

///|
let m_package_manager__clear_package_preferred_activities : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager", b"clearPackagePreferredActivities", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#clearPackagePreferredActivities(java.lang.String)>
pub fn PackageManager::clear_package_preferred_activities(
  self : PackageManager,
  arg0 : String,
) -> Unit {
  let args = m_package_manager__clear_package_preferred_activities.borrow_args(
    1,
  )
  args.set_string(0, arg0)
  m_package_manager__clear_package_preferred_activities.invoke_void(
    self.0,
    args,
  )
  args.drop_locals()
  m_package_manager__clear_package_preferred_activities.release_args()
}

///|
let m_package_manager__current_to_canonical_package_names : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager", b"currentToCanonicalPackageNames", b"([Ljava/lang/String;)[Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#currentToCanonicalPackageNames(java.lang.String[])>
pub fn PackageManager::current_to_canonical_package_names(
  self : PackageManager,
  arg0 : @JniRuntime.JObjectArray[@JavaLang.JString],
) -> @JniRuntime.JObjectArray[@JavaLang.JString]? {
  let value = m_package_manager__current_to_canonical_package_names.invoke_obj_obj(
    self.0,
    arg0.as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_package_manager__default_activity_icon : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager", b"getDefaultActivityIcon", b"()Landroid/graphics/drawable/Drawable;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#getDefaultActivityIcon()>
pub fn PackageManager::default_activity_icon(
  self : PackageManager,
) -> @AndroidGraphicsDrawable.Drawable {
  let value = m_package_manager__default_activity_icon.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidGraphicsDrawable.Drawable::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidGraphicsDrawable.Drawable::from_jobject(obj)
  }
}

///|
let m_package_manager__extend_verification_timeout : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager", b"extendVerificationTimeout", b"(IIJ)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#extendVerificationTimeout(int,%20int,%20long)>
pub fn PackageManager::extend_verification_timeout(
  self : PackageManager,
  arg0 : Int32,
  arg1 : Int32,
  arg2 : Int64,
) -> Unit {
  let args = m_package_manager__extend_verification_timeout.borrow_args(3)
  args.set_i32(0, arg0)
  args.set_i32(1, arg1)
  args.set_i64(2, arg2)
  m_package_manager__extend_verification_timeout.invoke_void(self.0, args)
  m_package_manager__extend_verification_timeout.release_args()
}

///|
let m_package_manager__get_activity_banner : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager", b"getActivityBanner", b"(Landroid/content/ComponentName;)Landroid/graphics/drawable/Drawable;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#getActivityBanner(android.content.ComponentName)>
pub fn[T : @AndroidContent.IsComponentName] PackageManager::get_activity_banner(
  self : PackageManager,
  arg0 : T,
) -> @AndroidGraphicsDrawable.Drawable? raise @JniRuntime.JniError {
  let value = m_package_manager__get_activity_banner.invoke_obj_obj(
    self.0,
    arg0.as_component_name().as_jobject(),
  )
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphicsDrawable.Drawable::from_jobject(obj))
  }
}

///|
let m_package_manager__get_activity_banner_intent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager", b"getActivityBanner", b"(Landroid/content/Intent;)Landroid/graphics/drawable/Drawable;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#getActivityBanner(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] PackageManager::get_activity_banner_intent(
  self : PackageManager,
  arg0 : T,
) -> @AndroidGraphicsDrawable.Drawable? raise @JniRuntime.JniError {
  let value = m_package_manager__get_activity_banner_intent.invoke_obj_obj(
    self.0,
    arg0.as_intent().as_jobject(),
  )
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphicsDrawable.Drawable::from_jobject(obj))
  }
}

///|
let m_package_manager__get_activity_icon : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager", b"getActivityIcon", b"(Landroid/content/ComponentName;)Landroid/graphics/drawable/Drawable;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#getActivityIcon(android.content.ComponentName)>
pub fn[T : @AndroidContent.IsComponentName] PackageManager::get_activity_icon(
  self : PackageManager,
  arg0 : T,
) -> @AndroidGraphicsDrawable.Drawable raise @JniRuntime.JniError {
  let value = m_package_manager__get_activity_icon.invoke_obj_obj(
    self.0,
    arg0.as_component_name().as_jobject(),
  )
  @JniRuntime.check_jni()
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidGraphicsDrawable.Drawable::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidGraphicsDrawable.Drawable::from_jobject(obj)
  }
}

///|
let m_package_manager__get_activity_icon_intent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager", b"getActivityIcon", b"(Landroid/content/Intent;)Landroid/graphics/drawable/Drawable;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#getActivityIcon(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] PackageManager::get_activity_icon_intent(
  self : PackageManager,
  arg0 : T,
) -> @AndroidGraphicsDrawable.Drawable raise @JniRuntime.JniError {
  let value = m_package_manager__get_activity_icon_intent.invoke_obj_obj(
    self.0,
    arg0.as_intent().as_jobject(),
  )
  @JniRuntime.check_jni()
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidGraphicsDrawable.Drawable::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidGraphicsDrawable.Drawable::from_jobject(obj)
  }
}

///|
let m_package_manager__get_activity_info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager", b"getActivityInfo", b"(Landroid/content/ComponentName;I)Landroid/content/pm/ActivityInfo;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#getActivityInfo(android.content.ComponentName,%20int)>
pub fn[T : @AndroidContent.IsComponentName] PackageManager::get_activity_info(
  self : PackageManager,
  arg0 : T,
  arg1 : Int32,
) -> ActivityInfo raise @JniRuntime.JniError {
  let args = m_package_manager__get_activity_info.borrow_args(2)
  let held0 = arg0.as_component_name().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, arg1)
  let value = m_package_manager__get_activity_info.invoke_obj(self.0, args)
  m_package_manager__get_activity_info.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.check_jni()
  match value {
    None => {
      @JniRuntime.abort_null()
      ActivityInfo::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ActivityInfo::from_jobject(obj)
  }
}

///|
let m_package_manager__get_activity_info_component_info_flags : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager", b"getActivityInfo", b"(Landroid/content/ComponentName;Landroid/content/pm/PackageManager$ComponentInfoFlags;)Landroid/content/pm/ActivityInfo;",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#getActivityInfo(android.content.ComponentName,%20android.content.pm.PackageManager.ComponentInfoFlags)>
pub fn[
  T0 : @AndroidContent.IsComponentName,
  T1 : IsPackageManager_ComponentInfoFlags,
] PackageManager::get_activity_info_component_info_flags(
  self : PackageManager,
  component : T0,
  flags : T1,
) -> ActivityInfo raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_package_manager__get_activity_info_component_info_flags.invoke_obj_obj_obj(
    self.0,
    component.as_component_name().as_jobject(),
    flags.as_package_manager_component_info_flags().as_jobject(),
  )
  @JniRuntime.check_jni()
  match value {
    None => {
      @JniRuntime.abort_null()
      ActivityInfo::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ActivityInfo::from_jobject(obj)
  }
}

///|
pub fn PackageManager::get_activity_info_component_info_flags_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_package_manager__get_activity_logo : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager", b"getActivityLogo", b"(Landroid/content/ComponentName;)Landroid/graphics/drawable/Drawable;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#getActivityLogo(android.content.ComponentName)>
pub fn[T : @AndroidContent.IsComponentName] PackageManager::get_activity_logo(
  self : PackageManager,
  arg0 : T,
) -> @AndroidGraphicsDrawable.Drawable? raise @JniRuntime.JniError {
  let value = m_package_manager__get_activity_logo.invoke_obj_obj(
    self.0,
    arg0.as_component_name().as_jobject(),
  )
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphicsDrawable.Drawable::from_jobject(obj))
  }
}

///|
let m_package_manager__get_activity_logo_intent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager", b"getActivityLogo", b"(Landroid/content/Intent;)Landroid/graphics/drawable/Drawable;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#getActivityLogo(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] PackageManager::get_activity_logo_intent(
  self : PackageManager,
  arg0 : T,
) -> @AndroidGraphicsDrawable.Drawable? raise @JniRuntime.JniError {
  let value = m_package_manager__get_activity_logo_intent.invoke_obj_obj(
    self.0,
    arg0.as_intent().as_jobject(),
  )
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphicsDrawable.Drawable::from_jobject(obj))
  }
}

///|
let m_package_manager__get_all_permission_groups : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager", b"getAllPermissionGroups", b"(I)Ljava/util/List;",
  false,
)

///|
/// signature: (I)Ljava/util/List<Landroid/content/pm/PermissionGroupInfo;>;
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#getAllPermissionGroups(int)>
pub fn PackageManager::get_all_permission_groups(
  self : PackageManager,
  arg0 : Int32,
) -> @JavaUtil.List[PermissionGroupInfo] {
  let value = m_package_manager__get_all_permission_groups.invoke_obj_i32(
    self.0,
    arg0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
let m_package_manager__get_application_banner : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager", b"getApplicationBanner", b"(Landroid/content/pm/ApplicationInfo;)Landroid/graphics/drawable/Drawable;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#getApplicationBanner(android.content.pm.ApplicationInfo)>
pub fn[T : IsApplicationInfo] PackageManager::get_application_banner(
  self : PackageManager,
  arg0 : T,
) -> @AndroidGraphicsDrawable.Drawable? {
  let value = m_package_manager__get_application_banner.invoke_obj_obj(
    self.0,
    arg0.as_application_info().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphicsDrawable.Drawable::from_jobject(obj))
  }
}

///|
let m_package_manager__get_application_banner_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager", b"getApplicationBanner", b"(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#getApplicationBanner(java.lang.String)>
pub fn PackageManager::get_application_banner_string(
  self : PackageManager,
  arg0 : String,
) -> @AndroidGraphicsDrawable.Drawable? raise @JniRuntime.JniError {
  let args = m_package_manager__get_application_banner_string.borrow_args(1)
  args.set_string(0, arg0)
  let value = m_package_manager__get_application_banner_string.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_package_manager__get_application_banner_string.release_args()
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphicsDrawable.Drawable::from_jobject(obj))
  }
}

///|
let m_package_manager__get_application_enabled_setting : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager", b"getApplicationEnabledSetting", b"(Ljava/lang/String;)I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#getApplicationEnabledSetting(java.lang.String)>
pub fn PackageManager::get_application_enabled_setting(
  self : PackageManager,
  arg0 : String,
) -> Int32 {
  let args = m_package_manager__get_application_enabled_setting.borrow_args(1)
  args.set_string(0, arg0)
  let value = m_package_manager__get_application_enabled_setting.invoke_i32(
    self.0,
    args,
  )
  args.drop_locals()
  m_package_manager__get_application_enabled_setting.release_args()
  value
}

///|
let m_package_manager__get_application_icon : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager", b"getApplicationIcon", b"(Landroid/content/pm/ApplicationInfo;)Landroid/graphics/drawable/Drawable;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#getApplicationIcon(android.content.pm.ApplicationInfo)>
pub fn[T : IsApplicationInfo] PackageManager::get_application_icon(
  self : PackageManager,
  arg0 : T,
) -> @AndroidGraphicsDrawable.Drawable {
  let value = m_package_manager__get_application_icon.invoke_obj_obj(
    self.0,
    arg0.as_application_info().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidGraphicsDrawable.Drawable::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidGraphicsDrawable.Drawable::from_jobject(obj)
  }
}

///|
let m_package_manager__get_application_icon_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager", b"getApplicationIcon", b"(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#getApplicationIcon(java.lang.String)>
pub fn PackageManager::get_application_icon_string(
  self : PackageManager,
  arg0 : String,
) -> @AndroidGraphicsDrawable.Drawable raise @JniRuntime.JniError {
  let args = m_package_manager__get_application_icon_string.borrow_args(1)
  args.set_string(0, arg0)
  let value = m_package_manager__get_application_icon_string.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_package_manager__get_application_icon_string.release_args()
  @JniRuntime.check_jni()
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidGraphicsDrawable.Drawable::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidGraphicsDrawable.Drawable::from_jobject(obj)
  }
}

///|
let m_package_manager__get_application_info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager", b"getApplicationInfo", b"(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#getApplicationInfo(java.lang.String,%20int)>
pub fn PackageManager::get_application_info(
  self : PackageManager,
  package_name : String,
  user_id : Int32,
) -> ApplicationInfo raise @JniRuntime.JniError {
  let args = m_package_manager__get_application_info.borrow_args(2)
  args.set_string(0, package_name)
  args.set_i32(1, user_id)
  let value = m_package_manager__get_application_info.invoke_obj(self.0, args)
  args.drop_locals()
  m_package_manager__get_application_info.release_args()
  @JniRuntime.check_jni()
  match value {
    None => {
      @JniRuntime.abort_null()
      ApplicationInfo::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ApplicationInfo::from_jobject(obj)
  }
}

///|
let m_package_manager__get_application_info_application_info_flags : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager", b"getApplicationInfo", b"(Ljava/lang/String;Landroid/content/pm/PackageManager$ApplicationInfoFlags;)Landroid/content/pm/ApplicationInfo;",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#getApplicationInfo(java.lang.String,%20android.content.pm.PackageManager.ApplicationInfoFlags)>
pub fn[T : IsPackageManager_ApplicationInfoFlags] PackageManager::get_application_info_application_info_flags(
  self : PackageManager,
  package_name : String,
  flags : T,
) -> ApplicationInfo raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_package_manager__get_application_info_application_info_flags.borrow_args(
    2,
  )
  args.set_string(0, package_name)
  let held1 = flags.as_package_manager_application_info_flags().as_jobject()
  args.set_obj(1, held1)
  let value = m_package_manager__get_application_info_application_info_flags.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_package_manager__get_application_info_application_info_flags.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
  match value {
    None => {
      @JniRuntime.abort_null()
      ApplicationInfo::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ApplicationInfo::from_jobject(obj)
  }
}

///|
pub fn PackageManager::get_application_info_application_info_flags_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_package_manager__get_application_label : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager", b"getApplicationLabel", b"(Landroid/content/pm/ApplicationInfo;)Ljava/lang/CharSequence;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#getApplicationLabel(android.content.pm.ApplicationInfo)>
pub fn[T : IsApplicationInfo] PackageManager::get_application_label(
  self : PackageManager,
  arg0 : T,
) -> @JavaLang.CharSequence {
  let value = m_package_manager__get_application_label.invoke_obj_obj(
    self.0,
    arg0.as_application_info().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaLang.CharSequence::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaLang.CharSequence::from_jobject(obj)
  }
}

///|
let m_package_manager__get_application_logo : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager", b"getApplicationLogo", b"(Landroid/content/pm/ApplicationInfo;)Landroid/graphics/drawable/Drawable;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#getApplicationLogo(android.content.pm.ApplicationInfo)>
pub fn[T : IsApplicationInfo] PackageManager::get_application_logo(
  self : PackageManager,
  arg0 : T,
) -> @AndroidGraphicsDrawable.Drawable? {
  let value = m_package_manager__get_application_logo.invoke_obj_obj(
    self.0,
    arg0.as_application_info().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphicsDrawable.Drawable::from_jobject(obj))
  }
}

///|
let m_package_manager__get_application_logo_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager", b"getApplicationLogo", b"(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#getApplicationLogo(java.lang.String)>
pub fn PackageManager::get_application_logo_string(
  self : PackageManager,
  arg0 : String,
) -> @AndroidGraphicsDrawable.Drawable? raise @JniRuntime.JniError {
  let args = m_package_manager__get_application_logo_string.borrow_args(1)
  args.set_string(0, arg0)
  let value = m_package_manager__get_application_logo_string.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_package_manager__get_application_logo_string.release_args()
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphicsDrawable.Drawable::from_jobject(obj))
  }
}

///|
let m_package_manager__get_archived_package : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager", b"getArchivedPackage", b"(Ljava/lang/String;)Landroid/content/pm/ArchivedPackageInfo;",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#getArchivedPackage(java.lang.String)>
pub fn PackageManager::get_archived_package(
  self : PackageManager,
  package_name : String,
) -> ArchivedPackageInfo? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_package_manager__get_archived_package.borrow_args(1)
  args.set_string(0, package_name)
  let value = m_package_manager__get_archived_package.invoke_obj(self.0, args)
  args.drop_locals()
  m_package_manager__get_archived_package.release_args()
  match value {
    None => None
    Some(obj) => Some(ArchivedPackageInfo::from_jobject(obj))
  }
}

///|
pub fn PackageManager::get_archived_package_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_package_manager__get_changed_packages : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager", b"getChangedPackages", b"(I)Landroid/content/pm/ChangedPackages;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#getChangedPackages(int)>
pub fn PackageManager::get_changed_packages(
  self : PackageManager,
  arg0 : Int32,
) -> ChangedPackages? {
  let value = m_package_manager__get_changed_packages.invoke_obj_i32(
    self.0,
    arg0,
  )
  match value {
    None => None
    Some(obj) => Some(ChangedPackages::from_jobject(obj))
  }
}

///|
let m_package_manager__get_component_enabled_setting : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager", b"getComponentEnabledSetting", b"(Landroid/content/ComponentName;)I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#getComponentEnabledSetting(android.content.ComponentName)>
pub fn[T : @AndroidContent.IsComponentName] PackageManager::get_component_enabled_setting(
  self : PackageManager,
  arg0 : T,
) -> Int32 {
  let value = m_package_manager__get_component_enabled_setting.invoke_i32_obj(
    self.0,
    arg0.as_component_name().as_jobject(),
  )
  value
}

///|
let m_package_manager__get_drawable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager", b"getDrawable", b"(Ljava/lang/String;ILandroid/content/pm/ApplicationInfo;)Landroid/graphics/drawable/Drawable;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#getDrawable(java.lang.String,%20int,%20android.content.pm.ApplicationInfo)>
pub fn[T : IsApplicationInfo] PackageManager::get_drawable(
  self : PackageManager,
  arg0 : String,
  arg1 : Int32,
  arg2 : T?,
) -> @AndroidGraphicsDrawable.Drawable? {
  let args = m_package_manager__get_drawable.borrow_args(3)
  args.set_string(0, arg0)
  args.set_i32(1, arg1)
  let held2 = match arg2 {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_application_info().as_jobject()
  }
  args.set_obj(2, held2)
  let value = m_package_manager__get_drawable.invoke_obj(self.0, args)
  args.drop_locals()
  m_package_manager__get_drawable.release_args()
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphicsDrawable.Drawable::from_jobject(obj))
  }
}

///|
let m_package_manager__get_group_of_platform_permission : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager", b"getGroupOfPlatformPermission", b"(Ljava/lang/String;Ljava/util/concurrent/Executor;Ljava/util/function/Consumer;)V",
  false,
)

///|
/// signature: (Ljava/lang/String;Ljava/util/concurrent/Executor;Ljava/util/function/Consumer<Ljava/lang/String;>;)V
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#getGroupOfPlatformPermission(java.lang.String,%20java.util.concurrent.Executor,%20java.util.function.Consumer)>
pub fn[T1 : @JavaUtilConcurrent.IsExecutor, T2 : @JavaUtilFunction.IsConsumer] PackageManager::get_group_of_platform_permission(
  self : PackageManager,
  permission_name : String,
  executor : T1,
  callback : T2,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_package_manager__get_group_of_platform_permission.borrow_args(3)
  args.set_string(0, permission_name)
  let held1 = executor.as_executor().as_jobject()
  args.set_obj(1, held1)
  let held2 = callback.as_consumer().as_jobject()
  args.set_obj(2, held2)
  m_package_manager__get_group_of_platform_permission.invoke_void(self.0, args)
  args.drop_locals()
  m_package_manager__get_group_of_platform_permission.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
pub fn PackageManager::get_group_of_platform_permission_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_package_manager__get_install_source_info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager", b"getInstallSourceInfo", b"(Ljava/lang/String;)Landroid/content/pm/InstallSourceInfo;",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#getInstallSourceInfo(java.lang.String)>
pub fn PackageManager::get_install_source_info(
  self : PackageManager,
  package_name : String,
) -> InstallSourceInfo raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_package_manager__get_install_source_info.borrow_args(1)
  args.set_string(0, package_name)
  let value = m_package_manager__get_install_source_info.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_package_manager__get_install_source_info.release_args()
  @JniRuntime.check_jni()
  match value {
    None => {
      @JniRuntime.abort_null()
      InstallSourceInfo::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => InstallSourceInfo::from_jobject(obj)
  }
}

///|
pub fn PackageManager::get_install_source_info_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_package_manager__get_installed_applications : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager", b"getInstalledApplications", b"(I)Ljava/util/List;",
  false,
)

///|
/// signature: (I)Ljava/util/List<Landroid/content/pm/ApplicationInfo;>;
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#getInstalledApplications(int)>
pub fn PackageManager::get_installed_applications(
  self : PackageManager,
  arg0 : Int32,
) -> @JavaUtil.List[ApplicationInfo] {
  let value = m_package_manager__get_installed_applications.invoke_obj_i32(
    self.0,
    arg0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
let m_package_manager__get_installed_applications_application_info_flags : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager", b"getInstalledApplications", b"(Landroid/content/pm/PackageManager$ApplicationInfoFlags;)Ljava/util/List;",
  false,
)

///|
/// signature: (Landroid/content/pm/PackageManager$ApplicationInfoFlags;)Ljava/util/List<Landroid/content/pm/ApplicationInfo;>;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#getInstalledApplications(android.content.pm.PackageManager.ApplicationInfoFlags)>
pub fn[T : IsPackageManager_ApplicationInfoFlags] PackageManager::get_installed_applications_application_info_flags(
  self : PackageManager,
  flags : T,
) -> @JavaUtil.List[ApplicationInfo] raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_package_manager__get_installed_applications_application_info_flags.invoke_obj_obj(
    self.0,
    flags.as_package_manager_application_info_flags().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
pub fn PackageManager::get_installed_applications_application_info_flags_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_package_manager__get_installed_modules : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager", b"getInstalledModules", b"(I)Ljava/util/List;",
  false,
)

///|
/// signature: (I)Ljava/util/List<Landroid/content/pm/ModuleInfo;>;
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#getInstalledModules(int)>
pub fn PackageManager::get_installed_modules(
  self : PackageManager,
  flags : Int32,
) -> @JavaUtil.List[ModuleInfo] raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_package_manager__get_installed_modules.invoke_obj_i32(
    self.0,
    flags,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
pub fn PackageManager::get_installed_modules_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_package_manager__get_installed_packages : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager", b"getInstalledPackages", b"(I)Ljava/util/List;",
  false,
)

///|
/// signature: (I)Ljava/util/List<Landroid/content/pm/PackageInfo;>;
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#getInstalledPackages(int)>
pub fn PackageManager::get_installed_packages(
  self : PackageManager,
  arg0 : Int32,
) -> @JavaUtil.List[PackageInfo] {
  let value = m_package_manager__get_installed_packages.invoke_obj_i32(
    self.0,
    arg0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
let m_package_manager__get_installed_packages_package_info_flags : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager", b"getInstalledPackages", b"(Landroid/content/pm/PackageManager$PackageInfoFlags;)Ljava/util/List;",
  false,
)

///|
/// signature: (Landroid/content/pm/PackageManager$PackageInfoFlags;)Ljava/util/List<Landroid/content/pm/PackageInfo;>;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#getInstalledPackages(android.content.pm.PackageManager.PackageInfoFlags)>
pub fn[T : IsPackageManager_PackageInfoFlags] PackageManager::get_installed_packages_package_info_flags(
  self : PackageManager,
  flags : T,
) -> @JavaUtil.List[PackageInfo] raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_package_manager__get_installed_packages_package_info_flags.invoke_obj_obj(
    self.0,
    flags.as_package_manager_package_info_flags().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
pub fn PackageManager::get_installed_packages_package_info_flags_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_package_manager__get_installer_package_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager", b"getInstallerPackageName", b"(Ljava/lang/String;)Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#getInstallerPackageName(java.lang.String)>
pub fn PackageManager::get_installer_package_name(
  self : PackageManager,
  arg0 : String,
) -> String? {
  let args = m_package_manager__get_installer_package_name.borrow_args(1)
  args.set_string(0, arg0)
  let value = m_package_manager__get_installer_package_name.invoke_string(
    self.0,
    args,
  )
  args.drop_locals()
  m_package_manager__get_installer_package_name.release_args()
  value
}

///|
let m_package_manager__get_instrumentation_info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager", b"getInstrumentationInfo", b"(Landroid/content/ComponentName;I)Landroid/content/pm/InstrumentationInfo;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#getInstrumentationInfo(android.content.ComponentName,%20int)>
pub fn[T : @AndroidContent.IsComponentName] PackageManager::get_instrumentation_info(
  self : PackageManager,
  arg0 : T,
  arg1 : Int32,
) -> InstrumentationInfo raise @JniRuntime.JniError {
  let args = m_package_manager__get_instrumentation_info.borrow_args(2)
  let held0 = arg0.as_component_name().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, arg1)
  let value = m_package_manager__get_instrumentation_info.invoke_obj(
    self.0,
    args,
  )
  m_package_manager__get_instrumentation_info.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.check_jni()
  match value {
    None => {
      @JniRuntime.abort_null()
      InstrumentationInfo::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => InstrumentationInfo::from_jobject(obj)
  }
}

///|
let m_package_manager__get_launch_intent_for_package : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager", b"getLaunchIntentForPackage", b"(Ljava/lang/String;)Landroid/content/Intent;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#getLaunchIntentForPackage(java.lang.String)>
pub fn PackageManager::get_launch_intent_for_package(
  self : PackageManager,
  arg0 : String,
) -> @AndroidContent.Intent? {
  let args = m_package_manager__get_launch_intent_for_package.borrow_args(1)
  args.set_string(0, arg0)
  let value = m_package_manager__get_launch_intent_for_package.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_package_manager__get_launch_intent_for_package.release_args()
  match value {
    None => None
    Some(obj) => Some(@AndroidContent.Intent::from_jobject(obj))
  }
}

///|
let m_package_manager__get_launch_intent_sender_for_package : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager", b"getLaunchIntentSenderForPackage", b"(Ljava/lang/String;)Landroid/content/IntentSender;",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#getLaunchIntentSenderForPackage(java.lang.String)>
pub fn PackageManager::get_launch_intent_sender_for_package(
  self : PackageManager,
  package_name : String,
) -> @AndroidContent.IntentSender raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_package_manager__get_launch_intent_sender_for_package.borrow_args(
    1,
  )
  args.set_string(0, package_name)
  let value = m_package_manager__get_launch_intent_sender_for_package.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_package_manager__get_launch_intent_sender_for_package.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidContent.IntentSender::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidContent.IntentSender::from_jobject(obj)
  }
}

///|
pub fn PackageManager::get_launch_intent_sender_for_package_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_package_manager__get_leanback_launch_intent_for_package : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager", b"getLeanbackLaunchIntentForPackage", b"(Ljava/lang/String;)Landroid/content/Intent;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#getLeanbackLaunchIntentForPackage(java.lang.String)>
pub fn PackageManager::get_leanback_launch_intent_for_package(
  self : PackageManager,
  arg0 : String,
) -> @AndroidContent.Intent? {
  let args = m_package_manager__get_leanback_launch_intent_for_package.borrow_args(
    1,
  )
  args.set_string(0, arg0)
  let value = m_package_manager__get_leanback_launch_intent_for_package.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_package_manager__get_leanback_launch_intent_for_package.release_args()
  match value {
    None => None
    Some(obj) => Some(@AndroidContent.Intent::from_jobject(obj))
  }
}

///|
let m_package_manager__get_mime_group : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager", b"getMimeGroup", b"(Ljava/lang/String;)Ljava/util/Set;",
  false,
)

///|
/// signature: (Ljava/lang/String;)Ljava/util/Set<Ljava/lang/String;>;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#getMimeGroup(java.lang.String)>
pub fn PackageManager::get_mime_group(
  self : PackageManager,
  mime_group : String,
) -> @JavaUtil.Set[@JavaLang.JString] raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_package_manager__get_mime_group.borrow_args(1)
  args.set_string(0, mime_group)
  let value = m_package_manager__get_mime_group.invoke_obj(self.0, args)
  args.drop_locals()
  m_package_manager__get_mime_group.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.Set::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.Set::from_jobject(obj)
  }
}

///|
pub fn PackageManager::get_mime_group_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_package_manager__get_module_info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager", b"getModuleInfo", b"(Ljava/lang/String;I)Landroid/content/pm/ModuleInfo;",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#getModuleInfo(java.lang.String,%20int)>
pub fn PackageManager::get_module_info(
  self : PackageManager,
  package_name : String,
  flags : Int32,
) -> ModuleInfo raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_package_manager__get_module_info.borrow_args(2)
  args.set_string(0, package_name)
  args.set_i32(1, flags)
  let value = m_package_manager__get_module_info.invoke_obj(self.0, args)
  args.drop_locals()
  m_package_manager__get_module_info.release_args()
  @JniRuntime.check_jni()
  match value {
    None => {
      @JniRuntime.abort_null()
      ModuleInfo::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ModuleInfo::from_jobject(obj)
  }
}

///|
pub fn PackageManager::get_module_info_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_package_manager__get_name_for_uid : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager", b"getNameForUid", b"(I)Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#getNameForUid(int)>
pub fn PackageManager::get_name_for_uid(
  self : PackageManager,
  arg0 : Int32,
) -> String? {
  let value = m_package_manager__get_name_for_uid.invoke_string_i32(
    self.0,
    arg0,
  )
  value
}

///|
let m_package_manager__get_package_archive_info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager", b"getPackageArchiveInfo", b"(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#getPackageArchiveInfo(java.lang.String,%20int)>
pub fn PackageManager::get_package_archive_info(
  self : PackageManager,
  archive_file_path : String,
  flags : Int32,
) -> PackageInfo? {
  let args = m_package_manager__get_package_archive_info.borrow_args(2)
  args.set_string(0, archive_file_path)
  args.set_i32(1, flags)
  let value = m_package_manager__get_package_archive_info.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_package_manager__get_package_archive_info.release_args()
  match value {
    None => None
    Some(obj) => Some(PackageInfo::from_jobject(obj))
  }
}

///|
let m_package_manager__get_package_archive_info_package_info_flags : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager", b"getPackageArchiveInfo", b"(Ljava/lang/String;Landroid/content/pm/PackageManager$PackageInfoFlags;)Landroid/content/pm/PackageInfo;",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#getPackageArchiveInfo(java.lang.String,%20android.content.pm.PackageManager.PackageInfoFlags)>
pub fn[T : IsPackageManager_PackageInfoFlags] PackageManager::get_package_archive_info_package_info_flags(
  self : PackageManager,
  archive_file_path : String,
  flags : T,
) -> PackageInfo? raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_package_manager__get_package_archive_info_package_info_flags.borrow_args(
    2,
  )
  args.set_string(0, archive_file_path)
  let held1 = flags.as_package_manager_package_info_flags().as_jobject()
  args.set_obj(1, held1)
  let value = m_package_manager__get_package_archive_info_package_info_flags.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_package_manager__get_package_archive_info_package_info_flags.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(PackageInfo::from_jobject(obj))
  }
}

///|
pub fn PackageManager::get_package_archive_info_package_info_flags_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_package_manager__get_package_gids : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager", b"getPackageGids", b"(Ljava/lang/String;)[I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#getPackageGids(java.lang.String)>
pub fn PackageManager::get_package_gids(
  self : PackageManager,
  arg0 : String,
) -> @JniRuntime.JIntArray? raise @JniRuntime.JniError {
  let args = m_package_manager__get_package_gids.borrow_args(1)
  args.set_string(0, arg0)
  let value = m_package_manager__get_package_gids.invoke_obj(self.0, args)
  args.drop_locals()
  m_package_manager__get_package_gids.release_args()
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JIntArray::from_jobject(obj))
  }
}

///|
let m_package_manager__get_package_gids_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager", b"getPackageGids", b"(Ljava/lang/String;I)[I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#getPackageGids(java.lang.String,%20int)>
pub fn PackageManager::get_package_gids_int(
  self : PackageManager,
  arg0 : String,
  arg1 : Int32,
) -> @JniRuntime.JIntArray? raise @JniRuntime.JniError {
  let args = m_package_manager__get_package_gids_int.borrow_args(2)
  args.set_string(0, arg0)
  args.set_i32(1, arg1)
  let value = m_package_manager__get_package_gids_int.invoke_obj(self.0, args)
  args.drop_locals()
  m_package_manager__get_package_gids_int.release_args()
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JIntArray::from_jobject(obj))
  }
}

///|
let m_package_manager__get_package_gids_package_info_flags : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager", b"getPackageGids", b"(Ljava/lang/String;Landroid/content/pm/PackageManager$PackageInfoFlags;)[I",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#getPackageGids(java.lang.String,%20android.content.pm.PackageManager.PackageInfoFlags)>
pub fn[T : IsPackageManager_PackageInfoFlags] PackageManager::get_package_gids_package_info_flags(
  self : PackageManager,
  package_name : String,
  flags : T,
) -> @JniRuntime.JIntArray? raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_package_manager__get_package_gids_package_info_flags.borrow_args(
    2,
  )
  args.set_string(0, package_name)
  let held1 = flags.as_package_manager_package_info_flags().as_jobject()
  args.set_obj(1, held1)
  let value = m_package_manager__get_package_gids_package_info_flags.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_package_manager__get_package_gids_package_info_flags.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JIntArray::from_jobject(obj))
  }
}

///|
pub fn PackageManager::get_package_gids_package_info_flags_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_package_manager__get_package_info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager", b"getPackageInfo", b"(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#getPackageInfo(java.lang.String,%20int)>
pub fn PackageManager::get_package_info(
  self : PackageManager,
  arg0 : String,
  arg1 : Int32,
) -> PackageInfo? raise @JniRuntime.JniError {
  let args = m_package_manager__get_package_info.borrow_args(2)
  args.set_string(0, arg0)
  args.set_i32(1, arg1)
  let value = m_package_manager__get_package_info.invoke_obj(self.0, args)
  args.drop_locals()
  m_package_manager__get_package_info.release_args()
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(PackageInfo::from_jobject(obj))
  }
}

///|
let m_package_manager__get_package_info_package_info_flags : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager", b"getPackageInfo", b"(Ljava/lang/String;Landroid/content/pm/PackageManager$PackageInfoFlags;)Landroid/content/pm/PackageInfo;",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#getPackageInfo(java.lang.String,%20android.content.pm.PackageManager.PackageInfoFlags)>
pub fn[T : IsPackageManager_PackageInfoFlags] PackageManager::get_package_info_package_info_flags(
  self : PackageManager,
  package_name : String,
  flags : T,
) -> PackageInfo raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_package_manager__get_package_info_package_info_flags.borrow_args(
    2,
  )
  args.set_string(0, package_name)
  let held1 = flags.as_package_manager_package_info_flags().as_jobject()
  args.set_obj(1, held1)
  let value = m_package_manager__get_package_info_package_info_flags.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_package_manager__get_package_info_package_info_flags.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
  match value {
    None => {
      @JniRuntime.abort_null()
      PackageInfo::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => PackageInfo::from_jobject(obj)
  }
}

///|
pub fn PackageManager::get_package_info_package_info_flags_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_package_manager__get_package_info_versioned_package_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager", b"getPackageInfo", b"(Landroid/content/pm/VersionedPackage;I)Landroid/content/pm/PackageInfo;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#getPackageInfo(android.content.pm.VersionedPackage,%20int)>
pub fn[T : IsVersionedPackage] PackageManager::get_package_info_versioned_package_int(
  self : PackageManager,
  arg0 : T,
  arg1 : Int32,
) -> PackageInfo? raise @JniRuntime.JniError {
  let args = m_package_manager__get_package_info_versioned_package_int.borrow_args(
    2,
  )
  let held0 = arg0.as_versioned_package().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, arg1)
  let value = m_package_manager__get_package_info_versioned_package_int.invoke_obj(
    self.0,
    args,
  )
  m_package_manager__get_package_info_versioned_package_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(PackageInfo::from_jobject(obj))
  }
}

///|
let m_package_manager__get_package_info_versioned_package_package_info_flags : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager", b"getPackageInfo", b"(Landroid/content/pm/VersionedPackage;Landroid/content/pm/PackageManager$PackageInfoFlags;)Landroid/content/pm/PackageInfo;",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#getPackageInfo(android.content.pm.VersionedPackage,%20android.content.pm.PackageManager.PackageInfoFlags)>
pub fn[T0 : IsVersionedPackage, T1 : IsPackageManager_PackageInfoFlags] PackageManager::get_package_info_versioned_package_package_info_flags(
  self : PackageManager,
  versioned_package : T0,
  flags : T1,
) -> PackageInfo raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_package_manager__get_package_info_versioned_package_package_info_flags.invoke_obj_obj_obj(
    self.0,
    versioned_package.as_versioned_package().as_jobject(),
    flags.as_package_manager_package_info_flags().as_jobject(),
  )
  @JniRuntime.check_jni()
  match value {
    None => {
      @JniRuntime.abort_null()
      PackageInfo::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => PackageInfo::from_jobject(obj)
  }
}

///|
pub fn PackageManager::get_package_info_versioned_package_package_info_flags_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_package_manager__get_package_uid : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager", b"getPackageUid", b"(Ljava/lang/String;I)I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#getPackageUid(java.lang.String,%20int)>
pub fn PackageManager::get_package_uid(
  self : PackageManager,
  arg0 : String,
  arg1 : Int32,
) -> Int32 raise @JniRuntime.JniError {
  let args = m_package_manager__get_package_uid.borrow_args(2)
  args.set_string(0, arg0)
  args.set_i32(1, arg1)
  let value = m_package_manager__get_package_uid.invoke_i32(self.0, args)
  args.drop_locals()
  m_package_manager__get_package_uid.release_args()
  @JniRuntime.check_jni()
  value
}

///|
let m_package_manager__get_package_uid_package_info_flags : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager", b"getPackageUid", b"(Ljava/lang/String;Landroid/content/pm/PackageManager$PackageInfoFlags;)I",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#getPackageUid(java.lang.String,%20android.content.pm.PackageManager.PackageInfoFlags)>
pub fn[T : IsPackageManager_PackageInfoFlags] PackageManager::get_package_uid_package_info_flags(
  self : PackageManager,
  package_name : String,
  flags : T,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_package_manager__get_package_uid_package_info_flags.borrow_args(
    2,
  )
  args.set_string(0, package_name)
  let held1 = flags.as_package_manager_package_info_flags().as_jobject()
  args.set_obj(1, held1)
  let value = m_package_manager__get_package_uid_package_info_flags.invoke_i32(
    self.0,
    args,
  )
  args.drop_locals()
  m_package_manager__get_package_uid_package_info_flags.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
  value
}

///|
pub fn PackageManager::get_package_uid_package_info_flags_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_package_manager__get_packages_for_uid : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager", b"getPackagesForUid", b"(I)[Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#getPackagesForUid(int)>
pub fn PackageManager::get_packages_for_uid(
  self : PackageManager,
  arg0 : Int32,
) -> @JniRuntime.JObjectArray[@JavaLang.JString]? {
  let value = m_package_manager__get_packages_for_uid.invoke_obj_i32(
    self.0,
    arg0,
  )
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_package_manager__get_packages_holding_permissions : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager", b"getPackagesHoldingPermissions", b"([Ljava/lang/String;I)Ljava/util/List;",
  false,
)

///|
/// signature: ([Ljava/lang/String;I)Ljava/util/List<Landroid/content/pm/PackageInfo;>;
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#getPackagesHoldingPermissions(java.lang.String[],%20int)>
pub fn PackageManager::get_packages_holding_permissions(
  self : PackageManager,
  arg0 : @JniRuntime.JObjectArray[@JavaLang.JString],
  arg1 : Int32,
) -> @JavaUtil.List[PackageInfo] {
  let args = m_package_manager__get_packages_holding_permissions.borrow_args(2)
  let held0 = arg0.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, arg1)
  let value = m_package_manager__get_packages_holding_permissions.invoke_obj(
    self.0,
    args,
  )
  m_package_manager__get_packages_holding_permissions.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
let m_package_manager__get_packages_holding_permissions_package_info_flags : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager", b"getPackagesHoldingPermissions", b"([Ljava/lang/String;Landroid/content/pm/PackageManager$PackageInfoFlags;)Ljava/util/List;",
  false,
)

///|
/// signature: ([Ljava/lang/String;Landroid/content/pm/PackageManager$PackageInfoFlags;)Ljava/util/List<Landroid/content/pm/PackageInfo;>;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#getPackagesHoldingPermissions(java.lang.String[],%20android.content.pm.PackageManager.PackageInfoFlags)>
pub fn[T : IsPackageManager_PackageInfoFlags] PackageManager::get_packages_holding_permissions_package_info_flags(
  self : PackageManager,
  permissions : @JniRuntime.JObjectArray[@JavaLang.JString],
  flags : T,
) -> @JavaUtil.List[PackageInfo] raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_package_manager__get_packages_holding_permissions_package_info_flags.invoke_obj_obj_obj(
    self.0,
    permissions.as_jobject(),
    flags.as_package_manager_package_info_flags().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
pub fn PackageManager::get_packages_holding_permissions_package_info_flags_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_package_manager__get_permission_group_info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager", b"getPermissionGroupInfo", b"(Ljava/lang/String;I)Landroid/content/pm/PermissionGroupInfo;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#getPermissionGroupInfo(java.lang.String,%20int)>
pub fn PackageManager::get_permission_group_info(
  self : PackageManager,
  arg0 : String,
  arg1 : Int32,
) -> PermissionGroupInfo raise @JniRuntime.JniError {
  let args = m_package_manager__get_permission_group_info.borrow_args(2)
  args.set_string(0, arg0)
  args.set_i32(1, arg1)
  let value = m_package_manager__get_permission_group_info.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_package_manager__get_permission_group_info.release_args()
  @JniRuntime.check_jni()
  match value {
    None => {
      @JniRuntime.abort_null()
      PermissionGroupInfo::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => PermissionGroupInfo::from_jobject(obj)
  }
}

///|
let m_package_manager__get_permission_info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager", b"getPermissionInfo", b"(Ljava/lang/String;I)Landroid/content/pm/PermissionInfo;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#getPermissionInfo(java.lang.String,%20int)>
pub fn PackageManager::get_permission_info(
  self : PackageManager,
  arg0 : String,
  arg1 : Int32,
) -> PermissionInfo? raise @JniRuntime.JniError {
  let args = m_package_manager__get_permission_info.borrow_args(2)
  args.set_string(0, arg0)
  args.set_i32(1, arg1)
  let value = m_package_manager__get_permission_info.invoke_obj(self.0, args)
  args.drop_locals()
  m_package_manager__get_permission_info.release_args()
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(PermissionInfo::from_jobject(obj))
  }
}

///|
let m_package_manager__get_platform_permissions_for_group : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager", b"getPlatformPermissionsForGroup", b"(Ljava/lang/String;Ljava/util/concurrent/Executor;Ljava/util/function/Consumer;)V",
  false,
)

///|
/// signature: (Ljava/lang/String;Ljava/util/concurrent/Executor;Ljava/util/function/Consumer<Ljava/util/List<Ljava/lang/String;>;>;)V
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#getPlatformPermissionsForGroup(java.lang.String,%20java.util.concurrent.Executor,%20java.util.function.Consumer)>
pub fn[T1 : @JavaUtilConcurrent.IsExecutor, T2 : @JavaUtilFunction.IsConsumer] PackageManager::get_platform_permissions_for_group(
  self : PackageManager,
  permission_group_name : String,
  executor : T1,
  callback : T2,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_package_manager__get_platform_permissions_for_group.borrow_args(
    3,
  )
  args.set_string(0, permission_group_name)
  let held1 = executor.as_executor().as_jobject()
  args.set_obj(1, held1)
  let held2 = callback.as_consumer().as_jobject()
  args.set_obj(2, held2)
  m_package_manager__get_platform_permissions_for_group.invoke_void(
    self.0,
    args,
  )
  args.drop_locals()
  m_package_manager__get_platform_permissions_for_group.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
pub fn PackageManager::get_platform_permissions_for_group_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_package_manager__get_preferred_activities : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager", b"getPreferredActivities", b"(Ljava/util/List;Ljava/util/List;Ljava/lang/String;)I",
  false,
)

///|
/// signature: (Ljava/util/List<Landroid/content/IntentFilter;>;Ljava/util/List<Landroid/content/ComponentName;>;Ljava/lang/String;)I
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#getPreferredActivities(java.util.List,%20java.util.List,%20java.lang.String)>
pub fn[T0 : @JavaUtil.IsList, T1 : @JavaUtil.IsList] PackageManager::get_preferred_activities(
  self : PackageManager,
  arg0 : T0,
  arg1 : T1,
  arg2 : String?,
) -> Int32 {
  let args = m_package_manager__get_preferred_activities.borrow_args(3)
  let held0 = arg0.as_list().as_jobject()
  args.set_obj(0, held0)
  let held1 = arg1.as_list().as_jobject()
  args.set_obj(1, held1)
  args.set_string_opt(2, arg2)
  let value = m_package_manager__get_preferred_activities.invoke_i32(
    self.0,
    args,
  )
  args.drop_locals()
  m_package_manager__get_preferred_activities.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_package_manager__get_preferred_packages : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager", b"getPreferredPackages", b"(I)Ljava/util/List;",
  false,
)

///|
/// signature: (I)Ljava/util/List<Landroid/content/pm/PackageInfo;>;
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#getPreferredPackages(int)>
pub fn PackageManager::get_preferred_packages(
  self : PackageManager,
  arg0 : Int32,
) -> @JavaUtil.List[PackageInfo] {
  let value = m_package_manager__get_preferred_packages.invoke_obj_i32(
    self.0,
    arg0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
let m_package_manager__get_property : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager", b"getProperty", b"(Ljava/lang/String;Landroid/content/ComponentName;)Landroid/content/pm/PackageManager$Property;",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#getProperty(java.lang.String,%20android.content.ComponentName)>
pub fn[T : @AndroidContent.IsComponentName] PackageManager::get_property(
  self : PackageManager,
  property_name : String,
  component : T,
) -> PackageManager_Property raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_package_manager__get_property.borrow_args(2)
  args.set_string(0, property_name)
  let held1 = component.as_component_name().as_jobject()
  args.set_obj(1, held1)
  let value = m_package_manager__get_property.invoke_obj(self.0, args)
  args.drop_locals()
  m_package_manager__get_property.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
  match value {
    None => {
      @JniRuntime.abort_null()
      PackageManager_Property::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => PackageManager_Property::from_jobject(obj)
  }
}

///|
pub fn PackageManager::get_property_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_package_manager__get_property_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager", b"getProperty", b"(Ljava/lang/String;Ljava/lang/String;)Landroid/content/pm/PackageManager$Property;",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#getProperty(java.lang.String,%20java.lang.String)>
pub fn PackageManager::get_property_string(
  self : PackageManager,
  property_name : String,
  package_name : String,
) -> PackageManager_Property raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_package_manager__get_property_string.borrow_args(2)
  args.set_string(0, property_name)
  args.set_string(1, package_name)
  let value = m_package_manager__get_property_string.invoke_obj(self.0, args)
  args.drop_locals()
  m_package_manager__get_property_string.release_args()
  @JniRuntime.check_jni()
  match value {
    None => {
      @JniRuntime.abort_null()
      PackageManager_Property::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => PackageManager_Property::from_jobject(obj)
  }
}

///|
pub fn PackageManager::get_property_string_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_package_manager__get_provider_info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager", b"getProviderInfo", b"(Landroid/content/ComponentName;I)Landroid/content/pm/ProviderInfo;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#getProviderInfo(android.content.ComponentName,%20int)>
pub fn[T : @AndroidContent.IsComponentName] PackageManager::get_provider_info(
  self : PackageManager,
  arg0 : T,
  arg1 : Int32,
) -> ProviderInfo raise @JniRuntime.JniError {
  let args = m_package_manager__get_provider_info.borrow_args(2)
  let held0 = arg0.as_component_name().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, arg1)
  let value = m_package_manager__get_provider_info.invoke_obj(self.0, args)
  m_package_manager__get_provider_info.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.check_jni()
  match value {
    None => {
      @JniRuntime.abort_null()
      ProviderInfo::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ProviderInfo::from_jobject(obj)
  }
}

///|
let m_package_manager__get_provider_info_component_info_flags : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager", b"getProviderInfo", b"(Landroid/content/ComponentName;Landroid/content/pm/PackageManager$ComponentInfoFlags;)Landroid/content/pm/ProviderInfo;",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#getProviderInfo(android.content.ComponentName,%20android.content.pm.PackageManager.ComponentInfoFlags)>
pub fn[
  T0 : @AndroidContent.IsComponentName,
  T1 : IsPackageManager_ComponentInfoFlags,
] PackageManager::get_provider_info_component_info_flags(
  self : PackageManager,
  component : T0,
  flags : T1,
) -> ProviderInfo raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_package_manager__get_provider_info_component_info_flags.invoke_obj_obj_obj(
    self.0,
    component.as_component_name().as_jobject(),
    flags.as_package_manager_component_info_flags().as_jobject(),
  )
  @JniRuntime.check_jni()
  match value {
    None => {
      @JniRuntime.abort_null()
      ProviderInfo::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ProviderInfo::from_jobject(obj)
  }
}

///|
pub fn PackageManager::get_provider_info_component_info_flags_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_package_manager__get_receiver_info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager", b"getReceiverInfo", b"(Landroid/content/ComponentName;I)Landroid/content/pm/ActivityInfo;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#getReceiverInfo(android.content.ComponentName,%20int)>
pub fn[T : @AndroidContent.IsComponentName] PackageManager::get_receiver_info(
  self : PackageManager,
  arg0 : T,
  arg1 : Int32,
) -> ActivityInfo raise @JniRuntime.JniError {
  let args = m_package_manager__get_receiver_info.borrow_args(2)
  let held0 = arg0.as_component_name().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, arg1)
  let value = m_package_manager__get_receiver_info.invoke_obj(self.0, args)
  m_package_manager__get_receiver_info.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.check_jni()
  match value {
    None => {
      @JniRuntime.abort_null()
      ActivityInfo::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ActivityInfo::from_jobject(obj)
  }
}

///|
let m_package_manager__get_receiver_info_component_info_flags : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager", b"getReceiverInfo", b"(Landroid/content/ComponentName;Landroid/content/pm/PackageManager$ComponentInfoFlags;)Landroid/content/pm/ActivityInfo;",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#getReceiverInfo(android.content.ComponentName,%20android.content.pm.PackageManager.ComponentInfoFlags)>
pub fn[
  T0 : @AndroidContent.IsComponentName,
  T1 : IsPackageManager_ComponentInfoFlags,
] PackageManager::get_receiver_info_component_info_flags(
  self : PackageManager,
  component : T0,
  flags : T1,
) -> ActivityInfo raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_package_manager__get_receiver_info_component_info_flags.invoke_obj_obj_obj(
    self.0,
    component.as_component_name().as_jobject(),
    flags.as_package_manager_component_info_flags().as_jobject(),
  )
  @JniRuntime.check_jni()
  match value {
    None => {
      @JniRuntime.abort_null()
      ActivityInfo::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ActivityInfo::from_jobject(obj)
  }
}

///|
pub fn PackageManager::get_receiver_info_component_info_flags_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_package_manager__get_resources_for_activity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager", b"getResourcesForActivity", b"(Landroid/content/ComponentName;)Landroid/content/res/Resources;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#getResourcesForActivity(android.content.ComponentName)>
pub fn[T : @AndroidContent.IsComponentName] PackageManager::get_resources_for_activity(
  self : PackageManager,
  arg0 : T,
) -> @AndroidContentRes.Resources raise @JniRuntime.JniError {
  let value = m_package_manager__get_resources_for_activity.invoke_obj_obj(
    self.0,
    arg0.as_component_name().as_jobject(),
  )
  @JniRuntime.check_jni()
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidContentRes.Resources::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidContentRes.Resources::from_jobject(obj)
  }
}

///|
let m_package_manager__get_resources_for_application : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager", b"getResourcesForApplication", b"(Landroid/content/pm/ApplicationInfo;)Landroid/content/res/Resources;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#getResourcesForApplication(android.content.pm.ApplicationInfo)>
pub fn[T : IsApplicationInfo] PackageManager::get_resources_for_application(
  self : PackageManager,
  arg0 : T,
) -> @AndroidContentRes.Resources raise @JniRuntime.JniError {
  let value = m_package_manager__get_resources_for_application.invoke_obj_obj(
    self.0,
    arg0.as_application_info().as_jobject(),
  )
  @JniRuntime.check_jni()
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidContentRes.Resources::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidContentRes.Resources::from_jobject(obj)
  }
}

///|
let m_package_manager__get_resources_for_application_configuration : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager", b"getResourcesForApplication", b"(Landroid/content/pm/ApplicationInfo;Landroid/content/res/Configuration;)Landroid/content/res/Resources;",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#getResourcesForApplication(android.content.pm.ApplicationInfo,%20android.content.res.Configuration)>
pub fn[T0 : IsApplicationInfo, T1 : @AndroidContentRes.IsConfiguration] PackageManager::get_resources_for_application_configuration(
  self : PackageManager,
  app : T0,
  configuration : T1?,
) -> @AndroidContentRes.Resources raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let held1 = match configuration {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_configuration().as_jobject()
  }
  let value = m_package_manager__get_resources_for_application_configuration.invoke_obj_obj_obj(
    self.0,
    app.as_application_info().as_jobject(),
    held1,
  )
  @JniRuntime.check_jni()
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidContentRes.Resources::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidContentRes.Resources::from_jobject(obj)
  }
}

///|
pub fn PackageManager::get_resources_for_application_configuration_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_package_manager__get_resources_for_application_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager", b"getResourcesForApplication", b"(Ljava/lang/String;)Landroid/content/res/Resources;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#getResourcesForApplication(java.lang.String)>
pub fn PackageManager::get_resources_for_application_string(
  self : PackageManager,
  arg0 : String,
) -> @AndroidContentRes.Resources raise @JniRuntime.JniError {
  let args = m_package_manager__get_resources_for_application_string.borrow_args(
    1,
  )
  args.set_string(0, arg0)
  let value = m_package_manager__get_resources_for_application_string.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_package_manager__get_resources_for_application_string.release_args()
  @JniRuntime.check_jni()
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidContentRes.Resources::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidContentRes.Resources::from_jobject(obj)
  }
}

///|
let m_package_manager__get_service_info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager", b"getServiceInfo", b"(Landroid/content/ComponentName;I)Landroid/content/pm/ServiceInfo;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#getServiceInfo(android.content.ComponentName,%20int)>
pub fn[T : @AndroidContent.IsComponentName] PackageManager::get_service_info(
  self : PackageManager,
  arg0 : T,
  arg1 : Int32,
) -> ServiceInfo raise @JniRuntime.JniError {
  let args = m_package_manager__get_service_info.borrow_args(2)
  let held0 = arg0.as_component_name().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, arg1)
  let value = m_package_manager__get_service_info.invoke_obj(self.0, args)
  m_package_manager__get_service_info.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.check_jni()
  match value {
    None => {
      @JniRuntime.abort_null()
      ServiceInfo::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ServiceInfo::from_jobject(obj)
  }
}

///|
let m_package_manager__get_service_info_component_info_flags : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager", b"getServiceInfo", b"(Landroid/content/ComponentName;Landroid/content/pm/PackageManager$ComponentInfoFlags;)Landroid/content/pm/ServiceInfo;",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#getServiceInfo(android.content.ComponentName,%20android.content.pm.PackageManager.ComponentInfoFlags)>
pub fn[
  T0 : @AndroidContent.IsComponentName,
  T1 : IsPackageManager_ComponentInfoFlags,
] PackageManager::get_service_info_component_info_flags(
  self : PackageManager,
  component : T0,
  flags : T1,
) -> ServiceInfo raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_package_manager__get_service_info_component_info_flags.invoke_obj_obj_obj(
    self.0,
    component.as_component_name().as_jobject(),
    flags.as_package_manager_component_info_flags().as_jobject(),
  )
  @JniRuntime.check_jni()
  match value {
    None => {
      @JniRuntime.abort_null()
      ServiceInfo::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ServiceInfo::from_jobject(obj)
  }
}

///|
pub fn PackageManager::get_service_info_component_info_flags_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_package_manager__get_shared_libraries : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager", b"getSharedLibraries", b"(I)Ljava/util/List;",
  false,
)

///|
/// signature: (I)Ljava/util/List<Landroid/content/pm/SharedLibraryInfo;>;
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#getSharedLibraries(int)>
pub fn PackageManager::get_shared_libraries(
  self : PackageManager,
  arg0 : Int32,
) -> @JavaUtil.List[SharedLibraryInfo] {
  let value = m_package_manager__get_shared_libraries.invoke_obj_i32(
    self.0,
    arg0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
let m_package_manager__get_shared_libraries_package_info_flags : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager", b"getSharedLibraries", b"(Landroid/content/pm/PackageManager$PackageInfoFlags;)Ljava/util/List;",
  false,
)

///|
/// signature: (Landroid/content/pm/PackageManager$PackageInfoFlags;)Ljava/util/List<Landroid/content/pm/SharedLibraryInfo;>;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#getSharedLibraries(android.content.pm.PackageManager.PackageInfoFlags)>
pub fn[T : IsPackageManager_PackageInfoFlags] PackageManager::get_shared_libraries_package_info_flags(
  self : PackageManager,
  flags : T,
) -> @JavaUtil.List[SharedLibraryInfo] raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_package_manager__get_shared_libraries_package_info_flags.invoke_obj_obj(
    self.0,
    flags.as_package_manager_package_info_flags().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
pub fn PackageManager::get_shared_libraries_package_info_flags_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_package_manager__get_synthetic_app_details_activity_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager", b"getSyntheticAppDetailsActivityEnabled",
  b"(Ljava/lang/String;)Z", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#getSyntheticAppDetailsActivityEnabled(java.lang.String)>
pub fn PackageManager::get_synthetic_app_details_activity_enabled(
  self : PackageManager,
  package_name : String,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_package_manager__get_synthetic_app_details_activity_enabled.borrow_args(
    1,
  )
  args.set_string(0, package_name)
  let value = m_package_manager__get_synthetic_app_details_activity_enabled.invoke_bool(
    self.0,
    args,
  )
  args.drop_locals()
  m_package_manager__get_synthetic_app_details_activity_enabled.release_args()
  value
}

///|
pub fn PackageManager::get_synthetic_app_details_activity_enabled_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_package_manager__get_target_sdk_version : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager", b"getTargetSdkVersion", b"(Ljava/lang/String;)I",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#getTargetSdkVersion(java.lang.String)>
pub fn PackageManager::get_target_sdk_version(
  self : PackageManager,
  package_name : String,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_package_manager__get_target_sdk_version.borrow_args(1)
  args.set_string(0, package_name)
  let value = m_package_manager__get_target_sdk_version.invoke_i32(self.0, args)
  args.drop_locals()
  m_package_manager__get_target_sdk_version.release_args()
  @JniRuntime.check_jni()
  value
}

///|
pub fn PackageManager::get_target_sdk_version_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_package_manager__get_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager", b"getText", b"(Ljava/lang/String;ILandroid/content/pm/ApplicationInfo;)Ljava/lang/CharSequence;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#getText(java.lang.String,%20int,%20android.content.pm.ApplicationInfo)>
pub fn[T : IsApplicationInfo] PackageManager::get_text(
  self : PackageManager,
  arg0 : String,
  arg1 : Int32,
  arg2 : T?,
) -> @JavaLang.CharSequence? {
  let args = m_package_manager__get_text.borrow_args(3)
  args.set_string(0, arg0)
  args.set_i32(1, arg1)
  let held2 = match arg2 {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_application_info().as_jobject()
  }
  args.set_obj(2, held2)
  let value = m_package_manager__get_text.invoke_obj(self.0, args)
  args.drop_locals()
  m_package_manager__get_text.release_args()
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_package_manager__get_user_badged_drawable_for_density : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager", b"getUserBadgedDrawableForDensity", b"(Landroid/graphics/drawable/Drawable;Landroid/os/UserHandle;Landroid/graphics/Rect;I)Landroid/graphics/drawable/Drawable;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#getUserBadgedDrawableForDensity(android.graphics.drawable.Drawable,%20android.os.UserHandle,%20android.graphics.Rect,%20int)>
pub fn[
  T0 : @AndroidGraphicsDrawable.IsDrawable,
  T1 : @AndroidOs.IsUserHandle,
  T2 : @AndroidGraphics.IsRect,
] PackageManager::get_user_badged_drawable_for_density(
  self : PackageManager,
  arg0 : T0,
  arg1 : T1,
  arg2 : T2?,
  arg3 : Int32,
) -> @AndroidGraphicsDrawable.Drawable {
  let args = m_package_manager__get_user_badged_drawable_for_density.borrow_args(
    4,
  )
  let held0 = arg0.as_drawable().as_jobject()
  args.set_obj(0, held0)
  let held1 = arg1.as_user_handle().as_jobject()
  args.set_obj(1, held1)
  let held2 = match arg2 {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_rect().as_jobject()
  }
  args.set_obj(2, held2)
  args.set_i32(3, arg3)
  let value = m_package_manager__get_user_badged_drawable_for_density.invoke_obj(
    self.0,
    args,
  )
  m_package_manager__get_user_badged_drawable_for_density.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidGraphicsDrawable.Drawable::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidGraphicsDrawable.Drawable::from_jobject(obj)
  }
}

///|
let m_package_manager__get_user_badged_icon : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager", b"getUserBadgedIcon", b"(Landroid/graphics/drawable/Drawable;Landroid/os/UserHandle;)Landroid/graphics/drawable/Drawable;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#getUserBadgedIcon(android.graphics.drawable.Drawable,%20android.os.UserHandle)>
pub fn[T0 : @AndroidGraphicsDrawable.IsDrawable, T1 : @AndroidOs.IsUserHandle] PackageManager::get_user_badged_icon(
  self : PackageManager,
  arg0 : T0,
  arg1 : T1,
) -> @AndroidGraphicsDrawable.Drawable {
  let value = m_package_manager__get_user_badged_icon.invoke_obj_obj_obj(
    self.0,
    arg0.as_drawable().as_jobject(),
    arg1.as_user_handle().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidGraphicsDrawable.Drawable::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidGraphicsDrawable.Drawable::from_jobject(obj)
  }
}

///|
let m_package_manager__get_user_badged_label : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager", b"getUserBadgedLabel", b"(Ljava/lang/CharSequence;Landroid/os/UserHandle;)Ljava/lang/CharSequence;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#getUserBadgedLabel(java.lang.CharSequence,%20android.os.UserHandle)>
pub fn[T0 : @JavaLang.ToCharSequence, T1 : @AndroidOs.IsUserHandle] PackageManager::get_user_badged_label(
  self : PackageManager,
  arg0 : T0,
  arg1 : T1,
) -> @JavaLang.CharSequence {
  let value = m_package_manager__get_user_badged_label.invoke_obj_obj_obj(
    self.0,
    arg0.to_char_sequence(),
    arg1.as_user_handle().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaLang.CharSequence::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaLang.CharSequence::from_jobject(obj)
  }
}

///|
let m_package_manager__get_whitelisted_restricted_permissions : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager", b"getWhitelistedRestrictedPermissions", b"(Ljava/lang/String;I)Ljava/util/Set;",
  false,
)

///|
/// signature: (Ljava/lang/String;I)Ljava/util/Set<Ljava/lang/String;>;
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#getWhitelistedRestrictedPermissions(java.lang.String,%20int)>
pub fn PackageManager::get_whitelisted_restricted_permissions(
  self : PackageManager,
  package_name : String,
  whitelist_flag : Int32,
) -> @JavaUtil.Set[@JavaLang.JString] raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_package_manager__get_whitelisted_restricted_permissions.borrow_args(
    2,
  )
  args.set_string(0, package_name)
  args.set_i32(1, whitelist_flag)
  let value = m_package_manager__get_whitelisted_restricted_permissions.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_package_manager__get_whitelisted_restricted_permissions.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.Set::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.Set::from_jobject(obj)
  }
}

///|
pub fn PackageManager::get_whitelisted_restricted_permissions_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_package_manager__get_xml : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager", b"getXml", b"(Ljava/lang/String;ILandroid/content/pm/ApplicationInfo;)Landroid/content/res/XmlResourceParser;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#getXml(java.lang.String,%20int,%20android.content.pm.ApplicationInfo)>
pub fn[T : IsApplicationInfo] PackageManager::get_xml(
  self : PackageManager,
  arg0 : String,
  arg1 : Int32,
  arg2 : T?,
) -> @AndroidContentRes.XmlResourceParser? {
  let args = m_package_manager__get_xml.borrow_args(3)
  args.set_string(0, arg0)
  args.set_i32(1, arg1)
  let held2 = match arg2 {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_application_info().as_jobject()
  }
  args.set_obj(2, held2)
  let value = m_package_manager__get_xml.invoke_obj(self.0, args)
  args.drop_locals()
  m_package_manager__get_xml.release_args()
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(@AndroidContentRes.XmlResourceParser::from_jobject(obj))
  }
}

///|
let m_package_manager__has_signing_certificate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager", b"hasSigningCertificate", b"(Ljava/lang/String;[BI)Z",
  false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#hasSigningCertificate(java.lang.String,%20byte[],%20int)>
pub fn PackageManager::has_signing_certificate(
  self : PackageManager,
  package_name : String,
  certificate : @JniRuntime.JByteArray,
  type_ : Int32,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let args = m_package_manager__has_signing_certificate.borrow_args(3)
  args.set_string(0, package_name)
  let held1 = certificate.as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, type_)
  let value = m_package_manager__has_signing_certificate.invoke_bool(
    self.0,
    args,
  )
  args.drop_locals()
  m_package_manager__has_signing_certificate.release_args()
  @JniRuntime.keepalive(held1)
  value
}

///|
pub fn PackageManager::has_signing_certificate_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_package_manager__has_signing_certificate_int_array_byte_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager", b"hasSigningCertificate", b"(I[BI)Z", false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#hasSigningCertificate(int,%20byte[],%20int)>
pub fn PackageManager::has_signing_certificate_int_array_byte_int(
  self : PackageManager,
  uid : Int32,
  certificate : @JniRuntime.JByteArray,
  type_ : Int32,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let args = m_package_manager__has_signing_certificate_int_array_byte_int.borrow_args(
    3,
  )
  args.set_i32(0, uid)
  let held1 = certificate.as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, type_)
  let value = m_package_manager__has_signing_certificate_int_array_byte_int.invoke_bool(
    self.0,
    args,
  )
  m_package_manager__has_signing_certificate_int_array_byte_int.release_args()
  @JniRuntime.keepalive(held1)
  value
}

///|
pub fn PackageManager::has_signing_certificate_int_array_byte_int_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_package_manager__has_system_feature : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager", b"hasSystemFeature", b"(Ljava/lang/String;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#hasSystemFeature(java.lang.String)>
pub fn PackageManager::has_system_feature(
  self : PackageManager,
  arg0 : String,
) -> Bool {
  let args = m_package_manager__has_system_feature.borrow_args(1)
  args.set_string(0, arg0)
  let value = m_package_manager__has_system_feature.invoke_bool(self.0, args)
  args.drop_locals()
  m_package_manager__has_system_feature.release_args()
  value
}

///|
let m_package_manager__has_system_feature_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager", b"hasSystemFeature", b"(Ljava/lang/String;I)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#hasSystemFeature(java.lang.String,%20int)>
pub fn PackageManager::has_system_feature_int(
  self : PackageManager,
  arg0 : String,
  arg1 : Int32,
) -> Bool {
  let args = m_package_manager__has_system_feature_int.borrow_args(2)
  args.set_string(0, arg0)
  args.set_i32(1, arg1)
  let value = m_package_manager__has_system_feature_int.invoke_bool(
    self.0,
    args,
  )
  args.drop_locals()
  m_package_manager__has_system_feature_int.release_args()
  value
}

///|
let m_package_manager__instant_app_cookie : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager", b"getInstantAppCookie", b"()[B", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#getInstantAppCookie()>
pub fn PackageManager::instant_app_cookie(
  self : PackageManager,
) -> @JniRuntime.JByteArray {
  let value = m_package_manager__instant_app_cookie.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JByteArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JByteArray::from_jobject(obj)
  }
}

///|
let m_package_manager__instant_app_cookie_max_bytes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager", b"getInstantAppCookieMaxBytes", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#getInstantAppCookieMaxBytes()>
pub fn PackageManager::instant_app_cookie_max_bytes(
  self : PackageManager,
) -> Int32 {
  let value = m_package_manager__instant_app_cookie_max_bytes.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_package_manager__is_app_archivable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager", b"isAppArchivable", b"(Ljava/lang/String;)Z",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#isAppArchivable(java.lang.String)>
pub fn PackageManager::is_app_archivable(
  self : PackageManager,
  package_name : String,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_package_manager__is_app_archivable.borrow_args(1)
  args.set_string(0, package_name)
  let value = m_package_manager__is_app_archivable.invoke_bool(self.0, args)
  args.drop_locals()
  m_package_manager__is_app_archivable.release_args()
  @JniRuntime.check_jni()
  value
}

///|
pub fn PackageManager::is_app_archivable_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_package_manager__is_auto_revoke_whitelisted : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager", b"isAutoRevokeWhitelisted", b"()Z", false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#isAutoRevokeWhitelisted()>
pub fn PackageManager::is_auto_revoke_whitelisted(
  self : PackageManager,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_package_manager__is_auto_revoke_whitelisted.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn PackageManager::is_auto_revoke_whitelisted_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_package_manager__is_auto_revoke_whitelisted_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager", b"isAutoRevokeWhitelisted", b"(Ljava/lang/String;)Z",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#isAutoRevokeWhitelisted(java.lang.String)>
pub fn PackageManager::is_auto_revoke_whitelisted_string(
  self : PackageManager,
  package_name : String,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_package_manager__is_auto_revoke_whitelisted_string.borrow_args(1)
  args.set_string(0, package_name)
  let value = m_package_manager__is_auto_revoke_whitelisted_string.invoke_bool(
    self.0,
    args,
  )
  args.drop_locals()
  m_package_manager__is_auto_revoke_whitelisted_string.release_args()
  value
}

///|
pub fn PackageManager::is_auto_revoke_whitelisted_string_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_package_manager__is_default_application_icon : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager", b"isDefaultApplicationIcon", b"(Landroid/graphics/drawable/Drawable;)Z",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#isDefaultApplicationIcon(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] PackageManager::is_default_application_icon(
  self : PackageManager,
  drawable : T,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_package_manager__is_default_application_icon.invoke_bool_obj(
    self.0,
    drawable.as_drawable().as_jobject(),
  )
  value
}

///|
pub fn PackageManager::is_default_application_icon_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_package_manager__is_device_upgrading : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager", b"isDeviceUpgrading", b"()Z", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#isDeviceUpgrading()>
pub fn PackageManager::is_device_upgrading(
  self : PackageManager,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_package_manager__is_device_upgrading.invoke_bool_0(self.0)
  value
}

///|
pub fn PackageManager::is_device_upgrading_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_package_manager__is_instant_app : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager", b"isInstantApp", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#isInstantApp()>
pub fn PackageManager::is_instant_app(self : PackageManager) -> Bool {
  let value = m_package_manager__is_instant_app.invoke_bool_0(self.0)
  value
}

///|
let m_package_manager__is_instant_app_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager", b"isInstantApp", b"(Ljava/lang/String;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#isInstantApp(java.lang.String)>
pub fn PackageManager::is_instant_app_string(
  self : PackageManager,
  arg0 : String,
) -> Bool {
  let args = m_package_manager__is_instant_app_string.borrow_args(1)
  args.set_string(0, arg0)
  let value = m_package_manager__is_instant_app_string.invoke_bool(self.0, args)
  args.drop_locals()
  m_package_manager__is_instant_app_string.release_args()
  value
}

///|
let m_package_manager__is_package_stopped : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager", b"isPackageStopped", b"(Ljava/lang/String;)Z",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#isPackageStopped(java.lang.String)>
pub fn PackageManager::is_package_stopped(
  self : PackageManager,
  package_name : String,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_package_manager__is_package_stopped.borrow_args(1)
  args.set_string(0, package_name)
  let value = m_package_manager__is_package_stopped.invoke_bool(self.0, args)
  args.drop_locals()
  m_package_manager__is_package_stopped.release_args()
  @JniRuntime.check_jni()
  value
}

///|
pub fn PackageManager::is_package_stopped_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_package_manager__is_package_suspended : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager", b"isPackageSuspended", b"()Z", false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#isPackageSuspended()>
pub fn PackageManager::is_package_suspended(
  self : PackageManager,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_package_manager__is_package_suspended.invoke_bool_0(self.0)
  value
}

///|
pub fn PackageManager::is_package_suspended_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_package_manager__is_package_suspended_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager", b"isPackageSuspended", b"(Ljava/lang/String;)Z",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#isPackageSuspended(java.lang.String)>
pub fn PackageManager::is_package_suspended_string(
  self : PackageManager,
  package_name : String,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_package_manager__is_package_suspended_string.borrow_args(1)
  args.set_string(0, package_name)
  let value = m_package_manager__is_package_suspended_string.invoke_bool(
    self.0,
    args,
  )
  args.drop_locals()
  m_package_manager__is_package_suspended_string.release_args()
  @JniRuntime.check_jni()
  value
}

///|
pub fn PackageManager::is_package_suspended_string_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_package_manager__is_permission_revoked_by_policy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager", b"isPermissionRevokedByPolicy", b"(Ljava/lang/String;Ljava/lang/String;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#isPermissionRevokedByPolicy(java.lang.String,%20java.lang.String)>
pub fn PackageManager::is_permission_revoked_by_policy(
  self : PackageManager,
  arg0 : String,
  arg1 : String,
) -> Bool {
  let args = m_package_manager__is_permission_revoked_by_policy.borrow_args(2)
  args.set_string(0, arg0)
  args.set_string(1, arg1)
  let value = m_package_manager__is_permission_revoked_by_policy.invoke_bool(
    self.0,
    args,
  )
  args.drop_locals()
  m_package_manager__is_permission_revoked_by_policy.release_args()
  value
}

///|
let m_package_manager__is_safe_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager", b"isSafeMode", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#isSafeMode()>
pub fn PackageManager::is_safe_mode(self : PackageManager) -> Bool {
  let value = m_package_manager__is_safe_mode.invoke_bool_0(self.0)
  value
}

///|
let m_package_manager__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#PackageManager()>
pub fn PackageManager::new() -> PackageManager {
  let made = m_package_manager__new.invoke_new_0()
  match made {
    Some(obj) => PackageManager::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PackageManager::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_package_manager__package_installer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager", b"getPackageInstaller", b"()Landroid/content/pm/PackageInstaller;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#getPackageInstaller()>
pub fn PackageManager::package_installer(
  self : PackageManager,
) -> PackageInstaller {
  let value = m_package_manager__package_installer.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      PackageInstaller::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => PackageInstaller::from_jobject(obj)
  }
}

///|
let m_package_manager__parse_android_manifest : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager", b"parseAndroidManifest", b"(Ljava/io/File;Ljava/util/function/Function;)Ljava/lang/Object;",
  false,
)

///|
/// signature: <T:Ljava/lang/Object;>(Ljava/io/File;Ljava/util/function/Function<Landroid/content/res/XmlResourceParser;TT;>;)TT;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#parseAndroidManifest(java.io.File,%20java.util.function.Function)>
pub fn[T : @JniRuntime.JavaObject, W : @JavaIo.IsFile] PackageManager::parse_android_manifest(
  self : PackageManager,
  apk_file : W,
  parser_function : @JavaUtilFunction.Function[
    @AndroidContentRes.XmlResourceParser,
    T,
  ],
) -> T? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_package_manager__parse_android_manifest.invoke_obj_obj_obj(
    self.0,
    apk_file.as_file().as_jobject(),
    parser_function.as_jobject(),
  )
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(T::from_jobject(obj))
  }
}

///|
pub fn PackageManager::parse_android_manifest_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_package_manager__query_activity_property : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager", b"queryActivityProperty", b"(Ljava/lang/String;)Ljava/util/List;",
  false,
)

///|
/// signature: (Ljava/lang/String;)Ljava/util/List<Landroid/content/pm/PackageManager$Property;>;
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#queryActivityProperty(java.lang.String)>
pub fn PackageManager::query_activity_property(
  self : PackageManager,
  property_name : String,
) -> @JavaUtil.List[PackageManager_Property] raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_package_manager__query_activity_property.borrow_args(1)
  args.set_string(0, property_name)
  let value = m_package_manager__query_activity_property.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_package_manager__query_activity_property.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
pub fn PackageManager::query_activity_property_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_package_manager__query_application_property : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager", b"queryApplicationProperty", b"(Ljava/lang/String;)Ljava/util/List;",
  false,
)

///|
/// signature: (Ljava/lang/String;)Ljava/util/List<Landroid/content/pm/PackageManager$Property;>;
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#queryApplicationProperty(java.lang.String)>
pub fn PackageManager::query_application_property(
  self : PackageManager,
  property_name : String,
) -> @JavaUtil.List[PackageManager_Property] raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_package_manager__query_application_property.borrow_args(1)
  args.set_string(0, property_name)
  let value = m_package_manager__query_application_property.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_package_manager__query_application_property.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
pub fn PackageManager::query_application_property_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_package_manager__query_broadcast_receivers : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager", b"queryBroadcastReceivers", b"(Landroid/content/Intent;I)Ljava/util/List;",
  false,
)

///|
/// signature: (Landroid/content/Intent;I)Ljava/util/List<Landroid/content/pm/ResolveInfo;>;
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#queryBroadcastReceivers(android.content.Intent,%20int)>
pub fn[T : @AndroidContent.IsIntent] PackageManager::query_broadcast_receivers(
  self : PackageManager,
  arg0 : T,
  arg1 : Int32,
) -> @JavaUtil.List[ResolveInfo] {
  let args = m_package_manager__query_broadcast_receivers.borrow_args(2)
  let held0 = arg0.as_intent().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, arg1)
  let value = m_package_manager__query_broadcast_receivers.invoke_obj(
    self.0,
    args,
  )
  m_package_manager__query_broadcast_receivers.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
let m_package_manager__query_broadcast_receivers_resolve_info_flags : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager", b"queryBroadcastReceivers", b"(Landroid/content/Intent;Landroid/content/pm/PackageManager$ResolveInfoFlags;)Ljava/util/List;",
  false,
)

///|
/// signature: (Landroid/content/Intent;Landroid/content/pm/PackageManager$ResolveInfoFlags;)Ljava/util/List<Landroid/content/pm/ResolveInfo;>;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#queryBroadcastReceivers(android.content.Intent,%20android.content.pm.PackageManager.ResolveInfoFlags)>
pub fn[T0 : @AndroidContent.IsIntent, T1 : IsPackageManager_ResolveInfoFlags] PackageManager::query_broadcast_receivers_resolve_info_flags(
  self : PackageManager,
  intent : T0,
  flags : T1,
) -> @JavaUtil.List[ResolveInfo] raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_package_manager__query_broadcast_receivers_resolve_info_flags.invoke_obj_obj_obj(
    self.0,
    intent.as_intent().as_jobject(),
    flags.as_package_manager_resolve_info_flags().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
pub fn PackageManager::query_broadcast_receivers_resolve_info_flags_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_package_manager__query_content_providers : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager", b"queryContentProviders", b"(Ljava/lang/String;II)Ljava/util/List;",
  false,
)

///|
/// signature: (Ljava/lang/String;II)Ljava/util/List<Landroid/content/pm/ProviderInfo;>;
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#queryContentProviders(java.lang.String,%20int,%20int)>
pub fn PackageManager::query_content_providers(
  self : PackageManager,
  arg0 : String?,
  arg1 : Int32,
  arg2 : Int32,
) -> @JavaUtil.List[ProviderInfo] {
  let args = m_package_manager__query_content_providers.borrow_args(3)
  args.set_string_opt(0, arg0)
  args.set_i32(1, arg1)
  args.set_i32(2, arg2)
  let value = m_package_manager__query_content_providers.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_package_manager__query_content_providers.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
let m_package_manager__query_content_providers_component_info_flags : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager", b"queryContentProviders", b"(Ljava/lang/String;ILandroid/content/pm/PackageManager$ComponentInfoFlags;)Ljava/util/List;",
  false,
)

///|
/// signature: (Ljava/lang/String;ILandroid/content/pm/PackageManager$ComponentInfoFlags;)Ljava/util/List<Landroid/content/pm/ProviderInfo;>;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#queryContentProviders(java.lang.String,%20int,%20android.content.pm.PackageManager.ComponentInfoFlags)>
pub fn[T : IsPackageManager_ComponentInfoFlags] PackageManager::query_content_providers_component_info_flags(
  self : PackageManager,
  process_name : String?,
  uid : Int32,
  flags : T,
) -> @JavaUtil.List[ProviderInfo] raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_package_manager__query_content_providers_component_info_flags.borrow_args(
    3,
  )
  args.set_string_opt(0, process_name)
  args.set_i32(1, uid)
  let held2 = flags.as_package_manager_component_info_flags().as_jobject()
  args.set_obj(2, held2)
  let value = m_package_manager__query_content_providers_component_info_flags.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_package_manager__query_content_providers_component_info_flags.release_args()
  @JniRuntime.keepalive(held2)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
pub fn PackageManager::query_content_providers_component_info_flags_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_package_manager__query_instrumentation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager", b"queryInstrumentation", b"(Ljava/lang/String;I)Ljava/util/List;",
  false,
)

///|
/// signature: (Ljava/lang/String;I)Ljava/util/List<Landroid/content/pm/InstrumentationInfo;>;
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#queryInstrumentation(java.lang.String,%20int)>
pub fn PackageManager::query_instrumentation(
  self : PackageManager,
  arg0 : String,
  arg1 : Int32,
) -> @JavaUtil.List[InstrumentationInfo] {
  let args = m_package_manager__query_instrumentation.borrow_args(2)
  args.set_string(0, arg0)
  args.set_i32(1, arg1)
  let value = m_package_manager__query_instrumentation.invoke_obj(self.0, args)
  args.drop_locals()
  m_package_manager__query_instrumentation.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
let m_package_manager__query_intent_activities : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager", b"queryIntentActivities", b"(Landroid/content/Intent;I)Ljava/util/List;",
  false,
)

///|
/// signature: (Landroid/content/Intent;I)Ljava/util/List<Landroid/content/pm/ResolveInfo;>;
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#queryIntentActivities(android.content.Intent,%20int)>
pub fn[T : @AndroidContent.IsIntent] PackageManager::query_intent_activities(
  self : PackageManager,
  arg0 : T,
  arg1 : Int32,
) -> @JavaUtil.List[ResolveInfo] {
  let args = m_package_manager__query_intent_activities.borrow_args(2)
  let held0 = arg0.as_intent().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, arg1)
  let value = m_package_manager__query_intent_activities.invoke_obj(
    self.0,
    args,
  )
  m_package_manager__query_intent_activities.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
let m_package_manager__query_intent_activities_resolve_info_flags : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager", b"queryIntentActivities", b"(Landroid/content/Intent;Landroid/content/pm/PackageManager$ResolveInfoFlags;)Ljava/util/List;",
  false,
)

///|
/// signature: (Landroid/content/Intent;Landroid/content/pm/PackageManager$ResolveInfoFlags;)Ljava/util/List<Landroid/content/pm/ResolveInfo;>;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#queryIntentActivities(android.content.Intent,%20android.content.pm.PackageManager.ResolveInfoFlags)>
pub fn[T0 : @AndroidContent.IsIntent, T1 : IsPackageManager_ResolveInfoFlags] PackageManager::query_intent_activities_resolve_info_flags(
  self : PackageManager,
  intent : T0,
  flags : T1,
) -> @JavaUtil.List[ResolveInfo] raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_package_manager__query_intent_activities_resolve_info_flags.invoke_obj_obj_obj(
    self.0,
    intent.as_intent().as_jobject(),
    flags.as_package_manager_resolve_info_flags().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
pub fn PackageManager::query_intent_activities_resolve_info_flags_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_package_manager__query_intent_activity_options : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager", b"queryIntentActivityOptions", b"(Landroid/content/ComponentName;[Landroid/content/Intent;Landroid/content/Intent;I)Ljava/util/List;",
  false,
)

///|
/// signature: (Landroid/content/ComponentName;[Landroid/content/Intent;Landroid/content/Intent;I)Ljava/util/List<Landroid/content/pm/ResolveInfo;>;
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#queryIntentActivityOptions(android.content.ComponentName,%20android.content.Intent[],%20android.content.Intent,%20int)>
pub fn[T0 : @AndroidContent.IsComponentName, T2 : @AndroidContent.IsIntent] PackageManager::query_intent_activity_options(
  self : PackageManager,
  arg0 : T0?,
  arg1 : @JniRuntime.JObjectArray[@AndroidContent.Intent]?,
  arg2 : T2,
  arg3 : Int32,
) -> @JavaUtil.List[ResolveInfo] {
  let args = m_package_manager__query_intent_activity_options.borrow_args(4)
  let held0 = match arg0 {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_component_name().as_jobject()
  }
  args.set_obj(0, held0)
  let held1 = match arg1 {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(1, held1)
  let held2 = arg2.as_intent().as_jobject()
  args.set_obj(2, held2)
  args.set_i32(3, arg3)
  let value = m_package_manager__query_intent_activity_options.invoke_obj(
    self.0,
    args,
  )
  m_package_manager__query_intent_activity_options.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
let m_package_manager__query_intent_activity_options_list_intent_resolve_info_flags : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager", b"queryIntentActivityOptions", b"(Landroid/content/ComponentName;Ljava/util/List;Landroid/content/Intent;Landroid/content/pm/PackageManager$ResolveInfoFlags;)Ljava/util/List;",
  false,
)

///|
/// signature: (Landroid/content/ComponentName;Ljava/util/List<Landroid/content/Intent;>;Landroid/content/Intent;Landroid/content/pm/PackageManager$ResolveInfoFlags;)Ljava/util/List<Landroid/content/pm/ResolveInfo;>;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#queryIntentActivityOptions(android.content.ComponentName,%20java.util.List,%20android.content.Intent,%20android.content.pm.PackageManager.ResolveInfoFlags)>
pub fn[
  T0 : @AndroidContent.IsComponentName,
  T1 : @JavaUtil.IsList,
  T2 : @AndroidContent.IsIntent,
  T3 : IsPackageManager_ResolveInfoFlags,
] PackageManager::query_intent_activity_options_list_intent_resolve_info_flags(
  self : PackageManager,
  caller : T0?,
  specifics : T1?,
  intent : T2,
  flags : T3,
) -> @JavaUtil.List[ResolveInfo] raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_package_manager__query_intent_activity_options_list_intent_resolve_info_flags.borrow_args(
    4,
  )
  let held0 = match caller {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_component_name().as_jobject()
  }
  args.set_obj(0, held0)
  let held1 = match specifics {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_list().as_jobject()
  }
  args.set_obj(1, held1)
  let held2 = intent.as_intent().as_jobject()
  args.set_obj(2, held2)
  let held3 = flags.as_package_manager_resolve_info_flags().as_jobject()
  args.set_obj(3, held3)
  let value = m_package_manager__query_intent_activity_options_list_intent_resolve_info_flags.invoke_obj(
    self.0,
    args,
  )
  m_package_manager__query_intent_activity_options_list_intent_resolve_info_flags.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
pub fn PackageManager::query_intent_activity_options_list_intent_resolve_info_flags_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_package_manager__query_intent_content_providers : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager", b"queryIntentContentProviders", b"(Landroid/content/Intent;I)Ljava/util/List;",
  false,
)

///|
/// signature: (Landroid/content/Intent;I)Ljava/util/List<Landroid/content/pm/ResolveInfo;>;
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#queryIntentContentProviders(android.content.Intent,%20int)>
pub fn[T : @AndroidContent.IsIntent] PackageManager::query_intent_content_providers(
  self : PackageManager,
  arg0 : T,
  arg1 : Int32,
) -> @JavaUtil.List[ResolveInfo] {
  let args = m_package_manager__query_intent_content_providers.borrow_args(2)
  let held0 = arg0.as_intent().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, arg1)
  let value = m_package_manager__query_intent_content_providers.invoke_obj(
    self.0,
    args,
  )
  m_package_manager__query_intent_content_providers.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
let m_package_manager__query_intent_content_providers_resolve_info_flags : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager", b"queryIntentContentProviders", b"(Landroid/content/Intent;Landroid/content/pm/PackageManager$ResolveInfoFlags;)Ljava/util/List;",
  false,
)

///|
/// signature: (Landroid/content/Intent;Landroid/content/pm/PackageManager$ResolveInfoFlags;)Ljava/util/List<Landroid/content/pm/ResolveInfo;>;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#queryIntentContentProviders(android.content.Intent,%20android.content.pm.PackageManager.ResolveInfoFlags)>
pub fn[T0 : @AndroidContent.IsIntent, T1 : IsPackageManager_ResolveInfoFlags] PackageManager::query_intent_content_providers_resolve_info_flags(
  self : PackageManager,
  intent : T0,
  flags : T1,
) -> @JavaUtil.List[ResolveInfo] raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_package_manager__query_intent_content_providers_resolve_info_flags.invoke_obj_obj_obj(
    self.0,
    intent.as_intent().as_jobject(),
    flags.as_package_manager_resolve_info_flags().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
pub fn PackageManager::query_intent_content_providers_resolve_info_flags_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_package_manager__query_intent_services : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager", b"queryIntentServices", b"(Landroid/content/Intent;I)Ljava/util/List;",
  false,
)

///|
/// signature: (Landroid/content/Intent;I)Ljava/util/List<Landroid/content/pm/ResolveInfo;>;
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#queryIntentServices(android.content.Intent,%20int)>
pub fn[T : @AndroidContent.IsIntent] PackageManager::query_intent_services(
  self : PackageManager,
  arg0 : T,
  arg1 : Int32,
) -> @JavaUtil.List[ResolveInfo] {
  let args = m_package_manager__query_intent_services.borrow_args(2)
  let held0 = arg0.as_intent().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, arg1)
  let value = m_package_manager__query_intent_services.invoke_obj(self.0, args)
  m_package_manager__query_intent_services.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
let m_package_manager__query_intent_services_resolve_info_flags : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager", b"queryIntentServices", b"(Landroid/content/Intent;Landroid/content/pm/PackageManager$ResolveInfoFlags;)Ljava/util/List;",
  false,
)

///|
/// signature: (Landroid/content/Intent;Landroid/content/pm/PackageManager$ResolveInfoFlags;)Ljava/util/List<Landroid/content/pm/ResolveInfo;>;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#queryIntentServices(android.content.Intent,%20android.content.pm.PackageManager.ResolveInfoFlags)>
pub fn[T0 : @AndroidContent.IsIntent, T1 : IsPackageManager_ResolveInfoFlags] PackageManager::query_intent_services_resolve_info_flags(
  self : PackageManager,
  intent : T0,
  flags : T1,
) -> @JavaUtil.List[ResolveInfo] raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_package_manager__query_intent_services_resolve_info_flags.invoke_obj_obj_obj(
    self.0,
    intent.as_intent().as_jobject(),
    flags.as_package_manager_resolve_info_flags().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
pub fn PackageManager::query_intent_services_resolve_info_flags_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_package_manager__query_permissions_by_group : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager", b"queryPermissionsByGroup", b"(Ljava/lang/String;I)Ljava/util/List;",
  false,
)

///|
/// signature: (Ljava/lang/String;I)Ljava/util/List<Landroid/content/pm/PermissionInfo;>;
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#queryPermissionsByGroup(java.lang.String,%20int)>
pub fn PackageManager::query_permissions_by_group(
  self : PackageManager,
  arg0 : String?,
  arg1 : Int32,
) -> @JavaUtil.List[PermissionInfo] raise @JniRuntime.JniError {
  let args = m_package_manager__query_permissions_by_group.borrow_args(2)
  args.set_string_opt(0, arg0)
  args.set_i32(1, arg1)
  let value = m_package_manager__query_permissions_by_group.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_package_manager__query_permissions_by_group.release_args()
  @JniRuntime.check_jni()
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
let m_package_manager__query_provider_property : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager", b"queryProviderProperty", b"(Ljava/lang/String;)Ljava/util/List;",
  false,
)

///|
/// signature: (Ljava/lang/String;)Ljava/util/List<Landroid/content/pm/PackageManager$Property;>;
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#queryProviderProperty(java.lang.String)>
pub fn PackageManager::query_provider_property(
  self : PackageManager,
  property_name : String,
) -> @JavaUtil.List[PackageManager_Property] raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_package_manager__query_provider_property.borrow_args(1)
  args.set_string(0, property_name)
  let value = m_package_manager__query_provider_property.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_package_manager__query_provider_property.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
pub fn PackageManager::query_provider_property_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_package_manager__query_receiver_property : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager", b"queryReceiverProperty", b"(Ljava/lang/String;)Ljava/util/List;",
  false,
)

///|
/// signature: (Ljava/lang/String;)Ljava/util/List<Landroid/content/pm/PackageManager$Property;>;
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#queryReceiverProperty(java.lang.String)>
pub fn PackageManager::query_receiver_property(
  self : PackageManager,
  property_name : String,
) -> @JavaUtil.List[PackageManager_Property] raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_package_manager__query_receiver_property.borrow_args(1)
  args.set_string(0, property_name)
  let value = m_package_manager__query_receiver_property.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_package_manager__query_receiver_property.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
pub fn PackageManager::query_receiver_property_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_package_manager__query_service_property : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager", b"queryServiceProperty", b"(Ljava/lang/String;)Ljava/util/List;",
  false,
)

///|
/// signature: (Ljava/lang/String;)Ljava/util/List<Landroid/content/pm/PackageManager$Property;>;
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#queryServiceProperty(java.lang.String)>
pub fn PackageManager::query_service_property(
  self : PackageManager,
  property_name : String,
) -> @JavaUtil.List[PackageManager_Property] raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_package_manager__query_service_property.borrow_args(1)
  args.set_string(0, property_name)
  let value = m_package_manager__query_service_property.invoke_obj(self.0, args)
  args.drop_locals()
  m_package_manager__query_service_property.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
pub fn PackageManager::query_service_property_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_package_manager__relinquish_update_ownership : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager", b"relinquishUpdateOwnership", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#relinquishUpdateOwnership(java.lang.String)>
pub fn PackageManager::relinquish_update_ownership(
  self : PackageManager,
  target_package : String,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_package_manager__relinquish_update_ownership.borrow_args(1)
  args.set_string(0, target_package)
  m_package_manager__relinquish_update_ownership.invoke_void(self.0, args)
  args.drop_locals()
  m_package_manager__relinquish_update_ownership.release_args()
}

///|
pub fn PackageManager::relinquish_update_ownership_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_package_manager__remove_package_from_preferred : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager", b"removePackageFromPreferred", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#removePackageFromPreferred(java.lang.String)>
pub fn PackageManager::remove_package_from_preferred(
  self : PackageManager,
  arg0 : String,
) -> Unit {
  let args = m_package_manager__remove_package_from_preferred.borrow_args(1)
  args.set_string(0, arg0)
  m_package_manager__remove_package_from_preferred.invoke_void(self.0, args)
  args.drop_locals()
  m_package_manager__remove_package_from_preferred.release_args()
}

///|
let m_package_manager__remove_permission : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager", b"removePermission", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#removePermission(java.lang.String)>
pub fn PackageManager::remove_permission(
  self : PackageManager,
  arg0 : String,
) -> Unit {
  let args = m_package_manager__remove_permission.borrow_args(1)
  args.set_string(0, arg0)
  m_package_manager__remove_permission.invoke_void(self.0, args)
  args.drop_locals()
  m_package_manager__remove_permission.release_args()
}

///|
let m_package_manager__remove_whitelisted_restricted_permission : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager", b"removeWhitelistedRestrictedPermission",
  b"(Ljava/lang/String;Ljava/lang/String;I)Z", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#removeWhitelistedRestrictedPermission(java.lang.String,%20java.lang.String,%20int)>
pub fn PackageManager::remove_whitelisted_restricted_permission(
  self : PackageManager,
  package_name : String,
  perm_name : String,
  whitelist_flags : Int32,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_package_manager__remove_whitelisted_restricted_permission.borrow_args(
    3,
  )
  args.set_string(0, package_name)
  args.set_string(1, perm_name)
  args.set_i32(2, whitelist_flags)
  let value = m_package_manager__remove_whitelisted_restricted_permission.invoke_bool(
    self.0,
    args,
  )
  args.drop_locals()
  m_package_manager__remove_whitelisted_restricted_permission.release_args()
  value
}

///|
pub fn PackageManager::remove_whitelisted_restricted_permission_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_package_manager__request_checksums : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager", b"requestChecksums", b"(Ljava/lang/String;ZILjava/util/List;Landroid/content/pm/PackageManager$OnChecksumsReadyListener;)V",
  false,
)

///|
/// signature: (Ljava/lang/String;ZILjava/util/List<Ljava/security/cert/Certificate;>;Landroid/content/pm/PackageManager$OnChecksumsReadyListener;)V
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#requestChecksums(java.lang.String,%20boolean,%20int,%20java.util.List,%20android.content.pm.PackageManager.OnChecksumsReadyListener)>
pub fn[T3 : @JavaUtil.IsList, T4 : IsPackageManager_OnChecksumsReadyListener] PackageManager::request_checksums(
  self : PackageManager,
  package_name : String,
  include_splits : Bool,
  required : Int32,
  trusted_installers : T3,
  on_checksums_ready_listener : T4,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_package_manager__request_checksums.borrow_args(5)
  args.set_string(0, package_name)
  args.set_bool(1, include_splits)
  args.set_i32(2, required)
  let held3 = trusted_installers.as_list().as_jobject()
  args.set_obj(3, held3)
  let held4 = on_checksums_ready_listener
    .as_package_manager_on_checksums_ready_listener()
    .as_jobject()
  args.set_obj(4, held4)
  m_package_manager__request_checksums.invoke_void(self.0, args)
  args.drop_locals()
  m_package_manager__request_checksums.release_args()
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
  @JniRuntime.check_jni()
}

///|
pub fn PackageManager::request_checksums_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_package_manager__resolve_activity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager", b"resolveActivity", b"(Landroid/content/Intent;I)Landroid/content/pm/ResolveInfo;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#resolveActivity(android.content.Intent,%20int)>
pub fn[T : @AndroidContent.IsIntent] PackageManager::resolve_activity(
  self : PackageManager,
  arg0 : T,
  arg1 : Int32,
) -> ResolveInfo? {
  let args = m_package_manager__resolve_activity.borrow_args(2)
  let held0 = arg0.as_intent().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, arg1)
  let value = m_package_manager__resolve_activity.invoke_obj(self.0, args)
  m_package_manager__resolve_activity.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(ResolveInfo::from_jobject(obj))
  }
}

///|
let m_package_manager__resolve_activity_resolve_info_flags : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager", b"resolveActivity", b"(Landroid/content/Intent;Landroid/content/pm/PackageManager$ResolveInfoFlags;)Landroid/content/pm/ResolveInfo;",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#resolveActivity(android.content.Intent,%20android.content.pm.PackageManager.ResolveInfoFlags)>
pub fn[T0 : @AndroidContent.IsIntent, T1 : IsPackageManager_ResolveInfoFlags] PackageManager::resolve_activity_resolve_info_flags(
  self : PackageManager,
  intent : T0,
  flags : T1,
) -> ResolveInfo? raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_package_manager__resolve_activity_resolve_info_flags.invoke_obj_obj_obj(
    self.0,
    intent.as_intent().as_jobject(),
    flags.as_package_manager_resolve_info_flags().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(ResolveInfo::from_jobject(obj))
  }
}

///|
pub fn PackageManager::resolve_activity_resolve_info_flags_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_package_manager__resolve_content_provider : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager", b"resolveContentProvider", b"(Ljava/lang/String;I)Landroid/content/pm/ProviderInfo;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#resolveContentProvider(java.lang.String,%20int)>
pub fn PackageManager::resolve_content_provider(
  self : PackageManager,
  arg0 : String,
  arg1 : Int32,
) -> ProviderInfo? {
  let args = m_package_manager__resolve_content_provider.borrow_args(2)
  args.set_string(0, arg0)
  args.set_i32(1, arg1)
  let value = m_package_manager__resolve_content_provider.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_package_manager__resolve_content_provider.release_args()
  match value {
    None => None
    Some(obj) => Some(ProviderInfo::from_jobject(obj))
  }
}

///|
let m_package_manager__resolve_content_provider_component_info_flags : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager", b"resolveContentProvider", b"(Ljava/lang/String;Landroid/content/pm/PackageManager$ComponentInfoFlags;)Landroid/content/pm/ProviderInfo;",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#resolveContentProvider(java.lang.String,%20android.content.pm.PackageManager.ComponentInfoFlags)>
pub fn[T : IsPackageManager_ComponentInfoFlags] PackageManager::resolve_content_provider_component_info_flags(
  self : PackageManager,
  authority : String,
  flags : T,
) -> ProviderInfo? raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_package_manager__resolve_content_provider_component_info_flags.borrow_args(
    2,
  )
  args.set_string(0, authority)
  let held1 = flags.as_package_manager_component_info_flags().as_jobject()
  args.set_obj(1, held1)
  let value = m_package_manager__resolve_content_provider_component_info_flags.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_package_manager__resolve_content_provider_component_info_flags.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(ProviderInfo::from_jobject(obj))
  }
}

///|
pub fn PackageManager::resolve_content_provider_component_info_flags_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_package_manager__resolve_service : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager", b"resolveService", b"(Landroid/content/Intent;I)Landroid/content/pm/ResolveInfo;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#resolveService(android.content.Intent,%20int)>
pub fn[T : @AndroidContent.IsIntent] PackageManager::resolve_service(
  self : PackageManager,
  arg0 : T,
  arg1 : Int32,
) -> ResolveInfo? {
  let args = m_package_manager__resolve_service.borrow_args(2)
  let held0 = arg0.as_intent().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, arg1)
  let value = m_package_manager__resolve_service.invoke_obj(self.0, args)
  m_package_manager__resolve_service.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(ResolveInfo::from_jobject(obj))
  }
}

///|
let m_package_manager__resolve_service_resolve_info_flags : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager", b"resolveService", b"(Landroid/content/Intent;Landroid/content/pm/PackageManager$ResolveInfoFlags;)Landroid/content/pm/ResolveInfo;",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#resolveService(android.content.Intent,%20android.content.pm.PackageManager.ResolveInfoFlags)>
pub fn[T0 : @AndroidContent.IsIntent, T1 : IsPackageManager_ResolveInfoFlags] PackageManager::resolve_service_resolve_info_flags(
  self : PackageManager,
  intent : T0,
  flags : T1,
) -> ResolveInfo? raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_package_manager__resolve_service_resolve_info_flags.invoke_obj_obj_obj(
    self.0,
    intent.as_intent().as_jobject(),
    flags.as_package_manager_resolve_info_flags().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(ResolveInfo::from_jobject(obj))
  }
}

///|
pub fn PackageManager::resolve_service_resolve_info_flags_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_package_manager__set_application_category_hint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager", b"setApplicationCategoryHint", b"(Ljava/lang/String;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#setApplicationCategoryHint(java.lang.String,%20int)>
pub fn PackageManager::set_application_category_hint(
  self : PackageManager,
  arg0 : String,
  arg1 : Int32,
) -> Unit {
  let args = m_package_manager__set_application_category_hint.borrow_args(2)
  args.set_string(0, arg0)
  args.set_i32(1, arg1)
  m_package_manager__set_application_category_hint.invoke_void(self.0, args)
  args.drop_locals()
  m_package_manager__set_application_category_hint.release_args()
}

///|
let m_package_manager__set_application_enabled_setting : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager", b"setApplicationEnabledSetting", b"(Ljava/lang/String;II)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#setApplicationEnabledSetting(java.lang.String,%20int,%20int)>
pub fn PackageManager::set_application_enabled_setting(
  self : PackageManager,
  arg0 : String,
  arg1 : Int32,
  arg2 : Int32,
) -> Unit {
  let args = m_package_manager__set_application_enabled_setting.borrow_args(3)
  args.set_string(0, arg0)
  args.set_i32(1, arg1)
  args.set_i32(2, arg2)
  m_package_manager__set_application_enabled_setting.invoke_void(self.0, args)
  args.drop_locals()
  m_package_manager__set_application_enabled_setting.release_args()
}

///|
let m_package_manager__set_auto_revoke_whitelisted : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager", b"setAutoRevokeWhitelisted", b"(Ljava/lang/String;Z)Z",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#setAutoRevokeWhitelisted(java.lang.String,%20boolean)>
pub fn PackageManager::set_auto_revoke_whitelisted(
  self : PackageManager,
  package_name : String,
  whitelisted : Bool,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_package_manager__set_auto_revoke_whitelisted.borrow_args(2)
  args.set_string(0, package_name)
  args.set_bool(1, whitelisted)
  let value = m_package_manager__set_auto_revoke_whitelisted.invoke_bool(
    self.0,
    args,
  )
  args.drop_locals()
  m_package_manager__set_auto_revoke_whitelisted.release_args()
  value
}

///|
pub fn PackageManager::set_auto_revoke_whitelisted_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_package_manager__set_component_enabled_setting : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager", b"setComponentEnabledSetting", b"(Landroid/content/ComponentName;II)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#setComponentEnabledSetting(android.content.ComponentName,%20int,%20int)>
pub fn[T : @AndroidContent.IsComponentName] PackageManager::set_component_enabled_setting(
  self : PackageManager,
  arg0 : T,
  arg1 : Int32,
  arg2 : Int32,
) -> Unit {
  m_package_manager__set_component_enabled_setting.invoke_void_obj_i32_i32(
    self.0,
    arg0.as_component_name().as_jobject(),
    arg1,
    arg2,
  )
}

///|
let m_package_manager__set_component_enabled_settings : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager", b"setComponentEnabledSettings", b"(Ljava/util/List;)V",
  false,
)

///|
/// signature: (Ljava/util/List<Landroid/content/pm/PackageManager$ComponentEnabledSetting;>;)V
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#setComponentEnabledSettings(java.util.List)>
pub fn[T : @JavaUtil.IsList] PackageManager::set_component_enabled_settings(
  self : PackageManager,
  settings : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  m_package_manager__set_component_enabled_settings.invoke_void_obj(
    self.0,
    settings.as_list().as_jobject(),
  )
}

///|
pub fn PackageManager::set_component_enabled_settings_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_package_manager__set_installer_package_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager", b"setInstallerPackageName", b"(Ljava/lang/String;Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#setInstallerPackageName(java.lang.String,%20java.lang.String)>
pub fn PackageManager::set_installer_package_name(
  self : PackageManager,
  arg0 : String,
  arg1 : String?,
) -> Unit {
  let args = m_package_manager__set_installer_package_name.borrow_args(2)
  args.set_string(0, arg0)
  args.set_string_opt(1, arg1)
  m_package_manager__set_installer_package_name.invoke_void(self.0, args)
  args.drop_locals()
  m_package_manager__set_installer_package_name.release_args()
}

///|
let m_package_manager__set_mime_group : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager", b"setMimeGroup", b"(Ljava/lang/String;Ljava/util/Set;)V",
  false,
)

///|
/// signature: (Ljava/lang/String;Ljava/util/Set<Ljava/lang/String;>;)V
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#setMimeGroup(java.lang.String,%20java.util.Set)>
pub fn[T : @JavaUtil.IsSet] PackageManager::set_mime_group(
  self : PackageManager,
  mime_group : String,
  mime_types : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_package_manager__set_mime_group.borrow_args(2)
  args.set_string(0, mime_group)
  let held1 = mime_types.as_set().as_jobject()
  args.set_obj(1, held1)
  m_package_manager__set_mime_group.invoke_void(self.0, args)
  args.drop_locals()
  m_package_manager__set_mime_group.release_args()
  @JniRuntime.keepalive(held1)
}

///|
pub fn PackageManager::set_mime_group_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_package_manager__suspended_package_app_extras : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager", b"getSuspendedPackageAppExtras", b"()Landroid/os/Bundle;",
  false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#getSuspendedPackageAppExtras()>
pub fn PackageManager::suspended_package_app_extras(
  self : PackageManager,
) -> @AndroidOs.Bundle? raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_package_manager__suspended_package_app_extras.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidOs.Bundle::from_jobject(obj))
  }
}

///|
pub fn PackageManager::suspended_package_app_extras_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_package_manager__system_available_features : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager", b"getSystemAvailableFeatures", b"()[Landroid/content/pm/FeatureInfo;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#getSystemAvailableFeatures()>
pub fn PackageManager::system_available_features(
  self : PackageManager,
) -> @JniRuntime.JObjectArray[FeatureInfo] {
  let value = m_package_manager__system_available_features.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JObjectArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JObjectArray::from_jobject(obj)
  }
}

///|
let m_package_manager__system_shared_library_names : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager", b"getSystemSharedLibraryNames", b"()[Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#getSystemSharedLibraryNames()>
pub fn PackageManager::system_shared_library_names(
  self : PackageManager,
) -> @JniRuntime.JObjectArray[@JavaLang.JString]? {
  let value = m_package_manager__system_shared_library_names.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_package_manager__update_instant_app_cookie : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager", b"updateInstantAppCookie", b"([B)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#updateInstantAppCookie(byte[])>
pub fn PackageManager::update_instant_app_cookie(
  self : PackageManager,
  arg0 : @JniRuntime.JByteArray?,
) -> Unit {
  let held0 = match arg0 {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  m_package_manager__update_instant_app_cookie.invoke_void_obj(self.0, held0)
}

///|
let m_package_manager__verify_pending_install : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager", b"verifyPendingInstall", b"(II)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager#verifyPendingInstall(int,%20int)>
pub fn PackageManager::verify_pending_install(
  self : PackageManager,
  arg0 : Int32,
  arg1 : Int32,
) -> Unit {
  m_package_manager__verify_pending_install.invoke_void_i32_i32(
    self.0,
    arg0,
    arg1,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] PackageManager::cast(
  obj : T,
) -> PackageManager? {
  @JniRuntime.cast(obj.as_jobject())
}
