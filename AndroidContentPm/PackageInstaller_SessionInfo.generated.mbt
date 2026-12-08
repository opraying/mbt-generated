///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller.SessionInfo>
/// java: android.content.pm.PackageInstaller$SessionInfo
pub struct PackageInstaller_SessionInfo(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PackageInstaller_SessionInfo with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PackageInstaller_SessionInfo with fn from_jobject(
  obj,
) {
  PackageInstaller_SessionInfo(obj)
}

///|
pub impl @JniRuntime.JavaObject for PackageInstaller_SessionInfo with fn static_class_name() {
  Some(b"android/content/pm/PackageInstaller$SessionInfo")
}

///|
pub impl Eq for PackageInstaller_SessionInfo with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PackageInstaller_SessionInfo with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PackageInstaller_SessionInfo with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PackageInstaller_SessionInfo with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PackageInstaller_SessionInfo with Eq::{equal, not_equal}

///|
pub extend PackageInstaller_SessionInfo with Hash::{hash_combine, hash}

///|
pub extend PackageInstaller_SessionInfo with Show::{output, to_string}

///|
pub impl @debug.Debug for PackageInstaller_SessionInfo with fn to_repr(self) {
  @debug.Repr::opaque_(
    "PackageInstaller_SessionInfo",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PackageInstaller_SessionInfo with @debug.Debug::{to_repr}

///|
pub(open) trait IsPackageInstaller_SessionInfo {
  fn as_package_installer_session_info(Self) -> PackageInstaller_SessionInfo
}

///|
pub impl IsPackageInstaller_SessionInfo for PackageInstaller_SessionInfo with fn as_package_installer_session_info(
  self,
) {
  self
}

///|
pub extend PackageInstaller_SessionInfo with IsPackageInstaller_SessionInfo::{
  as_package_installer_session_info,
}

///|
pub impl @AndroidOs.IsParcelable for PackageInstaller_SessionInfo with fn as_parcelable(
  self,
) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend PackageInstaller_SessionInfo with @AndroidOs.IsParcelable::{
  as_parcelable,
}

///|
pub impl @JavaLang.IsObject for PackageInstaller_SessionInfo with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PackageInstaller_SessionInfo with @JavaLang.IsObject::{as_object}

///|
let f_package_installer_session_info__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/PackageInstaller$SessionInfo", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/content/pm/PackageInstaller$SessionInfo;>;
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller.SessionInfo#CREATOR>
pub fn PackageInstaller_SessionInfo::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
]? {
  match f_package_installer_session_info__creator.get_static_obj() {
    None => None
    Some(obj) => Some(@AndroidOs.Parcelable_Creator::from_jobject(obj))
  }
}

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller.SessionInfo#INVALID_ID>
pub const PackageInstaller_SessionInfo_INVALID_ID : Int32 = -1

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller.SessionInfo#SESSION_ACTIVATION_FAILED>
pub const PackageInstaller_SessionInfo_SESSION_ACTIVATION_FAILED : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller.SessionInfo#SESSION_CONFLICT>
pub const PackageInstaller_SessionInfo_SESSION_CONFLICT : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller.SessionInfo#SESSION_NO_ERROR>
pub const PackageInstaller_SessionInfo_SESSION_NO_ERROR : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller.SessionInfo#SESSION_UNKNOWN_ERROR>
pub const PackageInstaller_SessionInfo_SESSION_UNKNOWN_ERROR : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller.SessionInfo#SESSION_VERIFICATION_FAILED>
pub const PackageInstaller_SessionInfo_SESSION_VERIFICATION_FAILED : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller.SessionInfo#STAGED_SESSION_ACTIVATION_FAILED>
pub const PackageInstaller_SessionInfo_STAGED_SESSION_ACTIVATION_FAILED : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller.SessionInfo#STAGED_SESSION_CONFLICT>
pub const PackageInstaller_SessionInfo_STAGED_SESSION_CONFLICT : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller.SessionInfo#STAGED_SESSION_NO_ERROR>
pub const PackageInstaller_SessionInfo_STAGED_SESSION_NO_ERROR : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller.SessionInfo#STAGED_SESSION_UNKNOWN>
pub const PackageInstaller_SessionInfo_STAGED_SESSION_UNKNOWN : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller.SessionInfo#STAGED_SESSION_VERIFICATION_FAILED>
pub const PackageInstaller_SessionInfo_STAGED_SESSION_VERIFICATION_FAILED : Int32 = 1

///|
let m_package_installer_session_info__app_icon : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageInstaller$SessionInfo", b"getAppIcon", b"()Landroid/graphics/Bitmap;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller.SessionInfo#getAppIcon()>
pub fn PackageInstaller_SessionInfo::app_icon(
  self : PackageInstaller_SessionInfo,
) -> @AndroidGraphics.Bitmap? {
  let value = m_package_installer_session_info__app_icon.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.Bitmap::from_jobject(obj))
  }
}

///|
let m_package_installer_session_info__app_label : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageInstaller$SessionInfo", b"getAppLabel", b"()Ljava/lang/CharSequence;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller.SessionInfo#getAppLabel()>
pub fn PackageInstaller_SessionInfo::app_label(
  self : PackageInstaller_SessionInfo,
) -> @JavaLang.CharSequence? {
  let value = m_package_installer_session_info__app_label.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_package_installer_session_info__app_package_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageInstaller$SessionInfo", b"getAppPackageName", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller.SessionInfo#getAppPackageName()>
pub fn PackageInstaller_SessionInfo::app_package_name(
  self : PackageInstaller_SessionInfo,
) -> String? {
  let value = m_package_installer_session_info__app_package_name.invoke_string_0(
    self.0,
  )
  value
}

///|
let m_package_installer_session_info__child_session_ids : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageInstaller$SessionInfo", b"getChildSessionIds", b"()[I",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller.SessionInfo#getChildSessionIds()>
pub fn PackageInstaller_SessionInfo::child_session_ids(
  self : PackageInstaller_SessionInfo,
) -> @JniRuntime.JIntArray raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_package_installer_session_info__child_session_ids.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JIntArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JIntArray::from_jobject(obj)
  }
}

///|
pub fn PackageInstaller_SessionInfo::child_session_ids_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_package_installer_session_info__create_details_intent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageInstaller$SessionInfo", b"createDetailsIntent", b"()Landroid/content/Intent;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller.SessionInfo#createDetailsIntent()>
pub fn PackageInstaller_SessionInfo::create_details_intent(
  self : PackageInstaller_SessionInfo,
) -> @AndroidContent.Intent? {
  let value = m_package_installer_session_info__create_details_intent.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidContent.Intent::from_jobject(obj))
  }
}

///|
let m_package_installer_session_info__created_millis : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageInstaller$SessionInfo", b"getCreatedMillis", b"()J",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller.SessionInfo#getCreatedMillis()>
pub fn PackageInstaller_SessionInfo::created_millis(
  self : PackageInstaller_SessionInfo,
) -> Int64 raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_package_installer_session_info__created_millis.invoke_i64_0(
    self.0,
  )
  value
}

///|
pub fn PackageInstaller_SessionInfo::created_millis_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_package_installer_session_info__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageInstaller$SessionInfo", b"describeContents", b"()I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller.SessionInfo#describeContents()>
pub fn PackageInstaller_SessionInfo::describe_contents(
  self : PackageInstaller_SessionInfo,
) -> Int32 {
  let value = m_package_installer_session_info__describe_contents.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_package_installer_session_info__dont_kill_app : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageInstaller$SessionInfo", b"getDontKillApp", b"()Z",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller.SessionInfo#getDontKillApp()>
pub fn PackageInstaller_SessionInfo::dont_kill_app(
  self : PackageInstaller_SessionInfo,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_package_installer_session_info__dont_kill_app.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn PackageInstaller_SessionInfo::dont_kill_app_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_package_installer_session_info__has_parent_session_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageInstaller$SessionInfo", b"hasParentSessionId", b"()Z",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller.SessionInfo#hasParentSessionId()>
pub fn PackageInstaller_SessionInfo::has_parent_session_id(
  self : PackageInstaller_SessionInfo,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_package_installer_session_info__has_parent_session_id.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn PackageInstaller_SessionInfo::has_parent_session_id_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_package_installer_session_info__install_location : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageInstaller$SessionInfo", b"getInstallLocation", b"()I",
  false,
)

///|
/// Since: Android 27 (API 27) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller.SessionInfo#getInstallLocation()>
pub fn PackageInstaller_SessionInfo::install_location(
  self : PackageInstaller_SessionInfo,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(27)
  let value = m_package_installer_session_info__install_location.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn PackageInstaller_SessionInfo::install_location_available() -> Bool {
  @JniRuntime.api_available(27)
}

///|
let m_package_installer_session_info__install_reason : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageInstaller$SessionInfo", b"getInstallReason", b"()I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller.SessionInfo#getInstallReason()>
pub fn PackageInstaller_SessionInfo::install_reason(
  self : PackageInstaller_SessionInfo,
) -> Int32 {
  let value = m_package_installer_session_info__install_reason.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_package_installer_session_info__installer_attribution_tag : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageInstaller$SessionInfo", b"getInstallerAttributionTag",
  b"()Ljava/lang/String;", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller.SessionInfo#getInstallerAttributionTag()>
pub fn PackageInstaller_SessionInfo::installer_attribution_tag(
  self : PackageInstaller_SessionInfo,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_package_installer_session_info__installer_attribution_tag.invoke_string_0(
    self.0,
  )
  value
}

///|
pub fn PackageInstaller_SessionInfo::installer_attribution_tag_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_package_installer_session_info__installer_package_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageInstaller$SessionInfo", b"getInstallerPackageName",
  b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller.SessionInfo#getInstallerPackageName()>
pub fn PackageInstaller_SessionInfo::installer_package_name(
  self : PackageInstaller_SessionInfo,
) -> String? {
  let value = m_package_installer_session_info__installer_package_name.invoke_string_0(
    self.0,
  )
  value
}

///|
let m_package_installer_session_info__installer_uid : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageInstaller$SessionInfo", b"getInstallerUid", b"()I",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller.SessionInfo#getInstallerUid()>
pub fn PackageInstaller_SessionInfo::installer_uid(
  self : PackageInstaller_SessionInfo,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_package_installer_session_info__installer_uid.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn PackageInstaller_SessionInfo::installer_uid_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_package_installer_session_info__is_active : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageInstaller$SessionInfo", b"isActive", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller.SessionInfo#isActive()>
pub fn PackageInstaller_SessionInfo::is_active(
  self : PackageInstaller_SessionInfo,
) -> Bool {
  let value = m_package_installer_session_info__is_active.invoke_bool_0(self.0)
  value
}

///|
let m_package_installer_session_info__is_application_enabled_setting_persistent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageInstaller$SessionInfo", b"isApplicationEnabledSettingPersistent",
  b"()Z", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller.SessionInfo#isApplicationEnabledSettingPersistent()>
pub fn PackageInstaller_SessionInfo::is_application_enabled_setting_persistent(
  self : PackageInstaller_SessionInfo,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_package_installer_session_info__is_application_enabled_setting_persistent.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn PackageInstaller_SessionInfo::is_application_enabled_setting_persistent_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_package_installer_session_info__is_committed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageInstaller$SessionInfo", b"isCommitted", b"()Z", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller.SessionInfo#isCommitted()>
pub fn PackageInstaller_SessionInfo::is_committed(
  self : PackageInstaller_SessionInfo,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_package_installer_session_info__is_committed.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn PackageInstaller_SessionInfo::is_committed_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_package_installer_session_info__is_multi_package : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageInstaller$SessionInfo", b"isMultiPackage", b"()Z",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller.SessionInfo#isMultiPackage()>
pub fn PackageInstaller_SessionInfo::is_multi_package(
  self : PackageInstaller_SessionInfo,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_package_installer_session_info__is_multi_package.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn PackageInstaller_SessionInfo::is_multi_package_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_package_installer_session_info__is_pre_approval_requested : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageInstaller$SessionInfo", b"isPreApprovalRequested",
  b"()Z", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller.SessionInfo#isPreApprovalRequested()>
pub fn PackageInstaller_SessionInfo::is_pre_approval_requested(
  self : PackageInstaller_SessionInfo,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_package_installer_session_info__is_pre_approval_requested.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn PackageInstaller_SessionInfo::is_pre_approval_requested_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_package_installer_session_info__is_request_update_ownership : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageInstaller$SessionInfo", b"isRequestUpdateOwnership",
  b"()Z", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller.SessionInfo#isRequestUpdateOwnership()>
pub fn PackageInstaller_SessionInfo::is_request_update_ownership(
  self : PackageInstaller_SessionInfo,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_package_installer_session_info__is_request_update_ownership.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn PackageInstaller_SessionInfo::is_request_update_ownership_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_package_installer_session_info__is_sealed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageInstaller$SessionInfo", b"isSealed", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller.SessionInfo#isSealed()>
pub fn PackageInstaller_SessionInfo::is_sealed(
  self : PackageInstaller_SessionInfo,
) -> Bool {
  let value = m_package_installer_session_info__is_sealed.invoke_bool_0(self.0)
  value
}

///|
let m_package_installer_session_info__is_staged : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageInstaller$SessionInfo", b"isStaged", b"()Z", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller.SessionInfo#isStaged()>
pub fn PackageInstaller_SessionInfo::is_staged(
  self : PackageInstaller_SessionInfo,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_package_installer_session_info__is_staged.invoke_bool_0(self.0)
  value
}

///|
pub fn PackageInstaller_SessionInfo::is_staged_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_package_installer_session_info__is_staged_session_active : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageInstaller$SessionInfo", b"isStagedSessionActive", b"()Z",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller.SessionInfo#isStagedSessionActive()>
pub fn PackageInstaller_SessionInfo::is_staged_session_active(
  self : PackageInstaller_SessionInfo,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_package_installer_session_info__is_staged_session_active.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn PackageInstaller_SessionInfo::is_staged_session_active_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_package_installer_session_info__is_staged_session_applied : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageInstaller$SessionInfo", b"isStagedSessionApplied",
  b"()Z", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller.SessionInfo#isStagedSessionApplied()>
pub fn PackageInstaller_SessionInfo::is_staged_session_applied(
  self : PackageInstaller_SessionInfo,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_package_installer_session_info__is_staged_session_applied.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn PackageInstaller_SessionInfo::is_staged_session_applied_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_package_installer_session_info__is_staged_session_failed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageInstaller$SessionInfo", b"isStagedSessionFailed", b"()Z",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller.SessionInfo#isStagedSessionFailed()>
pub fn PackageInstaller_SessionInfo::is_staged_session_failed(
  self : PackageInstaller_SessionInfo,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_package_installer_session_info__is_staged_session_failed.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn PackageInstaller_SessionInfo::is_staged_session_failed_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_package_installer_session_info__is_staged_session_ready : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageInstaller$SessionInfo", b"isStagedSessionReady", b"()Z",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller.SessionInfo#isStagedSessionReady()>
pub fn PackageInstaller_SessionInfo::is_staged_session_ready(
  self : PackageInstaller_SessionInfo,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_package_installer_session_info__is_staged_session_ready.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn PackageInstaller_SessionInfo::is_staged_session_ready_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_package_installer_session_info__is_unarchival : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageInstaller$SessionInfo", b"isUnarchival", b"()Z", false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller.SessionInfo#isUnarchival()>
pub fn PackageInstaller_SessionInfo::is_unarchival(
  self : PackageInstaller_SessionInfo,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_package_installer_session_info__is_unarchival.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn PackageInstaller_SessionInfo::is_unarchival_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_package_installer_session_info__mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageInstaller$SessionInfo", b"getMode", b"()I", false,
)

///|
/// Since: Android 27 (API 27) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller.SessionInfo#getMode()>
pub fn PackageInstaller_SessionInfo::mode(
  self : PackageInstaller_SessionInfo,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(27)
  let value = m_package_installer_session_info__mode.invoke_i32_0(self.0)
  value
}

///|
pub fn PackageInstaller_SessionInfo::mode_available() -> Bool {
  @JniRuntime.api_available(27)
}

///|
let m_package_installer_session_info__originating_uid : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageInstaller$SessionInfo", b"getOriginatingUid", b"()I",
  false,
)

///|
/// Since: Android 27 (API 27) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller.SessionInfo#getOriginatingUid()>
pub fn PackageInstaller_SessionInfo::originating_uid(
  self : PackageInstaller_SessionInfo,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(27)
  let value = m_package_installer_session_info__originating_uid.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn PackageInstaller_SessionInfo::originating_uid_available() -> Bool {
  @JniRuntime.api_available(27)
}

///|
let m_package_installer_session_info__originating_uri : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageInstaller$SessionInfo", b"getOriginatingUri", b"()Landroid/net/Uri;",
  false,
)

///|
/// Since: Android 27 (API 27) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller.SessionInfo#getOriginatingUri()>
pub fn PackageInstaller_SessionInfo::originating_uri(
  self : PackageInstaller_SessionInfo,
) -> @AndroidNet.Uri? raise @JniRuntime.JniError {
  @JniRuntime.require_api(27)
  let value = m_package_installer_session_info__originating_uri.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
pub fn PackageInstaller_SessionInfo::originating_uri_available() -> Bool {
  @JniRuntime.api_available(27)
}

///|
let m_package_installer_session_info__package_source : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageInstaller$SessionInfo", b"getPackageSource", b"()I",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller.SessionInfo#getPackageSource()>
pub fn PackageInstaller_SessionInfo::package_source(
  self : PackageInstaller_SessionInfo,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_package_installer_session_info__package_source.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn PackageInstaller_SessionInfo::package_source_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_package_installer_session_info__parent_session_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageInstaller$SessionInfo", b"getParentSessionId", b"()I",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller.SessionInfo#getParentSessionId()>
pub fn PackageInstaller_SessionInfo::parent_session_id(
  self : PackageInstaller_SessionInfo,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_package_installer_session_info__parent_session_id.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn PackageInstaller_SessionInfo::parent_session_id_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_package_installer_session_info__progress : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageInstaller$SessionInfo", b"getProgress", b"()F", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller.SessionInfo#getProgress()>
pub fn PackageInstaller_SessionInfo::progress(
  self : PackageInstaller_SessionInfo,
) -> Float {
  let value = m_package_installer_session_info__progress.invoke_f32_0(self.0)
  value
}

///|
let m_package_installer_session_info__referrer_uri : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageInstaller$SessionInfo", b"getReferrerUri", b"()Landroid/net/Uri;",
  false,
)

///|
/// Since: Android 27 (API 27) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller.SessionInfo#getReferrerUri()>
pub fn PackageInstaller_SessionInfo::referrer_uri(
  self : PackageInstaller_SessionInfo,
) -> @AndroidNet.Uri? raise @JniRuntime.JniError {
  @JniRuntime.require_api(27)
  let value = m_package_installer_session_info__referrer_uri.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
pub fn PackageInstaller_SessionInfo::referrer_uri_available() -> Bool {
  @JniRuntime.api_available(27)
}

///|
let m_package_installer_session_info__require_user_action : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageInstaller$SessionInfo", b"getRequireUserAction", b"()I",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller.SessionInfo#getRequireUserAction()>
pub fn PackageInstaller_SessionInfo::require_user_action(
  self : PackageInstaller_SessionInfo,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_package_installer_session_info__require_user_action.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn PackageInstaller_SessionInfo::require_user_action_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_package_installer_session_info__session_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageInstaller$SessionInfo", b"getSessionId", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller.SessionInfo#getSessionId()>
pub fn PackageInstaller_SessionInfo::session_id(
  self : PackageInstaller_SessionInfo,
) -> Int32 {
  let value = m_package_installer_session_info__session_id.invoke_i32_0(self.0)
  value
}

///|
let m_package_installer_session_info__size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageInstaller$SessionInfo", b"getSize", b"()J", false,
)

///|
/// Since: Android 27 (API 27) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller.SessionInfo#getSize()>
pub fn PackageInstaller_SessionInfo::size(
  self : PackageInstaller_SessionInfo,
) -> Int64 raise @JniRuntime.JniError {
  @JniRuntime.require_api(27)
  let value = m_package_installer_session_info__size.invoke_i64_0(self.0)
  value
}

///|
pub fn PackageInstaller_SessionInfo::size_available() -> Bool {
  @JniRuntime.api_available(27)
}

///|
let m_package_installer_session_info__staged_session_error_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageInstaller$SessionInfo", b"getStagedSessionErrorCode",
  b"()I", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller.SessionInfo#getStagedSessionErrorCode()>
pub fn PackageInstaller_SessionInfo::staged_session_error_code(
  self : PackageInstaller_SessionInfo,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_package_installer_session_info__staged_session_error_code.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn PackageInstaller_SessionInfo::staged_session_error_code_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_package_installer_session_info__staged_session_error_message : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageInstaller$SessionInfo", b"getStagedSessionErrorMessage",
  b"()Ljava/lang/String;", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller.SessionInfo#getStagedSessionErrorMessage()>
pub fn PackageInstaller_SessionInfo::staged_session_error_message(
  self : PackageInstaller_SessionInfo,
) -> String raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_package_installer_session_info__staged_session_error_message.invoke_string_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
pub fn PackageInstaller_SessionInfo::staged_session_error_message_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_package_installer_session_info__updated_millis : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageInstaller$SessionInfo", b"getUpdatedMillis", b"()J",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller.SessionInfo#getUpdatedMillis()>
pub fn PackageInstaller_SessionInfo::updated_millis(
  self : PackageInstaller_SessionInfo,
) -> Int64 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_package_installer_session_info__updated_millis.invoke_i64_0(
    self.0,
  )
  value
}

///|
pub fn PackageInstaller_SessionInfo::updated_millis_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_package_installer_session_info__user : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageInstaller$SessionInfo", b"getUser", b"()Landroid/os/UserHandle;",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller.SessionInfo#getUser()>
pub fn PackageInstaller_SessionInfo::user(
  self : PackageInstaller_SessionInfo,
) -> @AndroidOs.UserHandle raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_package_installer_session_info__user.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.UserHandle::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.UserHandle::from_jobject(obj)
  }
}

///|
pub fn PackageInstaller_SessionInfo::user_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_package_installer_session_info__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageInstaller$SessionInfo", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller.SessionInfo#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] PackageInstaller_SessionInfo::write_to_parcel(
  self : PackageInstaller_SessionInfo,
  dest : T,
  flags : Int32,
) -> Unit {
  m_package_installer_session_info__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] PackageInstaller_SessionInfo::cast(
  obj : T,
) -> PackageInstaller_SessionInfo? {
  @JniRuntime.cast(obj.as_jobject())
}
