///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller.SessionParams>
/// java: android.content.pm.PackageInstaller$SessionParams
pub struct PackageInstaller_SessionParams(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PackageInstaller_SessionParams with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PackageInstaller_SessionParams with fn from_jobject(
  obj,
) {
  PackageInstaller_SessionParams(obj)
}

///|
pub impl @JniRuntime.JavaObject for PackageInstaller_SessionParams with fn static_class_name() {
  Some(b"android/content/pm/PackageInstaller$SessionParams")
}

///|
pub impl Eq for PackageInstaller_SessionParams with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PackageInstaller_SessionParams with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PackageInstaller_SessionParams with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PackageInstaller_SessionParams with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PackageInstaller_SessionParams with Eq::{equal, not_equal}

///|
pub extend PackageInstaller_SessionParams with Hash::{hash_combine, hash}

///|
pub extend PackageInstaller_SessionParams with Show::{output, to_string}

///|
pub impl @debug.Debug for PackageInstaller_SessionParams with fn to_repr(self) {
  @debug.Repr::opaque_(
    "PackageInstaller_SessionParams",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PackageInstaller_SessionParams with @debug.Debug::{to_repr}

///|
pub(open) trait IsPackageInstaller_SessionParams {
  fn as_package_installer_session_params(Self) -> PackageInstaller_SessionParams
}

///|
pub impl IsPackageInstaller_SessionParams for PackageInstaller_SessionParams with fn as_package_installer_session_params(
  self,
) {
  self
}

///|
pub extend PackageInstaller_SessionParams with IsPackageInstaller_SessionParams::{
  as_package_installer_session_params,
}

///|
pub impl @AndroidOs.IsParcelable for PackageInstaller_SessionParams with fn as_parcelable(
  self,
) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend PackageInstaller_SessionParams with @AndroidOs.IsParcelable::{
  as_parcelable,
}

///|
pub impl @JavaLang.IsObject for PackageInstaller_SessionParams with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PackageInstaller_SessionParams with @JavaLang.IsObject::{as_object}

///|
let f_package_installer_session_params__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/PackageInstaller$SessionParams", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/content/pm/PackageInstaller$SessionParams;>;
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller.SessionParams#CREATOR>
pub fn PackageInstaller_SessionParams::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
]? {
  match f_package_installer_session_params__creator.get_static_obj() {
    None => None
    Some(obj) => Some(@AndroidOs.Parcelable_Creator::from_jobject(obj))
  }
}

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller.SessionParams#MODE_FULL_INSTALL>
pub const PackageInstaller_SessionParams_MODE_FULL_INSTALL : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller.SessionParams#MODE_INHERIT_EXISTING>
pub const PackageInstaller_SessionParams_MODE_INHERIT_EXISTING : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller.SessionParams#PERMISSION_STATE_DEFAULT>
pub const PackageInstaller_SessionParams_PERMISSION_STATE_DEFAULT : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller.SessionParams#PERMISSION_STATE_DENIED>
pub const PackageInstaller_SessionParams_PERMISSION_STATE_DENIED : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller.SessionParams#PERMISSION_STATE_GRANTED>
pub const PackageInstaller_SessionParams_PERMISSION_STATE_GRANTED : Int32 = 1

///|
let f_package_installer_session_params__restricted_permissions_all : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/PackageInstaller$SessionParams", b"RESTRICTED_PERMISSIONS_ALL",
  b"Ljava/util/Set;", true,
)

///|
/// signature: Ljava/util/Set<Ljava/lang/String;>;
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller.SessionParams#RESTRICTED_PERMISSIONS_ALL>
pub fn PackageInstaller_SessionParams::get_restricted_permissions_all() -> @JavaUtil.Set[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  match
    f_package_installer_session_params__restricted_permissions_all.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.Set::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.Set::from_jobject(obj)
  }
}

///|
pub fn PackageInstaller_SessionParams::restricted_permissions_all_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller.SessionParams#USER_ACTION_NOT_REQUIRED>
pub const PackageInstaller_SessionParams_USER_ACTION_NOT_REQUIRED : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller.SessionParams#USER_ACTION_REQUIRED>
pub const PackageInstaller_SessionParams_USER_ACTION_REQUIRED : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller.SessionParams#USER_ACTION_UNSPECIFIED>
pub const PackageInstaller_SessionParams_USER_ACTION_UNSPECIFIED : Int32 = 0

///|
let m_package_installer_session_params__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageInstaller$SessionParams", b"describeContents", b"()I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller.SessionParams#describeContents()>
pub fn PackageInstaller_SessionParams::describe_contents(
  self : PackageInstaller_SessionParams,
) -> Int32 {
  let value = m_package_installer_session_params__describe_contents.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_package_installer_session_params__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageInstaller$SessionParams", b"<init>", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller.SessionParams#SessionParams(int)>
pub fn PackageInstaller_SessionParams::new(
  mode : Int32,
) -> PackageInstaller_SessionParams {
  let made = m_package_installer_session_params__new.invoke_new_i32(mode)
  match made {
    Some(obj) => PackageInstaller_SessionParams::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PackageInstaller_SessionParams::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_package_installer_session_params__set_app_icon : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageInstaller$SessionParams", b"setAppIcon", b"(Landroid/graphics/Bitmap;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller.SessionParams#setAppIcon(android.graphics.Bitmap)>
pub fn[T : @AndroidGraphics.IsBitmap] PackageInstaller_SessionParams::set_app_icon(
  self : PackageInstaller_SessionParams,
  app_icon : T?,
) -> Unit {
  let held0 = match app_icon {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bitmap().as_jobject()
  }
  m_package_installer_session_params__set_app_icon.invoke_void_obj(
    self.0,
    held0,
  )
}

///|
let m_package_installer_session_params__set_app_label : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageInstaller$SessionParams", b"setAppLabel", b"(Ljava/lang/CharSequence;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller.SessionParams#setAppLabel(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] PackageInstaller_SessionParams::set_app_label(
  self : PackageInstaller_SessionParams,
  app_label : T,
) -> Unit {
  m_package_installer_session_params__set_app_label.invoke_void_obj(
    self.0,
    app_label.to_char_sequence(),
  )
}

///|
let m_package_installer_session_params__set_app_package_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageInstaller$SessionParams", b"setAppPackageName", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller.SessionParams#setAppPackageName(java.lang.String)>
pub fn PackageInstaller_SessionParams::set_app_package_name(
  self : PackageInstaller_SessionParams,
  app_package_name : String?,
) -> Unit {
  let args = m_package_installer_session_params__set_app_package_name.borrow_args(
    1,
  )
  args.set_string_opt(0, app_package_name)
  m_package_installer_session_params__set_app_package_name.invoke_void(
    self.0,
    args,
  )
  args.drop_locals()
  m_package_installer_session_params__set_app_package_name.release_args()
}

///|
let m_package_installer_session_params__set_application_enabled_setting_persistent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageInstaller$SessionParams", b"setApplicationEnabledSettingPersistent",
  b"()V", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller.SessionParams#setApplicationEnabledSettingPersistent()>
pub fn PackageInstaller_SessionParams::set_application_enabled_setting_persistent(
  self : PackageInstaller_SessionParams,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  m_package_installer_session_params__set_application_enabled_setting_persistent.invoke_void_0(
    self.0,
  )
}

///|
pub fn PackageInstaller_SessionParams::set_application_enabled_setting_persistent_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_package_installer_session_params__set_auto_revoke_permissions_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageInstaller$SessionParams", b"setAutoRevokePermissionsMode",
  b"(Z)V", false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller.SessionParams#setAutoRevokePermissionsMode(boolean)>
pub fn PackageInstaller_SessionParams::set_auto_revoke_permissions_mode(
  self : PackageInstaller_SessionParams,
  should_auto_revoke : Bool,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  m_package_installer_session_params__set_auto_revoke_permissions_mode.invoke_void_bool(
    self.0,
    should_auto_revoke,
  )
}

///|
pub fn PackageInstaller_SessionParams::set_auto_revoke_permissions_mode_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_package_installer_session_params__set_dont_kill_app : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageInstaller$SessionParams", b"setDontKillApp", b"(Z)V",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller.SessionParams#setDontKillApp(boolean)>
pub fn PackageInstaller_SessionParams::set_dont_kill_app(
  self : PackageInstaller_SessionParams,
  dont_kill_app : Bool,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  m_package_installer_session_params__set_dont_kill_app.invoke_void_bool(
    self.0,
    dont_kill_app,
  )
}

///|
pub fn PackageInstaller_SessionParams::set_dont_kill_app_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_package_installer_session_params__set_install_location : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageInstaller$SessionParams", b"setInstallLocation", b"(I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller.SessionParams#setInstallLocation(int)>
pub fn PackageInstaller_SessionParams::set_install_location(
  self : PackageInstaller_SessionParams,
  install_location : Int32,
) -> Unit {
  m_package_installer_session_params__set_install_location.invoke_void_i32(
    self.0,
    install_location,
  )
}

///|
let m_package_installer_session_params__set_install_reason : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageInstaller$SessionParams", b"setInstallReason", b"(I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller.SessionParams#setInstallReason(int)>
pub fn PackageInstaller_SessionParams::set_install_reason(
  self : PackageInstaller_SessionParams,
  install_reason : Int32,
) -> Unit {
  m_package_installer_session_params__set_install_reason.invoke_void_i32(
    self.0,
    install_reason,
  )
}

///|
let m_package_installer_session_params__set_install_scenario : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageInstaller$SessionParams", b"setInstallScenario", b"(I)V",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller.SessionParams#setInstallScenario(int)>
pub fn PackageInstaller_SessionParams::set_install_scenario(
  self : PackageInstaller_SessionParams,
  install_scenario : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  m_package_installer_session_params__set_install_scenario.invoke_void_i32(
    self.0,
    install_scenario,
  )
}

///|
pub fn PackageInstaller_SessionParams::set_install_scenario_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_package_installer_session_params__set_installer_package_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageInstaller$SessionParams", b"setInstallerPackageName",
  b"(Ljava/lang/String;)V", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller.SessionParams#setInstallerPackageName(java.lang.String)>
pub fn PackageInstaller_SessionParams::set_installer_package_name(
  self : PackageInstaller_SessionParams,
  installer_package_name : String?,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_package_installer_session_params__set_installer_package_name.borrow_args(
    1,
  )
  args.set_string_opt(0, installer_package_name)
  m_package_installer_session_params__set_installer_package_name.invoke_void(
    self.0,
    args,
  )
  args.drop_locals()
  m_package_installer_session_params__set_installer_package_name.release_args()
}

///|
pub fn PackageInstaller_SessionParams::set_installer_package_name_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_package_installer_session_params__set_multi_package : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageInstaller$SessionParams", b"setMultiPackage", b"()V",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller.SessionParams#setMultiPackage()>
pub fn PackageInstaller_SessionParams::set_multi_package(
  self : PackageInstaller_SessionParams,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_package_installer_session_params__set_multi_package.invoke_void_0(self.0)
}

///|
pub fn PackageInstaller_SessionParams::set_multi_package_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_package_installer_session_params__set_originating_uid : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageInstaller$SessionParams", b"setOriginatingUid", b"(I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller.SessionParams#setOriginatingUid(int)>
pub fn PackageInstaller_SessionParams::set_originating_uid(
  self : PackageInstaller_SessionParams,
  originating_uid : Int32,
) -> Unit {
  m_package_installer_session_params__set_originating_uid.invoke_void_i32(
    self.0,
    originating_uid,
  )
}

///|
let m_package_installer_session_params__set_originating_uri : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageInstaller$SessionParams", b"setOriginatingUri", b"(Landroid/net/Uri;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller.SessionParams#setOriginatingUri(android.net.Uri)>
pub fn[T : @AndroidNet.IsUri] PackageInstaller_SessionParams::set_originating_uri(
  self : PackageInstaller_SessionParams,
  originating_uri : T?,
) -> Unit {
  let held0 = match originating_uri {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_uri().as_jobject()
  }
  m_package_installer_session_params__set_originating_uri.invoke_void_obj(
    self.0,
    held0,
  )
}

///|
let m_package_installer_session_params__set_package_source : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageInstaller$SessionParams", b"setPackageSource", b"(I)V",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller.SessionParams#setPackageSource(int)>
pub fn PackageInstaller_SessionParams::set_package_source(
  self : PackageInstaller_SessionParams,
  package_source : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  m_package_installer_session_params__set_package_source.invoke_void_i32(
    self.0,
    package_source,
  )
}

///|
pub fn PackageInstaller_SessionParams::set_package_source_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_package_installer_session_params__set_permission_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageInstaller$SessionParams", b"setPermissionState", b"(Ljava/lang/String;I)Landroid/content/pm/PackageInstaller$SessionParams;",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller.SessionParams#setPermissionState(java.lang.String,%20int)>
pub fn PackageInstaller_SessionParams::set_permission_state(
  self : PackageInstaller_SessionParams,
  permission_name : String,
  state : Int32,
) -> PackageInstaller_SessionParams raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_package_installer_session_params__set_permission_state.borrow_args(
    2,
  )
  args.set_string(0, permission_name)
  args.set_i32(1, state)
  let value = m_package_installer_session_params__set_permission_state.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_package_installer_session_params__set_permission_state.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      PackageInstaller_SessionParams::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => PackageInstaller_SessionParams::from_jobject(obj)
  }
}

///|
pub fn PackageInstaller_SessionParams::set_permission_state_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_package_installer_session_params__set_referrer_uri : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageInstaller$SessionParams", b"setReferrerUri", b"(Landroid/net/Uri;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller.SessionParams#setReferrerUri(android.net.Uri)>
pub fn[T : @AndroidNet.IsUri] PackageInstaller_SessionParams::set_referrer_uri(
  self : PackageInstaller_SessionParams,
  referrer_uri : T?,
) -> Unit {
  let held0 = match referrer_uri {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_uri().as_jobject()
  }
  m_package_installer_session_params__set_referrer_uri.invoke_void_obj(
    self.0,
    held0,
  )
}

///|
let m_package_installer_session_params__set_request_update_ownership : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageInstaller$SessionParams", b"setRequestUpdateOwnership",
  b"(Z)V", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller.SessionParams#setRequestUpdateOwnership(boolean)>
pub fn PackageInstaller_SessionParams::set_request_update_ownership(
  self : PackageInstaller_SessionParams,
  enable : Bool,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  m_package_installer_session_params__set_request_update_ownership.invoke_void_bool(
    self.0,
    enable,
  )
}

///|
pub fn PackageInstaller_SessionParams::set_request_update_ownership_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_package_installer_session_params__set_require_user_action : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageInstaller$SessionParams", b"setRequireUserAction",
  b"(I)V", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller.SessionParams#setRequireUserAction(int)>
pub fn PackageInstaller_SessionParams::set_require_user_action(
  self : PackageInstaller_SessionParams,
  require_user_action : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  m_package_installer_session_params__set_require_user_action.invoke_void_i32(
    self.0,
    require_user_action,
  )
}

///|
pub fn PackageInstaller_SessionParams::set_require_user_action_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_package_installer_session_params__set_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageInstaller$SessionParams", b"setSize", b"(J)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller.SessionParams#setSize(long)>
pub fn PackageInstaller_SessionParams::set_size(
  self : PackageInstaller_SessionParams,
  size_bytes : Int64,
) -> Unit {
  m_package_installer_session_params__set_size.invoke_void_i64(
    self.0,
    size_bytes,
  )
}

///|
let m_package_installer_session_params__set_unarchive_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageInstaller$SessionParams", b"setUnarchiveId", b"(I)V",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller.SessionParams#setUnarchiveId(int)>
pub fn PackageInstaller_SessionParams::set_unarchive_id(
  self : PackageInstaller_SessionParams,
  unarchive_id : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  m_package_installer_session_params__set_unarchive_id.invoke_void_i32(
    self.0,
    unarchive_id,
  )
}

///|
pub fn PackageInstaller_SessionParams::set_unarchive_id_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_package_installer_session_params__set_whitelisted_restricted_permissions : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageInstaller$SessionParams", b"setWhitelistedRestrictedPermissions",
  b"(Ljava/util/Set;)V", false,
)

///|
/// signature: (Ljava/util/Set<Ljava/lang/String;>;)V
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller.SessionParams#setWhitelistedRestrictedPermissions(java.util.Set)>
pub fn[T : @JavaUtil.IsSet] PackageInstaller_SessionParams::set_whitelisted_restricted_permissions(
  self : PackageInstaller_SessionParams,
  permissions : T?,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let held0 = match permissions {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_set().as_jobject()
  }
  m_package_installer_session_params__set_whitelisted_restricted_permissions.invoke_void_obj(
    self.0,
    held0,
  )
}

///|
pub fn PackageInstaller_SessionParams::set_whitelisted_restricted_permissions_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_package_installer_session_params__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageInstaller$SessionParams", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller.SessionParams#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] PackageInstaller_SessionParams::write_to_parcel(
  self : PackageInstaller_SessionParams,
  dest : T,
  flags : Int32,
) -> Unit {
  m_package_installer_session_params__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] PackageInstaller_SessionParams::cast(
  obj : T,
) -> PackageInstaller_SessionParams? {
  @JniRuntime.cast(obj.as_jobject())
}
