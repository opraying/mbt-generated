///|
/// Global system settings, containing preferences that always apply identically to all defined users.
/// Docs: <https://developer.android.com/reference/android/provider/Settings.Global>
/// java: android.provider.Settings$Global
pub struct Settings_Global(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Settings_Global with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Settings_Global with fn from_jobject(obj) {
  Settings_Global(obj)
}

///|
pub impl @JniRuntime.JavaObject for Settings_Global with fn static_class_name() {
  Some(b"android/provider/Settings$Global")
}

///|
pub impl Eq for Settings_Global with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Settings_Global with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Settings_Global with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Settings_Global with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Settings_Global with Eq::{equal, not_equal}

///|
pub extend Settings_Global with Hash::{hash_combine, hash}

///|
pub extend Settings_Global with Show::{output, to_string}

///|
pub impl @debug.Debug for Settings_Global with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Settings_Global",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Settings_Global with @debug.Debug::{to_repr}

///|
pub(open) trait IsSettings_Global {
  fn as_settings_global(Self) -> Settings_Global
}

///|
pub impl IsSettings_Global for Settings_Global with fn as_settings_global(self) {
  self
}

///|
pub extend Settings_Global with IsSettings_Global::{as_settings_global}

///|
pub impl IsBaseColumns for Settings_Global with fn as_base_columns(self) {
  BaseColumns::from_jobject(self.0)
}

///|
pub extend Settings_Global with IsBaseColumns::{as_base_columns}

///|
pub impl IsSettings_NameValueTable for Settings_Global with fn as_settings_name_value_table(
  self,
) {
  Settings_NameValueTable::from_jobject(self.0)
}

///|
pub extend Settings_Global with IsSettings_NameValueTable::{
  as_settings_name_value_table,
}

///|
pub impl @JavaLang.IsObject for Settings_Global with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Settings_Global with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.Global#ADB_ENABLED>
pub const Settings_Global_ADB_ENABLED : String = "adb_enabled"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.Global#AIRPLANE_MODE_ON>
pub const Settings_Global_AIRPLANE_MODE_ON : String = "airplane_mode_on"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.Global#AIRPLANE_MODE_RADIOS>
pub const Settings_Global_AIRPLANE_MODE_RADIOS : String = "airplane_mode_radios"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.Global#ALWAYS_FINISH_ACTIVITIES>
pub const Settings_Global_ALWAYS_FINISH_ACTIVITIES : String = "always_finish_activities"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.Global#ANIMATOR_DURATION_SCALE>
pub const Settings_Global_ANIMATOR_DURATION_SCALE : String = "animator_duration_scale"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.Global#APPLY_RAMPING_RINGER>
pub const Settings_Global_APPLY_RAMPING_RINGER : String = "apply_ramping_ringer"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.Global#AUTO_TIME>
pub const Settings_Global_AUTO_TIME : String = "auto_time"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.Global#AUTO_TIME_ZONE>
pub const Settings_Global_AUTO_TIME_ZONE : String = "auto_time_zone"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.Global#BLUETOOTH_ON>
pub const Settings_Global_BLUETOOTH_ON : String = "bluetooth_on"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.Global#BOOT_COUNT>
pub const Settings_Global_BOOT_COUNT : String = "boot_count"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.Global#CONTACT_METADATA_SYNC_ENABLED>
pub const Settings_Global_CONTACT_METADATA_SYNC_ENABLED : String = "contact_metadata_sync_enabled"

///|
let f_settings_global__content_uri : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/provider/Settings$Global", b"CONTENT_URI", b"Landroid/net/Uri;", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.Global#CONTENT_URI>
pub fn Settings_Global::get_content_uri() -> @AndroidNet.Uri? {
  match f_settings_global__content_uri.get_static_obj() {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.Global#DATA_ROAMING>
pub const Settings_Global_DATA_ROAMING : String = "data_roaming"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.Global#DEBUG_APP>
pub const Settings_Global_DEBUG_APP : String = "debug_app"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.Global#DEVELOPMENT_SETTINGS_ENABLED>
pub const Settings_Global_DEVELOPMENT_SETTINGS_ENABLED : String = "development_settings_enabled"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.Global#DEVICE_NAME>
pub const Settings_Global_DEVICE_NAME : String = "device_name"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.Global#DEVICE_PROVISIONED>
pub const Settings_Global_DEVICE_PROVISIONED : String = "device_provisioned"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.Global#HTTP_PROXY>
pub const Settings_Global_HTTP_PROXY : String = "http_proxy"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.Global#INSTALL_NON_MARKET_APPS>
pub const Settings_Global_INSTALL_NON_MARKET_APPS : String = "install_non_market_apps"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.Global#MODE_RINGER>
pub const Settings_Global_MODE_RINGER : String = "mode_ringer"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.Global#NETWORK_PREFERENCE>
pub const Settings_Global_NETWORK_PREFERENCE : String = "network_preference"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.Global#RADIO_BLUETOOTH>
pub const Settings_Global_RADIO_BLUETOOTH : String = "bluetooth"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.Global#RADIO_CELL>
pub const Settings_Global_RADIO_CELL : String = "cell"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.Global#RADIO_NFC>
pub const Settings_Global_RADIO_NFC : String = "nfc"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.Global#RADIO_WIFI>
pub const Settings_Global_RADIO_WIFI : String = "wifi"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.Global#SECURE_FRP_MODE>
pub const Settings_Global_SECURE_FRP_MODE : String = "secure_frp_mode"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.Global#SHOW_PROCESSES>
pub const Settings_Global_SHOW_PROCESSES : String = "show_processes"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.Global#STAY_ON_WHILE_PLUGGED_IN>
pub const Settings_Global_STAY_ON_WHILE_PLUGGED_IN : String = "stay_on_while_plugged_in"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.Global#TRANSITION_ANIMATION_SCALE>
pub const Settings_Global_TRANSITION_ANIMATION_SCALE : String = "transition_animation_scale"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.Global#USB_MASS_STORAGE_ENABLED>
pub const Settings_Global_USB_MASS_STORAGE_ENABLED : String = "usb_mass_storage_enabled"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.Global#USE_GOOGLE_MAIL>
pub const Settings_Global_USE_GOOGLE_MAIL : String = "use_google_mail"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.Global#WAIT_FOR_DEBUGGER>
pub const Settings_Global_WAIT_FOR_DEBUGGER : String = "wait_for_debugger"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.Global#WIFI_DEVICE_OWNER_CONFIGS_LOCKDOWN>
pub const Settings_Global_WIFI_DEVICE_OWNER_CONFIGS_LOCKDOWN : String = "wifi_device_owner_configs_lockdown"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.Global#WIFI_MAX_DHCP_RETRY_COUNT>
pub const Settings_Global_WIFI_MAX_DHCP_RETRY_COUNT : String = "wifi_max_dhcp_retry_count"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.Global#WIFI_MOBILE_DATA_TRANSITION_WAKELOCK_TIMEOUT_MS>
pub const Settings_Global_WIFI_MOBILE_DATA_TRANSITION_WAKELOCK_TIMEOUT_MS : String = "wifi_mobile_data_transition_wakelock_timeout_ms"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.Global#WIFI_NETWORKS_AVAILABLE_NOTIFICATION_ON>
pub const Settings_Global_WIFI_NETWORKS_AVAILABLE_NOTIFICATION_ON : String = "wifi_networks_available_notification_on"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.Global#WIFI_NETWORKS_AVAILABLE_REPEAT_DELAY>
pub const Settings_Global_WIFI_NETWORKS_AVAILABLE_REPEAT_DELAY : String = "wifi_networks_available_repeat_delay"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.Global#WIFI_NUM_OPEN_NETWORKS_KEPT>
pub const Settings_Global_WIFI_NUM_OPEN_NETWORKS_KEPT : String = "wifi_num_open_networks_kept"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.Global#WIFI_ON>
pub const Settings_Global_WIFI_ON : String = "wifi_on"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.Global#WIFI_SLEEP_POLICY>
pub const Settings_Global_WIFI_SLEEP_POLICY : String = "wifi_sleep_policy"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.Global#WIFI_SLEEP_POLICY_DEFAULT>
pub const Settings_Global_WIFI_SLEEP_POLICY_DEFAULT : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.Global#WIFI_SLEEP_POLICY_NEVER>
pub const Settings_Global_WIFI_SLEEP_POLICY_NEVER : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.Global#WIFI_SLEEP_POLICY_NEVER_WHILE_PLUGGED>
pub const Settings_Global_WIFI_SLEEP_POLICY_NEVER_WHILE_PLUGGED : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.Global#WIFI_WATCHDOG_ON>
pub const Settings_Global_WIFI_WATCHDOG_ON : String = "wifi_watchdog_on"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.Global#WINDOW_ANIMATION_SCALE>
pub const Settings_Global_WINDOW_ANIMATION_SCALE : String = "window_animation_scale"

///|
let m_settings_global__get_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/Settings$Global", b"getFloat", b"(Landroid/content/ContentResolver;Ljava/lang/String;)F",
  true,
)

///|
/// Convenience function for retrieving a single secure settings value as a float.
/// Docs: <https://developer.android.com/reference/android/provider/Settings.Global#getFloat(android.content.ContentResolver,%20java.lang.String)>
pub fn[T : @AndroidContent.IsContentResolver] Settings_Global::get_float(
  cr : T,
  name : String,
) -> Float raise @JniRuntime.JniError {
  let args = m_settings_global__get_float.borrow_args(2)
  let held0 = cr.as_content_resolver().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, name)
  let value = m_settings_global__get_float.invoke_static_f32(args)
  args.drop_locals()
  m_settings_global__get_float.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.check_jni()
  value
}

///|
let m_settings_global__get_float_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/Settings$Global", b"getFloat", b"(Landroid/content/ContentResolver;Ljava/lang/String;F)F",
  true,
)

///|
/// Convenience function for retrieving a single secure settings value as a floating point number.
/// Docs: <https://developer.android.com/reference/android/provider/Settings.Global#getFloat(android.content.ContentResolver,%20java.lang.String,%20float)>
pub fn[T : @AndroidContent.IsContentResolver] Settings_Global::get_float_float(
  cr : T,
  name : String,
  def : Float,
) -> Float {
  let args = m_settings_global__get_float_float.borrow_args(3)
  let held0 = cr.as_content_resolver().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, name)
  args.set_f32(2, def)
  let value = m_settings_global__get_float_float.invoke_static_f32(args)
  args.drop_locals()
  m_settings_global__get_float_float.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_settings_global__get_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/Settings$Global", b"getInt", b"(Landroid/content/ContentResolver;Ljava/lang/String;)I",
  true,
)

///|
/// Convenience function for retrieving a single secure settings value as an integer.
/// Docs: <https://developer.android.com/reference/android/provider/Settings.Global#getInt(android.content.ContentResolver,%20java.lang.String)>
pub fn[T : @AndroidContent.IsContentResolver] Settings_Global::get_int(
  cr : T,
  name : String,
) -> Int32 raise @JniRuntime.JniError {
  let args = m_settings_global__get_int.borrow_args(2)
  let held0 = cr.as_content_resolver().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, name)
  let value = m_settings_global__get_int.invoke_static_i32(args)
  args.drop_locals()
  m_settings_global__get_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.check_jni()
  value
}

///|
let m_settings_global__get_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/Settings$Global", b"getInt", b"(Landroid/content/ContentResolver;Ljava/lang/String;I)I",
  true,
)

///|
/// Convenience function for retrieving a single secure settings value as an integer.
/// Docs: <https://developer.android.com/reference/android/provider/Settings.Global#getInt(android.content.ContentResolver,%20java.lang.String,%20int)>
pub fn[T : @AndroidContent.IsContentResolver] Settings_Global::get_int_int(
  cr : T,
  name : String,
  def : Int32,
) -> Int32 {
  let args = m_settings_global__get_int_int.borrow_args(3)
  let held0 = cr.as_content_resolver().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, name)
  args.set_i32(2, def)
  let value = m_settings_global__get_int_int.invoke_static_i32(args)
  args.drop_locals()
  m_settings_global__get_int_int.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_settings_global__get_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/Settings$Global", b"getLong", b"(Landroid/content/ContentResolver;Ljava/lang/String;)J",
  true,
)

///|
/// Convenience function for retrieving a single secure settings value as a `long`.
/// Docs: <https://developer.android.com/reference/android/provider/Settings.Global#getLong(android.content.ContentResolver,%20java.lang.String)>
pub fn[T : @AndroidContent.IsContentResolver] Settings_Global::get_long(
  cr : T,
  name : String,
) -> Int64 raise @JniRuntime.JniError {
  let args = m_settings_global__get_long.borrow_args(2)
  let held0 = cr.as_content_resolver().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, name)
  let value = m_settings_global__get_long.invoke_static_i64(args)
  args.drop_locals()
  m_settings_global__get_long.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.check_jni()
  value
}

///|
let m_settings_global__get_long_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/Settings$Global", b"getLong", b"(Landroid/content/ContentResolver;Ljava/lang/String;J)J",
  true,
)

///|
/// Convenience function for retrieving a single secure settings value as a `long`.
/// Docs: <https://developer.android.com/reference/android/provider/Settings.Global#getLong(android.content.ContentResolver,%20java.lang.String,%20long)>
pub fn[T : @AndroidContent.IsContentResolver] Settings_Global::get_long_long(
  cr : T,
  name : String,
  def : Int64,
) -> Int64 {
  let args = m_settings_global__get_long_long.borrow_args(3)
  let held0 = cr.as_content_resolver().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, name)
  args.set_i64(2, def)
  let value = m_settings_global__get_long_long.invoke_static_i64(args)
  args.drop_locals()
  m_settings_global__get_long_long.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_settings_global__get_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/Settings$Global", b"getString", b"(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;",
  true,
)

///|
/// Look up a name in the database.
/// Docs: <https://developer.android.com/reference/android/provider/Settings.Global#getString(android.content.ContentResolver,%20java.lang.String)>
pub fn[T : @AndroidContent.IsContentResolver] Settings_Global::get_string(
  resolver : T,
  name : String,
) -> String? {
  let args = m_settings_global__get_string.borrow_args(2)
  let held0 = resolver.as_content_resolver().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, name)
  let value = m_settings_global__get_string.invoke_static_string(args)
  args.drop_locals()
  m_settings_global__get_string.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_settings_global__get_uri_for : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/Settings$Global", b"getUriFor", b"(Ljava/lang/String;)Landroid/net/Uri;",
  true,
)

///|
/// Construct the content URI for a particular name/value pair, useful for monitoring changes with a ContentObserver.
/// Docs: <https://developer.android.com/reference/android/provider/Settings.Global#getUriFor(java.lang.String)>
pub fn Settings_Global::get_uri_for(name : String) -> @AndroidNet.Uri? {
  let args = m_settings_global__get_uri_for.borrow_args(1)
  args.set_string(0, name)
  let value = m_settings_global__get_uri_for.invoke_static_obj(args)
  args.drop_locals()
  m_settings_global__get_uri_for.release_args()
  match value {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
let m_settings_global__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/Settings$Global", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.Global#Global()>
pub fn Settings_Global::new() -> Settings_Global {
  let made = m_settings_global__new.invoke_new_0()
  match made {
    Some(obj) => Settings_Global::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Settings_Global::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_settings_global__put_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/Settings$Global", b"putFloat", b"(Landroid/content/ContentResolver;Ljava/lang/String;F)Z",
  true,
)

///|
/// Convenience function for updating a single settings value as a floating point number.
/// Docs: <https://developer.android.com/reference/android/provider/Settings.Global#putFloat(android.content.ContentResolver,%20java.lang.String,%20float)>
pub fn[T : @AndroidContent.IsContentResolver] Settings_Global::put_float(
  cr : T,
  name : String,
  value : Float,
) -> Bool {
  let args = m_settings_global__put_float.borrow_args(3)
  let held0 = cr.as_content_resolver().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, name)
  args.set_f32(2, value)
  let value = m_settings_global__put_float.invoke_static_bool(args)
  args.drop_locals()
  m_settings_global__put_float.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_settings_global__put_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/Settings$Global", b"putInt", b"(Landroid/content/ContentResolver;Ljava/lang/String;I)Z",
  true,
)

///|
/// Convenience function for updating a single settings value as an integer.
/// Docs: <https://developer.android.com/reference/android/provider/Settings.Global#putInt(android.content.ContentResolver,%20java.lang.String,%20int)>
pub fn[T : @AndroidContent.IsContentResolver] Settings_Global::put_int(
  cr : T,
  name : String,
  value : Int32,
) -> Bool {
  let args = m_settings_global__put_int.borrow_args(3)
  let held0 = cr.as_content_resolver().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, name)
  args.set_i32(2, value)
  let value = m_settings_global__put_int.invoke_static_bool(args)
  args.drop_locals()
  m_settings_global__put_int.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_settings_global__put_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/Settings$Global", b"putLong", b"(Landroid/content/ContentResolver;Ljava/lang/String;J)Z",
  true,
)

///|
/// Convenience function for updating a secure settings value as a long integer.
/// Docs: <https://developer.android.com/reference/android/provider/Settings.Global#putLong(android.content.ContentResolver,%20java.lang.String,%20long)>
pub fn[T : @AndroidContent.IsContentResolver] Settings_Global::put_long(
  cr : T,
  name : String,
  value : Int64,
) -> Bool {
  let args = m_settings_global__put_long.borrow_args(3)
  let held0 = cr.as_content_resolver().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, name)
  args.set_i64(2, value)
  let value = m_settings_global__put_long.invoke_static_bool(args)
  args.drop_locals()
  m_settings_global__put_long.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_settings_global__put_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/Settings$Global", b"putString", b"(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)Z",
  true,
)

///|
/// Store a name/value pair into the database.
/// Docs: <https://developer.android.com/reference/android/provider/Settings.Global#putString(android.content.ContentResolver,%20java.lang.String,%20java.lang.String)>
pub fn[T : @AndroidContent.IsContentResolver] Settings_Global::put_string(
  resolver : T,
  name : String,
  value : String,
) -> Bool {
  let args = m_settings_global__put_string.borrow_args(3)
  let held0 = resolver.as_content_resolver().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, name)
  args.set_string(2, value)
  let value = m_settings_global__put_string.invoke_static_bool(args)
  args.drop_locals()
  m_settings_global__put_string.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] Settings_Global::cast(
  obj : T,
) -> Settings_Global? {
  @JniRuntime.cast(obj.as_jobject())
}
