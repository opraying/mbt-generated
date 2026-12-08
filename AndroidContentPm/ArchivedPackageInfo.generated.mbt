///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/ArchivedPackageInfo>
/// java: android.content.pm.ArchivedPackageInfo
pub struct ArchivedPackageInfo(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ArchivedPackageInfo with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ArchivedPackageInfo with fn from_jobject(
  obj,
) {
  ArchivedPackageInfo(obj)
}

///|
pub impl @JniRuntime.JavaObject for ArchivedPackageInfo with fn static_class_name() {
  Some(b"android/content/pm/ArchivedPackageInfo")
}

///|
pub impl Eq for ArchivedPackageInfo with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ArchivedPackageInfo with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ArchivedPackageInfo with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ArchivedPackageInfo with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ArchivedPackageInfo with Eq::{equal, not_equal}

///|
pub extend ArchivedPackageInfo with Hash::{hash_combine, hash}

///|
pub extend ArchivedPackageInfo with Show::{output, to_string}

///|
pub impl @debug.Debug for ArchivedPackageInfo with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ArchivedPackageInfo",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ArchivedPackageInfo with @debug.Debug::{to_repr}

///|
pub(open) trait IsArchivedPackageInfo {
  fn as_archived_package_info(Self) -> ArchivedPackageInfo
}

///|
pub impl IsArchivedPackageInfo for ArchivedPackageInfo with fn as_archived_package_info(
  self,
) {
  self
}

///|
pub extend ArchivedPackageInfo with IsArchivedPackageInfo::{
  as_archived_package_info,
}

///|
pub impl @JavaLang.IsObject for ArchivedPackageInfo with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ArchivedPackageInfo with @JavaLang.IsObject::{as_object}

///|
let m_archived_package_info__default_to_device_protected_storage : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ArchivedPackageInfo", b"getDefaultToDeviceProtectedStorage",
  b"()Ljava/lang/String;", false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/ArchivedPackageInfo#getDefaultToDeviceProtectedStorage()>
pub fn ArchivedPackageInfo::default_to_device_protected_storage(
  self : ArchivedPackageInfo,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_archived_package_info__default_to_device_protected_storage.invoke_string_0(
    self.0,
  )
  value
}

///|
pub fn ArchivedPackageInfo::default_to_device_protected_storage_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_archived_package_info__launcher_activities : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ArchivedPackageInfo", b"getLauncherActivities", b"()Ljava/util/List;",
  false,
)

///|
/// signature: ()Ljava/util/List<Landroid/content/pm/ArchivedActivityInfo;>;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/ArchivedPackageInfo#getLauncherActivities()>
pub fn ArchivedPackageInfo::launcher_activities(
  self : ArchivedPackageInfo,
) -> @JavaUtil.List[ArchivedActivityInfo] raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_archived_package_info__launcher_activities.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
pub fn ArchivedPackageInfo::launcher_activities_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_archived_package_info__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ArchivedPackageInfo", b"<init>", b"(Ljava/lang/String;Landroid/content/pm/SigningInfo;Ljava/util/List;)V",
  false,
)

///|
/// signature: (Ljava/lang/String;Landroid/content/pm/SigningInfo;Ljava/util/List<Landroid/content/pm/ArchivedActivityInfo;>;)V
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/ArchivedPackageInfo#ArchivedPackageInfo(java.lang.String,%20android.content.pm.SigningInfo,%20java.util.List)>
pub fn[T1 : IsSigningInfo, T2 : @JavaUtil.IsList] ArchivedPackageInfo::new(
  package_name : String,
  signing_info : T1,
  launcher_activities : T2,
) -> ArchivedPackageInfo raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_archived_package_info__new.borrow_args(3)
  args.set_string(0, package_name)
  let held1 = signing_info.as_signing_info().as_jobject()
  args.set_obj(1, held1)
  let held2 = launcher_activities.as_list().as_jobject()
  args.set_obj(2, held2)
  let made = m_archived_package_info__new.invoke_new(args)
  args.drop_locals()
  m_archived_package_info__new.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match made {
    Some(obj) => ArchivedPackageInfo::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ArchivedPackageInfo::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn ArchivedPackageInfo::new_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_archived_package_info__package_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ArchivedPackageInfo", b"getPackageName", b"()Ljava/lang/String;",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/ArchivedPackageInfo#getPackageName()>
pub fn ArchivedPackageInfo::package_name(
  self : ArchivedPackageInfo,
) -> String raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_archived_package_info__package_name.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
pub fn ArchivedPackageInfo::package_name_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_archived_package_info__request_legacy_external_storage : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ArchivedPackageInfo", b"getRequestLegacyExternalStorage",
  b"()Ljava/lang/String;", false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/ArchivedPackageInfo#getRequestLegacyExternalStorage()>
pub fn ArchivedPackageInfo::request_legacy_external_storage(
  self : ArchivedPackageInfo,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_archived_package_info__request_legacy_external_storage.invoke_string_0(
    self.0,
  )
  value
}

///|
pub fn ArchivedPackageInfo::request_legacy_external_storage_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_archived_package_info__set_default_to_device_protected_storage : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ArchivedPackageInfo", b"setDefaultToDeviceProtectedStorage",
  b"(Ljava/lang/String;)Landroid/content/pm/ArchivedPackageInfo;", false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/ArchivedPackageInfo#setDefaultToDeviceProtectedStorage(java.lang.String)>
pub fn ArchivedPackageInfo::set_default_to_device_protected_storage(
  self : ArchivedPackageInfo,
  value : String,
) -> ArchivedPackageInfo raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_archived_package_info__set_default_to_device_protected_storage.borrow_args(
    1,
  )
  args.set_string(0, value)
  let value = m_archived_package_info__set_default_to_device_protected_storage.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_archived_package_info__set_default_to_device_protected_storage.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      ArchivedPackageInfo::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ArchivedPackageInfo::from_jobject(obj)
  }
}

///|
pub fn ArchivedPackageInfo::set_default_to_device_protected_storage_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_archived_package_info__set_launcher_activities : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ArchivedPackageInfo", b"setLauncherActivities", b"(Ljava/util/List;)Landroid/content/pm/ArchivedPackageInfo;",
  false,
)

///|
/// signature: (Ljava/util/List<Landroid/content/pm/ArchivedActivityInfo;>;)Landroid/content/pm/ArchivedPackageInfo;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/ArchivedPackageInfo#setLauncherActivities(java.util.List)>
pub fn[T : @JavaUtil.IsList] ArchivedPackageInfo::set_launcher_activities(
  self : ArchivedPackageInfo,
  value : T,
) -> ArchivedPackageInfo raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_archived_package_info__set_launcher_activities.invoke_obj_obj(
    self.0,
    value.as_list().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ArchivedPackageInfo::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ArchivedPackageInfo::from_jobject(obj)
  }
}

///|
pub fn ArchivedPackageInfo::set_launcher_activities_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_archived_package_info__set_package_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ArchivedPackageInfo", b"setPackageName", b"(Ljava/lang/String;)Landroid/content/pm/ArchivedPackageInfo;",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/ArchivedPackageInfo#setPackageName(java.lang.String)>
pub fn ArchivedPackageInfo::set_package_name(
  self : ArchivedPackageInfo,
  value : String,
) -> ArchivedPackageInfo raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_archived_package_info__set_package_name.borrow_args(1)
  args.set_string(0, value)
  let value = m_archived_package_info__set_package_name.invoke_obj(self.0, args)
  args.drop_locals()
  m_archived_package_info__set_package_name.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      ArchivedPackageInfo::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ArchivedPackageInfo::from_jobject(obj)
  }
}

///|
pub fn ArchivedPackageInfo::set_package_name_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_archived_package_info__set_request_legacy_external_storage : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ArchivedPackageInfo", b"setRequestLegacyExternalStorage",
  b"(Ljava/lang/String;)Landroid/content/pm/ArchivedPackageInfo;", false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/ArchivedPackageInfo#setRequestLegacyExternalStorage(java.lang.String)>
pub fn ArchivedPackageInfo::set_request_legacy_external_storage(
  self : ArchivedPackageInfo,
  value : String,
) -> ArchivedPackageInfo raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_archived_package_info__set_request_legacy_external_storage.borrow_args(
    1,
  )
  args.set_string(0, value)
  let value = m_archived_package_info__set_request_legacy_external_storage.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_archived_package_info__set_request_legacy_external_storage.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      ArchivedPackageInfo::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ArchivedPackageInfo::from_jobject(obj)
  }
}

///|
pub fn ArchivedPackageInfo::set_request_legacy_external_storage_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_archived_package_info__set_signing_info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ArchivedPackageInfo", b"setSigningInfo", b"(Landroid/content/pm/SigningInfo;)Landroid/content/pm/ArchivedPackageInfo;",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/ArchivedPackageInfo#setSigningInfo(android.content.pm.SigningInfo)>
pub fn[T : IsSigningInfo] ArchivedPackageInfo::set_signing_info(
  self : ArchivedPackageInfo,
  value : T,
) -> ArchivedPackageInfo raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_archived_package_info__set_signing_info.invoke_obj_obj(
    self.0,
    value.as_signing_info().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ArchivedPackageInfo::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ArchivedPackageInfo::from_jobject(obj)
  }
}

///|
pub fn ArchivedPackageInfo::set_signing_info_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_archived_package_info__set_target_sdk_version : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ArchivedPackageInfo", b"setTargetSdkVersion", b"(I)Landroid/content/pm/ArchivedPackageInfo;",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/ArchivedPackageInfo#setTargetSdkVersion(int)>
pub fn ArchivedPackageInfo::set_target_sdk_version(
  self : ArchivedPackageInfo,
  value : Int32,
) -> ArchivedPackageInfo raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_archived_package_info__set_target_sdk_version.invoke_obj_i32(
    self.0,
    value,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ArchivedPackageInfo::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ArchivedPackageInfo::from_jobject(obj)
  }
}

///|
pub fn ArchivedPackageInfo::set_target_sdk_version_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_archived_package_info__set_user_data_fragile : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ArchivedPackageInfo", b"setUserDataFragile", b"(Ljava/lang/String;)Landroid/content/pm/ArchivedPackageInfo;",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/ArchivedPackageInfo#setUserDataFragile(java.lang.String)>
pub fn ArchivedPackageInfo::set_user_data_fragile(
  self : ArchivedPackageInfo,
  value : String,
) -> ArchivedPackageInfo raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_archived_package_info__set_user_data_fragile.borrow_args(1)
  args.set_string(0, value)
  let value = m_archived_package_info__set_user_data_fragile.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_archived_package_info__set_user_data_fragile.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      ArchivedPackageInfo::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ArchivedPackageInfo::from_jobject(obj)
  }
}

///|
pub fn ArchivedPackageInfo::set_user_data_fragile_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_archived_package_info__set_version_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ArchivedPackageInfo", b"setVersionCode", b"(I)Landroid/content/pm/ArchivedPackageInfo;",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/ArchivedPackageInfo#setVersionCode(int)>
pub fn ArchivedPackageInfo::set_version_code(
  self : ArchivedPackageInfo,
  value : Int32,
) -> ArchivedPackageInfo raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_archived_package_info__set_version_code.invoke_obj_i32(
    self.0,
    value,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ArchivedPackageInfo::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ArchivedPackageInfo::from_jobject(obj)
  }
}

///|
pub fn ArchivedPackageInfo::set_version_code_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_archived_package_info__set_version_code_major : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ArchivedPackageInfo", b"setVersionCodeMajor", b"(I)Landroid/content/pm/ArchivedPackageInfo;",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/ArchivedPackageInfo#setVersionCodeMajor(int)>
pub fn ArchivedPackageInfo::set_version_code_major(
  self : ArchivedPackageInfo,
  value : Int32,
) -> ArchivedPackageInfo raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_archived_package_info__set_version_code_major.invoke_obj_i32(
    self.0,
    value,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ArchivedPackageInfo::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ArchivedPackageInfo::from_jobject(obj)
  }
}

///|
pub fn ArchivedPackageInfo::set_version_code_major_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_archived_package_info__signing_info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ArchivedPackageInfo", b"getSigningInfo", b"()Landroid/content/pm/SigningInfo;",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/ArchivedPackageInfo#getSigningInfo()>
pub fn ArchivedPackageInfo::signing_info(
  self : ArchivedPackageInfo,
) -> SigningInfo raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_archived_package_info__signing_info.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      SigningInfo::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => SigningInfo::from_jobject(obj)
  }
}

///|
pub fn ArchivedPackageInfo::signing_info_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_archived_package_info__target_sdk_version : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ArchivedPackageInfo", b"getTargetSdkVersion", b"()I", false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/ArchivedPackageInfo#getTargetSdkVersion()>
pub fn ArchivedPackageInfo::target_sdk_version(
  self : ArchivedPackageInfo,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_archived_package_info__target_sdk_version.invoke_i32_0(self.0)
  value
}

///|
pub fn ArchivedPackageInfo::target_sdk_version_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_archived_package_info__user_data_fragile : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ArchivedPackageInfo", b"getUserDataFragile", b"()Ljava/lang/String;",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/ArchivedPackageInfo#getUserDataFragile()>
pub fn ArchivedPackageInfo::user_data_fragile(
  self : ArchivedPackageInfo,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_archived_package_info__user_data_fragile.invoke_string_0(self.0)
  value
}

///|
pub fn ArchivedPackageInfo::user_data_fragile_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_archived_package_info__version_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ArchivedPackageInfo", b"getVersionCode", b"()I", false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/ArchivedPackageInfo#getVersionCode()>
pub fn ArchivedPackageInfo::version_code(
  self : ArchivedPackageInfo,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_archived_package_info__version_code.invoke_i32_0(self.0)
  value
}

///|
pub fn ArchivedPackageInfo::version_code_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_archived_package_info__version_code_major : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ArchivedPackageInfo", b"getVersionCodeMajor", b"()I", false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/ArchivedPackageInfo#getVersionCodeMajor()>
pub fn ArchivedPackageInfo::version_code_major(
  self : ArchivedPackageInfo,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_archived_package_info__version_code_major.invoke_i32_0(self.0)
  value
}

///|
pub fn ArchivedPackageInfo::version_code_major_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
pub fn[T : @JniRuntime.JavaObject] ArchivedPackageInfo::cast(
  obj : T,
) -> ArchivedPackageInfo? {
  @JniRuntime.cast(obj.as_jobject())
}
