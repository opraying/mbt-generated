///|
/// Manages users and user details on a multi-user system.
/// Docs: <https://developer.android.com/reference/android/os/UserManager>
/// java: android.os.UserManager
pub struct UserManager(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for UserManager with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for UserManager with fn from_jobject(obj) {
  UserManager(obj)
}

///|
pub impl @JniRuntime.JavaObject for UserManager with fn static_class_name() {
  Some(b"android/os/UserManager")
}

///|
pub impl Eq for UserManager with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for UserManager with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for UserManager with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend UserManager with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend UserManager with Eq::{equal, not_equal}

///|
pub extend UserManager with Hash::{hash_combine, hash}

///|
pub extend UserManager with Show::{output, to_string}

///|
pub impl @debug.Debug for UserManager with fn to_repr(self) {
  @debug.Repr::opaque_("UserManager", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend UserManager with @debug.Debug::{to_repr}

///|
pub(open) trait IsUserManager {
  fn as_user_manager(Self) -> UserManager
}

///|
pub impl IsUserManager for UserManager with fn as_user_manager(self) {
  self
}

///|
pub extend UserManager with IsUserManager::{as_user_manager}

///|
pub impl @JavaLang.IsObject for UserManager with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend UserManager with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/os/UserManager#ALLOW_PARENT_PROFILE_APP_LINKING>
pub const UserManager_ALLOW_PARENT_PROFILE_APP_LINKING : String = "allow_parent_profile_app_linking"

///|
/// Docs: <https://developer.android.com/reference/android/os/UserManager#DISALLOW_ADD_MANAGED_PROFILE>
pub const UserManager_DISALLOW_ADD_MANAGED_PROFILE : String = "no_add_managed_profile"

///|
/// Docs: <https://developer.android.com/reference/android/os/UserManager#DISALLOW_ADD_PRIVATE_PROFILE>
pub const UserManager_DISALLOW_ADD_PRIVATE_PROFILE : String = "no_add_private_profile"

///|
/// Docs: <https://developer.android.com/reference/android/os/UserManager#DISALLOW_ADD_USER>
pub const UserManager_DISALLOW_ADD_USER : String = "no_add_user"

///|
/// Docs: <https://developer.android.com/reference/android/os/UserManager#DISALLOW_ADD_WIFI_CONFIG>
pub const UserManager_DISALLOW_ADD_WIFI_CONFIG : String = "no_add_wifi_config"

///|
/// Docs: <https://developer.android.com/reference/android/os/UserManager#DISALLOW_ADJUST_VOLUME>
pub const UserManager_DISALLOW_ADJUST_VOLUME : String = "no_adjust_volume"

///|
/// Docs: <https://developer.android.com/reference/android/os/UserManager#DISALLOW_AIRPLANE_MODE>
pub const UserManager_DISALLOW_AIRPLANE_MODE : String = "no_airplane_mode"

///|
/// Docs: <https://developer.android.com/reference/android/os/UserManager#DISALLOW_AMBIENT_DISPLAY>
pub const UserManager_DISALLOW_AMBIENT_DISPLAY : String = "no_ambient_display"

///|
/// Docs: <https://developer.android.com/reference/android/os/UserManager#DISALLOW_APPS_CONTROL>
pub const UserManager_DISALLOW_APPS_CONTROL : String = "no_control_apps"

///|
/// Docs: <https://developer.android.com/reference/android/os/UserManager#DISALLOW_ASSIST_CONTENT>
pub const UserManager_DISALLOW_ASSIST_CONTENT : String = "no_assist_content"

///|
/// Docs: <https://developer.android.com/reference/android/os/UserManager#DISALLOW_AUTOFILL>
pub const UserManager_DISALLOW_AUTOFILL : String = "no_autofill"

///|
/// Docs: <https://developer.android.com/reference/android/os/UserManager#DISALLOW_BLUETOOTH>
pub const UserManager_DISALLOW_BLUETOOTH : String = "no_bluetooth"

///|
/// Docs: <https://developer.android.com/reference/android/os/UserManager#DISALLOW_BLUETOOTH_SHARING>
pub const UserManager_DISALLOW_BLUETOOTH_SHARING : String = "no_bluetooth_sharing"

///|
/// Docs: <https://developer.android.com/reference/android/os/UserManager#DISALLOW_CAMERA_TOGGLE>
pub const UserManager_DISALLOW_CAMERA_TOGGLE : String = "disallow_camera_toggle"

///|
/// Docs: <https://developer.android.com/reference/android/os/UserManager#DISALLOW_CELLULAR_2G>
pub const UserManager_DISALLOW_CELLULAR_2G : String = "no_cellular_2g"

///|
/// Docs: <https://developer.android.com/reference/android/os/UserManager#DISALLOW_CHANGE_WIFI_STATE>
pub const UserManager_DISALLOW_CHANGE_WIFI_STATE : String = "no_change_wifi_state"

///|
/// Docs: <https://developer.android.com/reference/android/os/UserManager#DISALLOW_CONFIG_BLUETOOTH>
pub const UserManager_DISALLOW_CONFIG_BLUETOOTH : String = "no_config_bluetooth"

///|
/// Docs: <https://developer.android.com/reference/android/os/UserManager#DISALLOW_CONFIG_BRIGHTNESS>
pub const UserManager_DISALLOW_CONFIG_BRIGHTNESS : String = "no_config_brightness"

///|
/// Docs: <https://developer.android.com/reference/android/os/UserManager#DISALLOW_CONFIG_CELL_BROADCASTS>
pub const UserManager_DISALLOW_CONFIG_CELL_BROADCASTS : String = "no_config_cell_broadcasts"

///|
/// Docs: <https://developer.android.com/reference/android/os/UserManager#DISALLOW_CONFIG_CREDENTIALS>
pub const UserManager_DISALLOW_CONFIG_CREDENTIALS : String = "no_config_credentials"

///|
/// Docs: <https://developer.android.com/reference/android/os/UserManager#DISALLOW_CONFIG_DATE_TIME>
pub const UserManager_DISALLOW_CONFIG_DATE_TIME : String = "no_config_date_time"

///|
/// Docs: <https://developer.android.com/reference/android/os/UserManager#DISALLOW_CONFIG_DEFAULT_APPS>
pub const UserManager_DISALLOW_CONFIG_DEFAULT_APPS : String = "disallow_config_default_apps"

///|
/// Docs: <https://developer.android.com/reference/android/os/UserManager#DISALLOW_CONFIG_LOCALE>
pub const UserManager_DISALLOW_CONFIG_LOCALE : String = "no_config_locale"

///|
/// Docs: <https://developer.android.com/reference/android/os/UserManager#DISALLOW_CONFIG_LOCATION>
pub const UserManager_DISALLOW_CONFIG_LOCATION : String = "no_config_location"

///|
/// Docs: <https://developer.android.com/reference/android/os/UserManager#DISALLOW_CONFIG_MOBILE_NETWORKS>
pub const UserManager_DISALLOW_CONFIG_MOBILE_NETWORKS : String = "no_config_mobile_networks"

///|
/// Docs: <https://developer.android.com/reference/android/os/UserManager#DISALLOW_CONFIG_PRIVATE_DNS>
pub const UserManager_DISALLOW_CONFIG_PRIVATE_DNS : String = "disallow_config_private_dns"

///|
/// Docs: <https://developer.android.com/reference/android/os/UserManager#DISALLOW_CONFIG_SCREEN_TIMEOUT>
pub const UserManager_DISALLOW_CONFIG_SCREEN_TIMEOUT : String = "no_config_screen_timeout"

///|
/// Docs: <https://developer.android.com/reference/android/os/UserManager#DISALLOW_CONFIG_TETHERING>
pub const UserManager_DISALLOW_CONFIG_TETHERING : String = "no_config_tethering"

///|
/// Docs: <https://developer.android.com/reference/android/os/UserManager#DISALLOW_CONFIG_VPN>
pub const UserManager_DISALLOW_CONFIG_VPN : String = "no_config_vpn"

///|
/// Docs: <https://developer.android.com/reference/android/os/UserManager#DISALLOW_CONFIG_WIFI>
pub const UserManager_DISALLOW_CONFIG_WIFI : String = "no_config_wifi"

///|
/// Docs: <https://developer.android.com/reference/android/os/UserManager#DISALLOW_CONTENT_CAPTURE>
pub const UserManager_DISALLOW_CONTENT_CAPTURE : String = "no_content_capture"

///|
/// Docs: <https://developer.android.com/reference/android/os/UserManager#DISALLOW_CONTENT_SUGGESTIONS>
pub const UserManager_DISALLOW_CONTENT_SUGGESTIONS : String = "no_content_suggestions"

///|
/// Docs: <https://developer.android.com/reference/android/os/UserManager#DISALLOW_CREATE_WINDOWS>
pub const UserManager_DISALLOW_CREATE_WINDOWS : String = "no_create_windows"

///|
/// Docs: <https://developer.android.com/reference/android/os/UserManager#DISALLOW_CROSS_PROFILE_COPY_PASTE>
pub const UserManager_DISALLOW_CROSS_PROFILE_COPY_PASTE : String = "no_cross_profile_copy_paste"

///|
/// Docs: <https://developer.android.com/reference/android/os/UserManager#DISALLOW_DATA_ROAMING>
pub const UserManager_DISALLOW_DATA_ROAMING : String = "no_data_roaming"

///|
/// Docs: <https://developer.android.com/reference/android/os/UserManager#DISALLOW_DEBUGGING_FEATURES>
pub const UserManager_DISALLOW_DEBUGGING_FEATURES : String = "no_debugging_features"

///|
/// Docs: <https://developer.android.com/reference/android/os/UserManager#DISALLOW_FACTORY_RESET>
pub const UserManager_DISALLOW_FACTORY_RESET : String = "no_factory_reset"

///|
/// Docs: <https://developer.android.com/reference/android/os/UserManager#DISALLOW_FUN>
pub const UserManager_DISALLOW_FUN : String = "no_fun"

///|
/// Docs: <https://developer.android.com/reference/android/os/UserManager#DISALLOW_GRANT_ADMIN>
pub const UserManager_DISALLOW_GRANT_ADMIN : String = "no_grant_admin"

///|
/// Docs: <https://developer.android.com/reference/android/os/UserManager#DISALLOW_INSTALL_APPS>
pub const UserManager_DISALLOW_INSTALL_APPS : String = "no_install_apps"

///|
/// Docs: <https://developer.android.com/reference/android/os/UserManager#DISALLOW_INSTALL_UNKNOWN_SOURCES>
pub const UserManager_DISALLOW_INSTALL_UNKNOWN_SOURCES : String = "no_install_unknown_sources"

///|
/// Docs: <https://developer.android.com/reference/android/os/UserManager#DISALLOW_INSTALL_UNKNOWN_SOURCES_GLOBALLY>
pub const UserManager_DISALLOW_INSTALL_UNKNOWN_SOURCES_GLOBALLY : String = "no_install_unknown_sources_globally"

///|
/// Docs: <https://developer.android.com/reference/android/os/UserManager#DISALLOW_MICROPHONE_TOGGLE>
pub const UserManager_DISALLOW_MICROPHONE_TOGGLE : String = "disallow_microphone_toggle"

///|
/// Docs: <https://developer.android.com/reference/android/os/UserManager#DISALLOW_MODIFY_ACCOUNTS>
pub const UserManager_DISALLOW_MODIFY_ACCOUNTS : String = "no_modify_accounts"

///|
/// Docs: <https://developer.android.com/reference/android/os/UserManager#DISALLOW_MOUNT_PHYSICAL_MEDIA>
pub const UserManager_DISALLOW_MOUNT_PHYSICAL_MEDIA : String = "no_physical_media"

///|
/// Docs: <https://developer.android.com/reference/android/os/UserManager#DISALLOW_NEAR_FIELD_COMMUNICATION_RADIO>
pub const UserManager_DISALLOW_NEAR_FIELD_COMMUNICATION_RADIO : String = "no_near_field_communication_radio"

///|
/// Docs: <https://developer.android.com/reference/android/os/UserManager#DISALLOW_NETWORK_RESET>
pub const UserManager_DISALLOW_NETWORK_RESET : String = "no_network_reset"

///|
/// Docs: <https://developer.android.com/reference/android/os/UserManager#DISALLOW_OUTGOING_BEAM>
pub const UserManager_DISALLOW_OUTGOING_BEAM : String = "no_outgoing_beam"

///|
/// Docs: <https://developer.android.com/reference/android/os/UserManager#DISALLOW_OUTGOING_CALLS>
pub const UserManager_DISALLOW_OUTGOING_CALLS : String = "no_outgoing_calls"

///|
/// Docs: <https://developer.android.com/reference/android/os/UserManager#DISALLOW_PRINTING>
pub const UserManager_DISALLOW_PRINTING : String = "no_printing"

///|
/// Docs: <https://developer.android.com/reference/android/os/UserManager#DISALLOW_REMOVE_MANAGED_PROFILE>
pub const UserManager_DISALLOW_REMOVE_MANAGED_PROFILE : String = "no_remove_managed_profile"

///|
/// Docs: <https://developer.android.com/reference/android/os/UserManager#DISALLOW_REMOVE_USER>
pub const UserManager_DISALLOW_REMOVE_USER : String = "no_remove_user"

///|
/// Docs: <https://developer.android.com/reference/android/os/UserManager#DISALLOW_SAFE_BOOT>
pub const UserManager_DISALLOW_SAFE_BOOT : String = "no_safe_boot"

///|
/// Docs: <https://developer.android.com/reference/android/os/UserManager#DISALLOW_SET_USER_ICON>
pub const UserManager_DISALLOW_SET_USER_ICON : String = "no_set_user_icon"

///|
/// Docs: <https://developer.android.com/reference/android/os/UserManager#DISALLOW_SET_WALLPAPER>
pub const UserManager_DISALLOW_SET_WALLPAPER : String = "no_set_wallpaper"

///|
/// Docs: <https://developer.android.com/reference/android/os/UserManager#DISALLOW_SHARE_INTO_MANAGED_PROFILE>
pub const UserManager_DISALLOW_SHARE_INTO_MANAGED_PROFILE : String = "no_sharing_into_profile"

///|
/// Docs: <https://developer.android.com/reference/android/os/UserManager#DISALLOW_SHARE_LOCATION>
pub const UserManager_DISALLOW_SHARE_LOCATION : String = "no_share_location"

///|
/// Docs: <https://developer.android.com/reference/android/os/UserManager#DISALLOW_SHARING_ADMIN_CONFIGURED_WIFI>
pub const UserManager_DISALLOW_SHARING_ADMIN_CONFIGURED_WIFI : String = "no_sharing_admin_configured_wifi"

///|
/// Docs: <https://developer.android.com/reference/android/os/UserManager#DISALLOW_SIM_GLOBALLY>
pub const UserManager_DISALLOW_SIM_GLOBALLY : String = "no_sim_globally"

///|
/// Docs: <https://developer.android.com/reference/android/os/UserManager#DISALLOW_SMS>
pub const UserManager_DISALLOW_SMS : String = "no_sms"

///|
/// Docs: <https://developer.android.com/reference/android/os/UserManager#DISALLOW_SYSTEM_ERROR_DIALOGS>
pub const UserManager_DISALLOW_SYSTEM_ERROR_DIALOGS : String = "no_system_error_dialogs"

///|
/// Docs: <https://developer.android.com/reference/android/os/UserManager#DISALLOW_ULTRA_WIDEBAND_RADIO>
pub const UserManager_DISALLOW_ULTRA_WIDEBAND_RADIO : String = "no_ultra_wideband_radio"

///|
/// Docs: <https://developer.android.com/reference/android/os/UserManager#DISALLOW_UNIFIED_PASSWORD>
pub const UserManager_DISALLOW_UNIFIED_PASSWORD : String = "no_unified_password"

///|
/// Docs: <https://developer.android.com/reference/android/os/UserManager#DISALLOW_UNINSTALL_APPS>
pub const UserManager_DISALLOW_UNINSTALL_APPS : String = "no_uninstall_apps"

///|
/// Docs: <https://developer.android.com/reference/android/os/UserManager#DISALLOW_UNMUTE_MICROPHONE>
pub const UserManager_DISALLOW_UNMUTE_MICROPHONE : String = "no_unmute_microphone"

///|
/// Docs: <https://developer.android.com/reference/android/os/UserManager#DISALLOW_USB_FILE_TRANSFER>
pub const UserManager_DISALLOW_USB_FILE_TRANSFER : String = "no_usb_file_transfer"

///|
/// Docs: <https://developer.android.com/reference/android/os/UserManager#DISALLOW_USER_SWITCH>
pub const UserManager_DISALLOW_USER_SWITCH : String = "no_user_switch"

///|
/// Docs: <https://developer.android.com/reference/android/os/UserManager#DISALLOW_WIFI_DIRECT>
pub const UserManager_DISALLOW_WIFI_DIRECT : String = "no_wifi_direct"

///|
/// Docs: <https://developer.android.com/reference/android/os/UserManager#DISALLOW_WIFI_TETHERING>
pub const UserManager_DISALLOW_WIFI_TETHERING : String = "no_wifi_tethering"

///|
/// Docs: <https://developer.android.com/reference/android/os/UserManager#ENSURE_VERIFY_APPS>
pub const UserManager_ENSURE_VERIFY_APPS : String = "ensure_verify_apps"

///|
/// Docs: <https://developer.android.com/reference/android/os/UserManager#KEY_RESTRICTIONS_PENDING>
pub const UserManager_KEY_RESTRICTIONS_PENDING : String = "restrictions_pending"

///|
/// Docs: <https://developer.android.com/reference/android/os/UserManager#QUIET_MODE_DISABLE_ONLY_IF_CREDENTIAL_NOT_REQUIRED>
pub const UserManager_QUIET_MODE_DISABLE_ONLY_IF_CREDENTIAL_NOT_REQUIRED : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/os/UserManager#USER_CREATION_FAILED_NOT_PERMITTED>
pub const UserManager_USER_CREATION_FAILED_NOT_PERMITTED : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/os/UserManager#USER_CREATION_FAILED_NO_MORE_USERS>
pub const UserManager_USER_CREATION_FAILED_NO_MORE_USERS : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/os/UserManager#USER_OPERATION_ERROR_CURRENT_USER>
pub const UserManager_USER_OPERATION_ERROR_CURRENT_USER : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/os/UserManager#USER_OPERATION_ERROR_LOW_STORAGE>
pub const UserManager_USER_OPERATION_ERROR_LOW_STORAGE : Int32 = 5

///|
/// Docs: <https://developer.android.com/reference/android/os/UserManager#USER_OPERATION_ERROR_MANAGED_PROFILE>
pub const UserManager_USER_OPERATION_ERROR_MANAGED_PROFILE : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/os/UserManager#USER_OPERATION_ERROR_MAX_RUNNING_USERS>
pub const UserManager_USER_OPERATION_ERROR_MAX_RUNNING_USERS : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/os/UserManager#USER_OPERATION_ERROR_MAX_USERS>
pub const UserManager_USER_OPERATION_ERROR_MAX_USERS : Int32 = 6

///|
/// Docs: <https://developer.android.com/reference/android/os/UserManager#USER_OPERATION_ERROR_UNKNOWN>
pub const UserManager_USER_OPERATION_ERROR_UNKNOWN : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/os/UserManager#USER_OPERATION_SUCCESS>
pub const UserManager_USER_OPERATION_SUCCESS : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/os/UserManager#USER_TYPE_PROFILE_CLONE>
pub const UserManager_USER_TYPE_PROFILE_CLONE : String = "android.os.usertype.profile.CLONE"

///|
/// Docs: <https://developer.android.com/reference/android/os/UserManager#USER_TYPE_PROFILE_MANAGED>
pub const UserManager_USER_TYPE_PROFILE_MANAGED : String = "android.os.usertype.profile.MANAGED"

///|
/// Docs: <https://developer.android.com/reference/android/os/UserManager#USER_TYPE_PROFILE_PRIVATE>
pub const UserManager_USER_TYPE_PROFILE_PRIVATE : String = "android.os.usertype.profile.PRIVATE"

///|
let m_user_manager__create_user_creation_intent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/UserManager", b"createUserCreationIntent", b"(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/os/PersistableBundle;)Landroid/content/Intent;",
  true,
)

///|
/// Returns an intent to create a user for the provided name and account name.
/// Docs: <https://developer.android.com/reference/android/os/UserManager#createUserCreationIntent(java.lang.String,%20java.lang.String,%20java.lang.String,%20android.os.PersistableBundle)>
pub fn[T : IsPersistableBundle] UserManager::create_user_creation_intent(
  user_name : String?,
  account_name : String?,
  account_type : String?,
  account_options : T?,
) -> @JniRuntime.JObject? {
  let args = m_user_manager__create_user_creation_intent.borrow_args(4)
  args.set_string_opt(0, user_name)
  args.set_string_opt(1, account_name)
  args.set_string_opt(2, account_type)
  let held3 = match account_options {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_persistable_bundle().as_jobject()
  }
  args.set_obj(3, held3)
  let value = m_user_manager__create_user_creation_intent.invoke_static_obj(
    args,
  )
  args.drop_locals()
  m_user_manager__create_user_creation_intent.release_args()
  @JniRuntime.keepalive(held3)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObject::from_jobject(obj))
  }
}

///|
let m_user_manager__get_application_restrictions : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/UserManager", b"getApplicationRestrictions", b"(Ljava/lang/String;)Landroid/os/Bundle;",
  false,
)

///|
/// Returns a `Bundle` containing any saved application restrictions for the context user, for the given package name.
/// Docs: <https://developer.android.com/reference/android/os/UserManager#getApplicationRestrictions(java.lang.String)>
pub fn UserManager::get_application_restrictions(
  self : UserManager,
  package_name : String,
) -> Bundle? {
  let args = m_user_manager__get_application_restrictions.borrow_args(1)
  args.set_string(0, package_name)
  let value = m_user_manager__get_application_restrictions.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_user_manager__get_application_restrictions.release_args()
  match value {
    None => None
    Some(obj) => Some(Bundle::from_jobject(obj))
  }
}

///|
let m_user_manager__get_serial_number_for_user : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/UserManager", b"getSerialNumberForUser", b"(Landroid/os/UserHandle;)J",
  false,
)

///|
/// Return the serial number for a user.
/// Docs: <https://developer.android.com/reference/android/os/UserManager#getSerialNumberForUser(android.os.UserHandle)>
pub fn[T : IsUserHandle] UserManager::get_serial_number_for_user(
  self : UserManager,
  user : T,
) -> Int64 {
  let value = m_user_manager__get_serial_number_for_user.invoke_i64_obj(
    self.0,
    user.as_user_handle().as_jobject(),
  )
  value
}

///|
let m_user_manager__get_user_creation_time : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/UserManager", b"getUserCreationTime", b"(Landroid/os/UserHandle;)J",
  false,
)

///|
/// Returns creation time of the given user.
/// Docs: <https://developer.android.com/reference/android/os/UserManager#getUserCreationTime(android.os.UserHandle)>
pub fn[T : IsUserHandle] UserManager::get_user_creation_time(
  self : UserManager,
  user_handle : T,
) -> Int64 {
  let value = m_user_manager__get_user_creation_time.invoke_i64_obj(
    self.0,
    user_handle.as_user_handle().as_jobject(),
  )
  value
}

///|
let m_user_manager__get_user_for_serial_number : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/UserManager", b"getUserForSerialNumber", b"(J)Landroid/os/UserHandle;",
  false,
)

///|
/// Return the user associated with a serial number previously returned by `#getSerialNumberForUser(UserHandle)`.
/// Docs: <https://developer.android.com/reference/android/os/UserManager#getUserForSerialNumber(long)>
pub fn UserManager::get_user_for_serial_number(
  self : UserManager,
  serial_number : Int64,
) -> UserHandle? {
  let value = m_user_manager__get_user_for_serial_number.invoke_obj_i64(
    self.0,
    serial_number,
  )
  match value {
    None => None
    Some(obj) => Some(UserHandle::from_jobject(obj))
  }
}

///|
let m_user_manager__get_user_restrictions : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/UserManager", b"getUserRestrictions", b"(Landroid/os/UserHandle;)Landroid/os/Bundle;",
  false,
)

///|
/// Returns the user-wide restrictions imposed on the user specified by userHandle.
/// Docs: <https://developer.android.com/reference/android/os/UserManager#getUserRestrictions(android.os.UserHandle)>
pub fn[T : IsUserHandle] UserManager::get_user_restrictions(
  self : UserManager,
  user_handle : T,
) -> Bundle? {
  let value = m_user_manager__get_user_restrictions.invoke_obj_obj(
    self.0,
    user_handle.as_user_handle().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(Bundle::from_jobject(obj))
  }
}

///|
let m_user_manager__has_user_restriction : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/UserManager", b"hasUserRestriction", b"(Ljava/lang/String;)Z", false,
)

///|
/// Returns whether the context user has been disallowed from performing certain actions or setting certain settings.
/// Docs: <https://developer.android.com/reference/android/os/UserManager#hasUserRestriction(java.lang.String)>
pub fn UserManager::has_user_restriction(
  self : UserManager,
  restriction_key : String,
) -> Bool {
  let args = m_user_manager__has_user_restriction.borrow_args(1)
  args.set_string(0, restriction_key)
  let value = m_user_manager__has_user_restriction.invoke_bool(self.0, args)
  args.drop_locals()
  m_user_manager__has_user_restriction.release_args()
  value
}

///|
let m_user_manager__is_admin_user : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/UserManager", b"isAdminUser", b"()Z", false,
)

///|
/// Used to check if the context user is an admin user.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/UserManager#isAdminUser()>
pub fn UserManager::is_admin_user(
  self : UserManager,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_user_manager__is_admin_user.invoke_bool_0(self.0)
  value
}

///|
pub fn UserManager::is_admin_user_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_user_manager__is_demo_user : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/UserManager", b"isDemoUser", b"()Z", false,
)

///|
/// Checks if the context user is a demo user.
/// Docs: <https://developer.android.com/reference/android/os/UserManager#isDemoUser()>
pub fn UserManager::is_demo_user(self : UserManager) -> Bool {
  let value = m_user_manager__is_demo_user.invoke_bool_0(self.0)
  value
}

///|
let m_user_manager__is_headless_system_user_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/UserManager", b"isHeadlessSystemUserMode", b"()Z", true,
)

///|
/// Checks whether the device is running in a headless system user mode.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/UserManager#isHeadlessSystemUserMode()>
pub fn UserManager::is_headless_system_user_mode() -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_user_manager__is_headless_system_user_mode.invoke_static_bool_0()
  value
}

///|
pub fn UserManager::is_headless_system_user_mode_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_user_manager__is_managed_profile : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/UserManager", b"isManagedProfile", b"()Z", false,
)

///|
/// Checks if the context user is a managed profile.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/UserManager#isManagedProfile()>
pub fn UserManager::is_managed_profile(
  self : UserManager,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_user_manager__is_managed_profile.invoke_bool_0(self.0)
  value
}

///|
pub fn UserManager::is_managed_profile_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_user_manager__is_profile : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/UserManager", b"isProfile", b"()Z", false,
)

///|
/// Checks if the context user is running in a profile.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/UserManager#isProfile()>
pub fn UserManager::is_profile(
  self : UserManager,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_user_manager__is_profile.invoke_bool_0(self.0)
  value
}

///|
pub fn UserManager::is_profile_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_user_manager__is_quiet_mode_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/UserManager", b"isQuietModeEnabled", b"(Landroid/os/UserHandle;)Z",
  false,
)

///|
/// Returns whether the given profile is in quiet mode or not.
/// Docs: <https://developer.android.com/reference/android/os/UserManager#isQuietModeEnabled(android.os.UserHandle)>
pub fn[T : IsUserHandle] UserManager::is_quiet_mode_enabled(
  self : UserManager,
  user_handle : T,
) -> Bool {
  let value = m_user_manager__is_quiet_mode_enabled.invoke_bool_obj(
    self.0,
    user_handle.as_user_handle().as_jobject(),
  )
  value
}

///|
let m_user_manager__is_system_user : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/UserManager", b"isSystemUser", b"()Z", false,
)

///|
/// Used to check if the context user is the system user.
/// Docs: <https://developer.android.com/reference/android/os/UserManager#isSystemUser()>
pub fn UserManager::is_system_user(self : UserManager) -> Bool {
  let value = m_user_manager__is_system_user.invoke_bool_0(self.0)
  value
}

///|
let m_user_manager__is_user_a_goat : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/UserManager", b"isUserAGoat", b"()Z", false,
)

///|
/// Used to determine whether the user making this call is subject to teleportations.
/// Docs: <https://developer.android.com/reference/android/os/UserManager#isUserAGoat()>
pub fn UserManager::is_user_a_goat(self : UserManager) -> Bool {
  let value = m_user_manager__is_user_a_goat.invoke_bool_0(self.0)
  value
}

///|
let m_user_manager__is_user_foreground : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/UserManager", b"isUserForeground", b"()Z", false,
)

///|
/// Checks if the context user is running in the foreground.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/UserManager#isUserForeground()>
pub fn UserManager::is_user_foreground(
  self : UserManager,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_user_manager__is_user_foreground.invoke_bool_0(self.0)
  value
}

///|
pub fn UserManager::is_user_foreground_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_user_manager__is_user_running : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/UserManager", b"isUserRunning", b"(Landroid/os/UserHandle;)Z", false,
)

///|
/// Return whether the given user is actively running.
/// Docs: <https://developer.android.com/reference/android/os/UserManager#isUserRunning(android.os.UserHandle)>
pub fn[T : IsUserHandle] UserManager::is_user_running(
  self : UserManager,
  user : T,
) -> Bool {
  let value = m_user_manager__is_user_running.invoke_bool_obj(
    self.0,
    user.as_user_handle().as_jobject(),
  )
  value
}

///|
let m_user_manager__is_user_running_or_stopping : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/UserManager", b"isUserRunningOrStopping", b"(Landroid/os/UserHandle;)Z",
  false,
)

///|
/// Return whether the given user is actively running or stopping.
/// Docs: <https://developer.android.com/reference/android/os/UserManager#isUserRunningOrStopping(android.os.UserHandle)>
pub fn[T : IsUserHandle] UserManager::is_user_running_or_stopping(
  self : UserManager,
  user : T,
) -> Bool {
  let value = m_user_manager__is_user_running_or_stopping.invoke_bool_obj(
    self.0,
    user.as_user_handle().as_jobject(),
  )
  value
}

///|
let m_user_manager__is_user_unlocked : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/UserManager", b"isUserUnlocked", b"()Z", false,
)

///|
/// Return whether the context user is running in an "unlocked" state.
/// Docs: <https://developer.android.com/reference/android/os/UserManager#isUserUnlocked()>
pub fn UserManager::is_user_unlocked(self : UserManager) -> Bool {
  let value = m_user_manager__is_user_unlocked.invoke_bool_0(self.0)
  value
}

///|
let m_user_manager__is_user_unlocked_user_handle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/UserManager", b"isUserUnlocked", b"(Landroid/os/UserHandle;)Z", false,
)

///|
/// Return whether the given user is running in an "unlocked" state.
/// Docs: <https://developer.android.com/reference/android/os/UserManager#isUserUnlocked(android.os.UserHandle)>
pub fn[T : IsUserHandle] UserManager::is_user_unlocked_user_handle(
  self : UserManager,
  user : T,
) -> Bool {
  let value = m_user_manager__is_user_unlocked_user_handle.invoke_bool_obj(
    self.0,
    user.as_user_handle().as_jobject(),
  )
  value
}

///|
let m_user_manager__request_quiet_mode_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/UserManager", b"requestQuietModeEnabled", b"(ZLandroid/os/UserHandle;)Z",
  false,
)

///|
/// Enables or disables quiet mode for a managed profile.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/UserManager#requestQuietModeEnabled(boolean,%20android.os.UserHandle)>
pub fn[T : IsUserHandle] UserManager::request_quiet_mode_enabled(
  self : UserManager,
  enable_quiet_mode : Bool,
  user_handle : T,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let args = m_user_manager__request_quiet_mode_enabled.borrow_args(2)
  args.set_bool(0, enable_quiet_mode)
  let held1 = user_handle.as_user_handle().as_jobject()
  args.set_obj(1, held1)
  let value = m_user_manager__request_quiet_mode_enabled.invoke_bool(
    self.0,
    args,
  )
  m_user_manager__request_quiet_mode_enabled.release_args()
  @JniRuntime.keepalive(held1)
  value
}

///|
pub fn UserManager::request_quiet_mode_enabled_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_user_manager__request_quiet_mode_enabled_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/UserManager", b"requestQuietModeEnabled", b"(ZLandroid/os/UserHandle;I)Z",
  false,
)

///|
/// Perform the same operation as `#requestQuietModeEnabled(boolean, UserHandle)`, but with a flag to tweak the behavior of the request.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/UserManager#requestQuietModeEnabled(boolean,%20android.os.UserHandle,%20int)>
pub fn[T : IsUserHandle] UserManager::request_quiet_mode_enabled_int(
  self : UserManager,
  enable_quiet_mode : Bool,
  user_handle : T,
  flags : Int32,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_user_manager__request_quiet_mode_enabled_int.borrow_args(3)
  args.set_bool(0, enable_quiet_mode)
  let held1 = user_handle.as_user_handle().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, flags)
  let value = m_user_manager__request_quiet_mode_enabled_int.invoke_bool(
    self.0,
    args,
  )
  m_user_manager__request_quiet_mode_enabled_int.release_args()
  @JniRuntime.keepalive(held1)
  value
}

///|
pub fn UserManager::request_quiet_mode_enabled_int_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_user_manager__set_restrictions_challenge : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/UserManager", b"setRestrictionsChallenge", b"(Ljava/lang/String;)Z",
  false,
)

///|
/// Sets a new challenge PIN for restrictions.
/// Docs: <https://developer.android.com/reference/android/os/UserManager#setRestrictionsChallenge(java.lang.String)>
pub fn UserManager::set_restrictions_challenge(
  self : UserManager,
  new_pin : String,
) -> Bool {
  let args = m_user_manager__set_restrictions_challenge.borrow_args(1)
  args.set_string(0, new_pin)
  let value = m_user_manager__set_restrictions_challenge.invoke_bool(
    self.0,
    args,
  )
  args.drop_locals()
  m_user_manager__set_restrictions_challenge.release_args()
  value
}

///|
let m_user_manager__set_user_restriction : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/UserManager", b"setUserRestriction", b"(Ljava/lang/String;Z)V", false,
)

///|
/// Sets the value of a specific restriction on the context user.
/// Docs: <https://developer.android.com/reference/android/os/UserManager#setUserRestriction(java.lang.String,%20boolean)>
pub fn UserManager::set_user_restriction(
  self : UserManager,
  key : String,
  value : Bool,
) -> Unit {
  let args = m_user_manager__set_user_restriction.borrow_args(2)
  args.set_string(0, key)
  args.set_bool(1, value)
  m_user_manager__set_user_restriction.invoke_void(self.0, args)
  args.drop_locals()
  m_user_manager__set_user_restriction.release_args()
}

///|
let m_user_manager__set_user_restrictions : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/UserManager", b"setUserRestrictions", b"(Landroid/os/Bundle;)V", false,
)

///|
/// This will no longer work.
/// Docs: <https://developer.android.com/reference/android/os/UserManager#setUserRestrictions(android.os.Bundle)>
pub fn[T : IsBundle] UserManager::set_user_restrictions(
  self : UserManager,
  restrictions : T,
) -> Unit {
  m_user_manager__set_user_restrictions.invoke_void_obj(
    self.0,
    restrictions.as_bundle().as_jobject(),
  )
}

///|
let m_user_manager__set_user_restrictions_user_handle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/UserManager", b"setUserRestrictions", b"(Landroid/os/Bundle;Landroid/os/UserHandle;)V",
  false,
)

///|
/// This will no longer work.
/// Docs: <https://developer.android.com/reference/android/os/UserManager#setUserRestrictions(android.os.Bundle,%20android.os.UserHandle)>
pub fn[T0 : IsBundle, T1 : IsUserHandle] UserManager::set_user_restrictions_user_handle(
  self : UserManager,
  restrictions : T0,
  user_handle : T1,
) -> Unit {
  m_user_manager__set_user_restrictions_user_handle.invoke_void_obj_obj(
    self.0,
    restrictions.as_bundle().as_jobject(),
    user_handle.as_user_handle().as_jobject(),
  )
}

///|
let m_user_manager__supports_multiple_users : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/UserManager", b"supportsMultipleUsers", b"()Z", true,
)

///|
/// Returns whether this device supports multiple users with their own login and customizable space.
/// Docs: <https://developer.android.com/reference/android/os/UserManager#supportsMultipleUsers()>
pub fn UserManager::supports_multiple_users() -> Bool {
  let value = m_user_manager__supports_multiple_users.invoke_static_bool_0()
  value
}

///|
let m_user_manager__user_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/UserManager", b"getUserCount", b"()I", false,
)

///|
/// Return the number of users currently created on the device.
/// Docs: <https://developer.android.com/reference/android/os/UserManager#getUserCount()>
pub fn UserManager::user_count(self : UserManager) -> Int32 {
  let value = m_user_manager__user_count.invoke_i32_0(self.0)
  value
}

///|
let m_user_manager__user_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/UserManager", b"getUserName", b"()Ljava/lang/String;", false,
)

///|
/// Returns the user name of the context user.
/// Docs: <https://developer.android.com/reference/android/os/UserManager#getUserName()>
pub fn UserManager::user_name(self : UserManager) -> String {
  let value = m_user_manager__user_name.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_user_manager__user_profiles : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/UserManager", b"getUserProfiles", b"()Ljava/util/List;", false,
)

///|
/// Returns a list of UserHandles for profiles associated with the context user, including the user itself.
/// signature: ()Ljava/util/List<Landroid/os/UserHandle;>;
/// Docs: <https://developer.android.com/reference/android/os/UserManager#getUserProfiles()>
pub fn UserManager::user_profiles(
  self : UserManager,
) -> @JavaUtil.List[UserHandle]? {
  let value = m_user_manager__user_profiles.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.List::from_jobject(obj))
  }
}

///|
let m_user_manager__user_restrictions : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/UserManager", b"getUserRestrictions", b"()Landroid/os/Bundle;", false,
)

///|
/// Returns the user-wide restrictions imposed on the context user.
/// Docs: <https://developer.android.com/reference/android/os/UserManager#getUserRestrictions()>
pub fn UserManager::user_restrictions(self : UserManager) -> Bundle? {
  let value = m_user_manager__user_restrictions.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Bundle::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] UserManager::cast(obj : T) -> UserManager? {
  @JniRuntime.cast(obj.as_jobject())
}
