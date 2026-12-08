///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ApplicationInfo>
/// java: android.content.pm.ApplicationInfo
pub struct ApplicationInfo(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ApplicationInfo with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ApplicationInfo with fn from_jobject(obj) {
  ApplicationInfo(obj)
}

///|
pub impl @JniRuntime.JavaObject for ApplicationInfo with fn static_class_name() {
  Some(b"android/content/pm/ApplicationInfo")
}

///|
pub impl Eq for ApplicationInfo with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ApplicationInfo with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ApplicationInfo with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ApplicationInfo with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ApplicationInfo with Eq::{equal, not_equal}

///|
pub extend ApplicationInfo with Hash::{hash_combine, hash}

///|
pub extend ApplicationInfo with Show::{output, to_string}

///|
pub impl @debug.Debug for ApplicationInfo with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ApplicationInfo",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ApplicationInfo with @debug.Debug::{to_repr}

///|
pub(open) trait IsApplicationInfo {
  fn as_application_info(Self) -> ApplicationInfo
}

///|
pub impl IsApplicationInfo for ApplicationInfo with fn as_application_info(self) {
  self
}

///|
pub extend ApplicationInfo with IsApplicationInfo::{as_application_info}

///|
pub impl IsPackageItemInfo for ApplicationInfo with fn as_package_item_info(
  self,
) {
  PackageItemInfo::from_jobject(self.0)
}

///|
pub extend ApplicationInfo with IsPackageItemInfo::{as_package_item_info}

///|
pub impl @AndroidOs.IsParcelable for ApplicationInfo with fn as_parcelable(self) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend ApplicationInfo with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for ApplicationInfo with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ApplicationInfo with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ApplicationInfo#CATEGORY_ACCESSIBILITY>
pub const ApplicationInfo_CATEGORY_ACCESSIBILITY : Int32 = 8

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ApplicationInfo#CATEGORY_AUDIO>
pub const ApplicationInfo_CATEGORY_AUDIO : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ApplicationInfo#CATEGORY_GAME>
pub const ApplicationInfo_CATEGORY_GAME : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ApplicationInfo#CATEGORY_IMAGE>
pub const ApplicationInfo_CATEGORY_IMAGE : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ApplicationInfo#CATEGORY_MAPS>
pub const ApplicationInfo_CATEGORY_MAPS : Int32 = 6

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ApplicationInfo#CATEGORY_NEWS>
pub const ApplicationInfo_CATEGORY_NEWS : Int32 = 5

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ApplicationInfo#CATEGORY_PRODUCTIVITY>
pub const ApplicationInfo_CATEGORY_PRODUCTIVITY : Int32 = 7

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ApplicationInfo#CATEGORY_SOCIAL>
pub const ApplicationInfo_CATEGORY_SOCIAL : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ApplicationInfo#CATEGORY_UNDEFINED>
pub const ApplicationInfo_CATEGORY_UNDEFINED : Int32 = -1

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ApplicationInfo#CATEGORY_VIDEO>
pub const ApplicationInfo_CATEGORY_VIDEO : Int32 = 2

///|
let f_application_info__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/ApplicationInfo", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/content/pm/ApplicationInfo;>;
/// Docs: <https://developer.android.com/reference/android/content/pm/ApplicationInfo#CREATOR>
pub fn ApplicationInfo::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] {
  match f_application_info__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ApplicationInfo#FLAG_ALLOW_BACKUP>
pub const ApplicationInfo_FLAG_ALLOW_BACKUP : Int32 = 32768

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ApplicationInfo#FLAG_ALLOW_CLEAR_USER_DATA>
pub const ApplicationInfo_FLAG_ALLOW_CLEAR_USER_DATA : Int32 = 64

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ApplicationInfo#FLAG_ALLOW_TASK_REPARENTING>
pub const ApplicationInfo_FLAG_ALLOW_TASK_REPARENTING : Int32 = 32

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ApplicationInfo#FLAG_DEBUGGABLE>
pub const ApplicationInfo_FLAG_DEBUGGABLE : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ApplicationInfo#FLAG_EXTERNAL_STORAGE>
pub const ApplicationInfo_FLAG_EXTERNAL_STORAGE : Int32 = 262144

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ApplicationInfo#FLAG_EXTRACT_NATIVE_LIBS>
pub const ApplicationInfo_FLAG_EXTRACT_NATIVE_LIBS : Int32 = 268435456

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ApplicationInfo#FLAG_FACTORY_TEST>
pub const ApplicationInfo_FLAG_FACTORY_TEST : Int32 = 16

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ApplicationInfo#FLAG_FULL_BACKUP_ONLY>
pub const ApplicationInfo_FLAG_FULL_BACKUP_ONLY : Int32 = 67108864

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ApplicationInfo#FLAG_HARDWARE_ACCELERATED>
pub const ApplicationInfo_FLAG_HARDWARE_ACCELERATED : Int32 = 536870912

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ApplicationInfo#FLAG_HAS_CODE>
pub const ApplicationInfo_FLAG_HAS_CODE : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ApplicationInfo#FLAG_INSTALLED>
pub const ApplicationInfo_FLAG_INSTALLED : Int32 = 8388608

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ApplicationInfo#FLAG_IS_DATA_ONLY>
pub const ApplicationInfo_FLAG_IS_DATA_ONLY : Int32 = 16777216

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ApplicationInfo#FLAG_IS_GAME>
pub const ApplicationInfo_FLAG_IS_GAME : Int32 = 33554432

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ApplicationInfo#FLAG_KILL_AFTER_RESTORE>
pub const ApplicationInfo_FLAG_KILL_AFTER_RESTORE : Int32 = 65536

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ApplicationInfo#FLAG_LARGE_HEAP>
pub const ApplicationInfo_FLAG_LARGE_HEAP : Int32 = 1048576

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ApplicationInfo#FLAG_MULTIARCH>
pub const ApplicationInfo_FLAG_MULTIARCH : Int32 = -2147483648

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ApplicationInfo#FLAG_PERSISTENT>
pub const ApplicationInfo_FLAG_PERSISTENT : Int32 = 8

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ApplicationInfo#FLAG_RESIZEABLE_FOR_SCREENS>
pub const ApplicationInfo_FLAG_RESIZEABLE_FOR_SCREENS : Int32 = 4096

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ApplicationInfo#FLAG_RESTORE_ANY_VERSION>
pub const ApplicationInfo_FLAG_RESTORE_ANY_VERSION : Int32 = 131072

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ApplicationInfo#FLAG_STOPPED>
pub const ApplicationInfo_FLAG_STOPPED : Int32 = 2097152

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ApplicationInfo#FLAG_SUPPORTS_LARGE_SCREENS>
pub const ApplicationInfo_FLAG_SUPPORTS_LARGE_SCREENS : Int32 = 2048

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ApplicationInfo#FLAG_SUPPORTS_NORMAL_SCREENS>
pub const ApplicationInfo_FLAG_SUPPORTS_NORMAL_SCREENS : Int32 = 1024

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ApplicationInfo#FLAG_SUPPORTS_RTL>
pub const ApplicationInfo_FLAG_SUPPORTS_RTL : Int32 = 4194304

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ApplicationInfo#FLAG_SUPPORTS_SCREEN_DENSITIES>
pub const ApplicationInfo_FLAG_SUPPORTS_SCREEN_DENSITIES : Int32 = 8192

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ApplicationInfo#FLAG_SUPPORTS_SMALL_SCREENS>
pub const ApplicationInfo_FLAG_SUPPORTS_SMALL_SCREENS : Int32 = 512

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ApplicationInfo#FLAG_SUPPORTS_XLARGE_SCREENS>
pub const ApplicationInfo_FLAG_SUPPORTS_XLARGE_SCREENS : Int32 = 524288

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ApplicationInfo#FLAG_SUSPENDED>
pub const ApplicationInfo_FLAG_SUSPENDED : Int32 = 1073741824

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ApplicationInfo#FLAG_SYSTEM>
pub const ApplicationInfo_FLAG_SYSTEM : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ApplicationInfo#FLAG_TEST_ONLY>
pub const ApplicationInfo_FLAG_TEST_ONLY : Int32 = 256

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ApplicationInfo#FLAG_UPDATED_SYSTEM_APP>
pub const ApplicationInfo_FLAG_UPDATED_SYSTEM_APP : Int32 = 128

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ApplicationInfo#FLAG_USES_CLEARTEXT_TRAFFIC>
pub const ApplicationInfo_FLAG_USES_CLEARTEXT_TRAFFIC : Int32 = 134217728

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ApplicationInfo#FLAG_VM_SAFE_MODE>
pub const ApplicationInfo_FLAG_VM_SAFE_MODE : Int32 = 16384

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ApplicationInfo#GWP_ASAN_ALWAYS>
pub const ApplicationInfo_GWP_ASAN_ALWAYS : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ApplicationInfo#GWP_ASAN_DEFAULT>
pub const ApplicationInfo_GWP_ASAN_DEFAULT : Int32 = -1

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ApplicationInfo#GWP_ASAN_NEVER>
pub const ApplicationInfo_GWP_ASAN_NEVER : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ApplicationInfo#MEMTAG_ASYNC>
pub const ApplicationInfo_MEMTAG_ASYNC : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ApplicationInfo#MEMTAG_DEFAULT>
pub const ApplicationInfo_MEMTAG_DEFAULT : Int32 = -1

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ApplicationInfo#MEMTAG_OFF>
pub const ApplicationInfo_MEMTAG_OFF : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ApplicationInfo#MEMTAG_SYNC>
pub const ApplicationInfo_MEMTAG_SYNC : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ApplicationInfo#RAW_EXTERNAL_STORAGE_ACCESS_DEFAULT>
pub const ApplicationInfo_RAW_EXTERNAL_STORAGE_ACCESS_DEFAULT : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ApplicationInfo#RAW_EXTERNAL_STORAGE_ACCESS_NOT_REQUESTED>
pub const ApplicationInfo_RAW_EXTERNAL_STORAGE_ACCESS_NOT_REQUESTED : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ApplicationInfo#RAW_EXTERNAL_STORAGE_ACCESS_REQUESTED>
pub const ApplicationInfo_RAW_EXTERNAL_STORAGE_ACCESS_REQUESTED : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ApplicationInfo#ZEROINIT_DEFAULT>
pub const ApplicationInfo_ZEROINIT_DEFAULT : Int32 = -1

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ApplicationInfo#ZEROINIT_DISABLED>
pub const ApplicationInfo_ZEROINIT_DISABLED : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ApplicationInfo#ZEROINIT_ENABLED>
pub const ApplicationInfo_ZEROINIT_ENABLED : Int32 = 1

///|
let f_application_info__app_component_factory : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/ApplicationInfo", b"appComponentFactory", b"Ljava/lang/String;",
  false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/ApplicationInfo#appComponentFactory>
pub fn ApplicationInfo::get_app_component_factory(
  self : ApplicationInfo,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  match f_application_info__app_component_factory.get_obj(self.0) {
    None => None
    Some(obj) => Some(obj.as_string())
  }
}

///|
pub fn ApplicationInfo::app_component_factory_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
pub fn ApplicationInfo::set_app_component_factory(
  self : ApplicationInfo,
  value : String,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let held = match @JniRuntime.jstring(value) {
    None => @JniRuntime.null_object()
    Some(obj) => obj
  }
  f_application_info__app_component_factory.set_obj(self.0, Some(held))
  @JniRuntime.keepalive(held)
}

///|
let f_application_info__backup_agent_name : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/ApplicationInfo", b"backupAgentName", b"Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ApplicationInfo#backupAgentName>
pub fn ApplicationInfo::get_backup_agent_name(
  self : ApplicationInfo,
) -> String? {
  match f_application_info__backup_agent_name.get_obj(self.0) {
    None => None
    Some(obj) => Some(obj.as_string())
  }
}

///|
pub fn ApplicationInfo::set_backup_agent_name(
  self : ApplicationInfo,
  value : String,
) -> Unit {
  let held = match @JniRuntime.jstring(value) {
    None => @JniRuntime.null_object()
    Some(obj) => obj
  }
  f_application_info__backup_agent_name.set_obj(self.0, Some(held))
  @JniRuntime.keepalive(held)
}

///|
let f_application_info__category : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/ApplicationInfo", b"category", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ApplicationInfo#category>
pub fn ApplicationInfo::get_category(self : ApplicationInfo) -> Int32 {
  f_application_info__category.get_i32(self.0)
}

///|
pub fn ApplicationInfo::set_category(
  self : ApplicationInfo,
  value : Int32,
) -> Unit {
  f_application_info__category.set_i32(self.0, value)
}

///|
let f_application_info__class_name : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/ApplicationInfo", b"className", b"Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ApplicationInfo#className>
pub fn ApplicationInfo::get_class_name(self : ApplicationInfo) -> String? {
  match f_application_info__class_name.get_obj(self.0) {
    None => None
    Some(obj) => Some(obj.as_string())
  }
}

///|
pub fn ApplicationInfo::set_class_name(
  self : ApplicationInfo,
  value : String,
) -> Unit {
  let held = match @JniRuntime.jstring(value) {
    None => @JniRuntime.null_object()
    Some(obj) => obj
  }
  f_application_info__class_name.set_obj(self.0, Some(held))
  @JniRuntime.keepalive(held)
}

///|
let f_application_info__compatible_width_limit_dp : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/ApplicationInfo", b"compatibleWidthLimitDp", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ApplicationInfo#compatibleWidthLimitDp>
pub fn ApplicationInfo::get_compatible_width_limit_dp(
  self : ApplicationInfo,
) -> Int32 {
  f_application_info__compatible_width_limit_dp.get_i32(self.0)
}

///|
pub fn ApplicationInfo::set_compatible_width_limit_dp(
  self : ApplicationInfo,
  value : Int32,
) -> Unit {
  f_application_info__compatible_width_limit_dp.set_i32(self.0, value)
}

///|
let f_application_info__compile_sdk_version : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/ApplicationInfo", b"compileSdkVersion", b"I", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/ApplicationInfo#compileSdkVersion>
pub fn ApplicationInfo::get_compile_sdk_version(
  self : ApplicationInfo,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  f_application_info__compile_sdk_version.get_i32(self.0)
}

///|
pub fn ApplicationInfo::compile_sdk_version_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
pub fn ApplicationInfo::set_compile_sdk_version(
  self : ApplicationInfo,
  value : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  f_application_info__compile_sdk_version.set_i32(self.0, value)
}

///|
let f_application_info__compile_sdk_version_codename : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/ApplicationInfo", b"compileSdkVersionCodename", b"Ljava/lang/String;",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/ApplicationInfo#compileSdkVersionCodename>
pub fn ApplicationInfo::get_compile_sdk_version_codename(
  self : ApplicationInfo,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  match f_application_info__compile_sdk_version_codename.get_obj(self.0) {
    None => None
    Some(obj) => Some(obj.as_string())
  }
}

///|
pub fn ApplicationInfo::compile_sdk_version_codename_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
pub fn ApplicationInfo::set_compile_sdk_version_codename(
  self : ApplicationInfo,
  value : String?,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let held = match value {
    None => @JniRuntime.null_object()
    Some(text) =>
      match @JniRuntime.jstring(text) {
        None => @JniRuntime.null_object()
        Some(obj) => obj
      }
  }
  f_application_info__compile_sdk_version_codename.set_obj(self.0, Some(held))
  @JniRuntime.keepalive(held)
}

///|
let f_application_info__data_dir : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/ApplicationInfo", b"dataDir", b"Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ApplicationInfo#dataDir>
pub fn ApplicationInfo::get_data_dir(self : ApplicationInfo) -> String? {
  match f_application_info__data_dir.get_obj(self.0) {
    None => None
    Some(obj) => Some(obj.as_string())
  }
}

///|
pub fn ApplicationInfo::set_data_dir(
  self : ApplicationInfo,
  value : String,
) -> Unit {
  let held = match @JniRuntime.jstring(value) {
    None => @JniRuntime.null_object()
    Some(obj) => obj
  }
  f_application_info__data_dir.set_obj(self.0, Some(held))
  @JniRuntime.keepalive(held)
}

///|
let f_application_info__description_res : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/ApplicationInfo", b"descriptionRes", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ApplicationInfo#descriptionRes>
pub fn ApplicationInfo::get_description_res(self : ApplicationInfo) -> Int32 {
  f_application_info__description_res.get_i32(self.0)
}

///|
pub fn ApplicationInfo::set_description_res(
  self : ApplicationInfo,
  value : Int32,
) -> Unit {
  f_application_info__description_res.set_i32(self.0, value)
}

///|
let f_application_info__device_protected_data_dir : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/ApplicationInfo", b"deviceProtectedDataDir", b"Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ApplicationInfo#deviceProtectedDataDir>
pub fn ApplicationInfo::get_device_protected_data_dir(
  self : ApplicationInfo,
) -> String? {
  match f_application_info__device_protected_data_dir.get_obj(self.0) {
    None => None
    Some(obj) => Some(obj.as_string())
  }
}

///|
pub fn ApplicationInfo::set_device_protected_data_dir(
  self : ApplicationInfo,
  value : String,
) -> Unit {
  let held = match @JniRuntime.jstring(value) {
    None => @JniRuntime.null_object()
    Some(obj) => obj
  }
  f_application_info__device_protected_data_dir.set_obj(self.0, Some(held))
  @JniRuntime.keepalive(held)
}

///|
let f_application_info__enabled : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/ApplicationInfo", b"enabled", b"Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ApplicationInfo#enabled>
pub fn ApplicationInfo::get_enabled(self : ApplicationInfo) -> Bool {
  f_application_info__enabled.get_bool(self.0)
}

///|
pub fn ApplicationInfo::set_enabled(
  self : ApplicationInfo,
  value : Bool,
) -> Unit {
  f_application_info__enabled.set_bool(self.0, value)
}

///|
let f_application_info__flags : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/ApplicationInfo", b"flags", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ApplicationInfo#flags>
pub fn ApplicationInfo::get_flags(self : ApplicationInfo) -> Int32 {
  f_application_info__flags.get_i32(self.0)
}

///|
pub fn ApplicationInfo::set_flags(
  self : ApplicationInfo,
  value : Int32,
) -> Unit {
  f_application_info__flags.set_i32(self.0, value)
}

///|
let f_application_info__largest_width_limit_dp : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/ApplicationInfo", b"largestWidthLimitDp", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ApplicationInfo#largestWidthLimitDp>
pub fn ApplicationInfo::get_largest_width_limit_dp(
  self : ApplicationInfo,
) -> Int32 {
  f_application_info__largest_width_limit_dp.get_i32(self.0)
}

///|
pub fn ApplicationInfo::set_largest_width_limit_dp(
  self : ApplicationInfo,
  value : Int32,
) -> Unit {
  f_application_info__largest_width_limit_dp.set_i32(self.0, value)
}

///|
let f_application_info__manage_space_activity_name : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/ApplicationInfo", b"manageSpaceActivityName", b"Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ApplicationInfo#manageSpaceActivityName>
pub fn ApplicationInfo::get_manage_space_activity_name(
  self : ApplicationInfo,
) -> String? {
  match f_application_info__manage_space_activity_name.get_obj(self.0) {
    None => None
    Some(obj) => Some(obj.as_string())
  }
}

///|
pub fn ApplicationInfo::set_manage_space_activity_name(
  self : ApplicationInfo,
  value : String,
) -> Unit {
  let held = match @JniRuntime.jstring(value) {
    None => @JniRuntime.null_object()
    Some(obj) => obj
  }
  f_application_info__manage_space_activity_name.set_obj(self.0, Some(held))
  @JniRuntime.keepalive(held)
}

///|
let f_application_info__min_sdk_version : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/ApplicationInfo", b"minSdkVersion", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ApplicationInfo#minSdkVersion>
pub fn ApplicationInfo::get_min_sdk_version(self : ApplicationInfo) -> Int32 {
  f_application_info__min_sdk_version.get_i32(self.0)
}

///|
pub fn ApplicationInfo::set_min_sdk_version(
  self : ApplicationInfo,
  value : Int32,
) -> Unit {
  f_application_info__min_sdk_version.set_i32(self.0, value)
}

///|
let f_application_info__native_library_dir : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/ApplicationInfo", b"nativeLibraryDir", b"Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ApplicationInfo#nativeLibraryDir>
pub fn ApplicationInfo::get_native_library_dir(
  self : ApplicationInfo,
) -> String? {
  match f_application_info__native_library_dir.get_obj(self.0) {
    None => None
    Some(obj) => Some(obj.as_string())
  }
}

///|
pub fn ApplicationInfo::set_native_library_dir(
  self : ApplicationInfo,
  value : String,
) -> Unit {
  let held = match @JniRuntime.jstring(value) {
    None => @JniRuntime.null_object()
    Some(obj) => obj
  }
  f_application_info__native_library_dir.set_obj(self.0, Some(held))
  @JniRuntime.keepalive(held)
}

///|
let f_application_info__permission : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/ApplicationInfo", b"permission", b"Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ApplicationInfo#permission>
pub fn ApplicationInfo::get_permission(self : ApplicationInfo) -> String? {
  match f_application_info__permission.get_obj(self.0) {
    None => None
    Some(obj) => Some(obj.as_string())
  }
}

///|
pub fn ApplicationInfo::set_permission(
  self : ApplicationInfo,
  value : String,
) -> Unit {
  let held = match @JniRuntime.jstring(value) {
    None => @JniRuntime.null_object()
    Some(obj) => obj
  }
  f_application_info__permission.set_obj(self.0, Some(held))
  @JniRuntime.keepalive(held)
}

///|
let f_application_info__process_name : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/ApplicationInfo", b"processName", b"Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ApplicationInfo#processName>
pub fn ApplicationInfo::get_process_name(self : ApplicationInfo) -> String? {
  match f_application_info__process_name.get_obj(self.0) {
    None => None
    Some(obj) => Some(obj.as_string())
  }
}

///|
pub fn ApplicationInfo::set_process_name(
  self : ApplicationInfo,
  value : String,
) -> Unit {
  let held = match @JniRuntime.jstring(value) {
    None => @JniRuntime.null_object()
    Some(obj) => obj
  }
  f_application_info__process_name.set_obj(self.0, Some(held))
  @JniRuntime.keepalive(held)
}

///|
let f_application_info__public_source_dir : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/ApplicationInfo", b"publicSourceDir", b"Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ApplicationInfo#publicSourceDir>
pub fn ApplicationInfo::get_public_source_dir(
  self : ApplicationInfo,
) -> String? {
  match f_application_info__public_source_dir.get_obj(self.0) {
    None => None
    Some(obj) => Some(obj.as_string())
  }
}

///|
pub fn ApplicationInfo::set_public_source_dir(
  self : ApplicationInfo,
  value : String,
) -> Unit {
  let held = match @JniRuntime.jstring(value) {
    None => @JniRuntime.null_object()
    Some(obj) => obj
  }
  f_application_info__public_source_dir.set_obj(self.0, Some(held))
  @JniRuntime.keepalive(held)
}

///|
let f_application_info__requires_smallest_width_dp : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/ApplicationInfo", b"requiresSmallestWidthDp", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ApplicationInfo#requiresSmallestWidthDp>
pub fn ApplicationInfo::get_requires_smallest_width_dp(
  self : ApplicationInfo,
) -> Int32 {
  f_application_info__requires_smallest_width_dp.get_i32(self.0)
}

///|
pub fn ApplicationInfo::set_requires_smallest_width_dp(
  self : ApplicationInfo,
  value : Int32,
) -> Unit {
  f_application_info__requires_smallest_width_dp.set_i32(self.0, value)
}

///|
let f_application_info__shared_library_files : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/ApplicationInfo", b"sharedLibraryFiles", b"[Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ApplicationInfo#sharedLibraryFiles>
pub fn ApplicationInfo::get_shared_library_files(
  self : ApplicationInfo,
) -> @JniRuntime.JObjectArray[@JavaLang.JString]? {
  match f_application_info__shared_library_files.get_obj(self.0) {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn ApplicationInfo::set_shared_library_files(
  self : ApplicationInfo,
  value : @JniRuntime.JObjectArray[@JavaLang.JString],
) -> Unit {
  f_application_info__shared_library_files.set_obj(
    self.0,
    Some(value.as_jobject()),
  )
}

///|
let f_application_info__source_dir : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/ApplicationInfo", b"sourceDir", b"Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ApplicationInfo#sourceDir>
pub fn ApplicationInfo::get_source_dir(self : ApplicationInfo) -> String? {
  match f_application_info__source_dir.get_obj(self.0) {
    None => None
    Some(obj) => Some(obj.as_string())
  }
}

///|
pub fn ApplicationInfo::set_source_dir(
  self : ApplicationInfo,
  value : String,
) -> Unit {
  let held = match @JniRuntime.jstring(value) {
    None => @JniRuntime.null_object()
    Some(obj) => obj
  }
  f_application_info__source_dir.set_obj(self.0, Some(held))
  @JniRuntime.keepalive(held)
}

///|
let f_application_info__split_names : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/ApplicationInfo", b"splitNames", b"[Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ApplicationInfo#splitNames>
pub fn ApplicationInfo::get_split_names(
  self : ApplicationInfo,
) -> @JniRuntime.JObjectArray[@JavaLang.JString]? {
  match f_application_info__split_names.get_obj(self.0) {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn ApplicationInfo::set_split_names(
  self : ApplicationInfo,
  value : @JniRuntime.JObjectArray[@JavaLang.JString]?,
) -> Unit {
  f_application_info__split_names.set_obj(
    self.0,
    match value {
      None => Some(@JniRuntime.null_object())
      Some(obj) => Some(obj.as_jobject())
    },
  )
}

///|
let f_application_info__split_public_source_dirs : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/ApplicationInfo", b"splitPublicSourceDirs", b"[Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ApplicationInfo#splitPublicSourceDirs>
pub fn ApplicationInfo::get_split_public_source_dirs(
  self : ApplicationInfo,
) -> @JniRuntime.JObjectArray[@JavaLang.JString]? {
  match f_application_info__split_public_source_dirs.get_obj(self.0) {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn ApplicationInfo::set_split_public_source_dirs(
  self : ApplicationInfo,
  value : @JniRuntime.JObjectArray[@JavaLang.JString]?,
) -> Unit {
  f_application_info__split_public_source_dirs.set_obj(
    self.0,
    match value {
      None => Some(@JniRuntime.null_object())
      Some(obj) => Some(obj.as_jobject())
    },
  )
}

///|
let f_application_info__split_source_dirs : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/ApplicationInfo", b"splitSourceDirs", b"[Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ApplicationInfo#splitSourceDirs>
pub fn ApplicationInfo::get_split_source_dirs(
  self : ApplicationInfo,
) -> @JniRuntime.JObjectArray[@JavaLang.JString]? {
  match f_application_info__split_source_dirs.get_obj(self.0) {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn ApplicationInfo::set_split_source_dirs(
  self : ApplicationInfo,
  value : @JniRuntime.JObjectArray[@JavaLang.JString]?,
) -> Unit {
  f_application_info__split_source_dirs.set_obj(
    self.0,
    match value {
      None => Some(@JniRuntime.null_object())
      Some(obj) => Some(obj.as_jobject())
    },
  )
}

///|
let f_application_info__storage_uuid : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/ApplicationInfo", b"storageUuid", b"Ljava/util/UUID;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ApplicationInfo#storageUuid>
pub fn ApplicationInfo::get_storage_uuid(
  self : ApplicationInfo,
) -> @JavaUtil.UUID? {
  match f_application_info__storage_uuid.get_obj(self.0) {
    None => None
    Some(obj) => Some(@JavaUtil.UUID::from_jobject(obj))
  }
}

///|
pub fn ApplicationInfo::set_storage_uuid(
  self : ApplicationInfo,
  value : @JavaUtil.UUID,
) -> Unit {
  f_application_info__storage_uuid.set_obj(self.0, Some(value.as_jobject()))
}

///|
let f_application_info__target_sdk_version : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/ApplicationInfo", b"targetSdkVersion", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ApplicationInfo#targetSdkVersion>
pub fn ApplicationInfo::get_target_sdk_version(self : ApplicationInfo) -> Int32 {
  f_application_info__target_sdk_version.get_i32(self.0)
}

///|
pub fn ApplicationInfo::set_target_sdk_version(
  self : ApplicationInfo,
  value : Int32,
) -> Unit {
  f_application_info__target_sdk_version.set_i32(self.0, value)
}

///|
let f_application_info__task_affinity : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/ApplicationInfo", b"taskAffinity", b"Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ApplicationInfo#taskAffinity>
pub fn ApplicationInfo::get_task_affinity(self : ApplicationInfo) -> String? {
  match f_application_info__task_affinity.get_obj(self.0) {
    None => None
    Some(obj) => Some(obj.as_string())
  }
}

///|
pub fn ApplicationInfo::set_task_affinity(
  self : ApplicationInfo,
  value : String,
) -> Unit {
  let held = match @JniRuntime.jstring(value) {
    None => @JniRuntime.null_object()
    Some(obj) => obj
  }
  f_application_info__task_affinity.set_obj(self.0, Some(held))
  @JniRuntime.keepalive(held)
}

///|
let f_application_info__theme : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/ApplicationInfo", b"theme", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ApplicationInfo#theme>
pub fn ApplicationInfo::get_theme(self : ApplicationInfo) -> Int32 {
  f_application_info__theme.get_i32(self.0)
}

///|
pub fn ApplicationInfo::set_theme(
  self : ApplicationInfo,
  value : Int32,
) -> Unit {
  f_application_info__theme.set_i32(self.0, value)
}

///|
let f_application_info__ui_options : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/ApplicationInfo", b"uiOptions", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ApplicationInfo#uiOptions>
pub fn ApplicationInfo::get_ui_options(self : ApplicationInfo) -> Int32 {
  f_application_info__ui_options.get_i32(self.0)
}

///|
pub fn ApplicationInfo::set_ui_options(
  self : ApplicationInfo,
  value : Int32,
) -> Unit {
  f_application_info__ui_options.set_i32(self.0, value)
}

///|
let f_application_info__uid : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/ApplicationInfo", b"uid", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ApplicationInfo#uid>
pub fn ApplicationInfo::get_uid(self : ApplicationInfo) -> Int32 {
  f_application_info__uid.get_i32(self.0)
}

///|
pub fn ApplicationInfo::set_uid(self : ApplicationInfo, value : Int32) -> Unit {
  f_application_info__uid.set_i32(self.0, value)
}

///|
let m_application_info__are_attributions_user_visible : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ApplicationInfo", b"areAttributionsUserVisible", b"()Z", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/ApplicationInfo#areAttributionsUserVisible()>
pub fn ApplicationInfo::are_attributions_user_visible(
  self : ApplicationInfo,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_application_info__are_attributions_user_visible.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn ApplicationInfo::are_attributions_user_visible_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_application_info__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ApplicationInfo", b"describeContents", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ApplicationInfo#describeContents()>
pub fn ApplicationInfo::describe_contents(self : ApplicationInfo) -> Int32 {
  let value = m_application_info__describe_contents.invoke_i32_0(self.0)
  value
}

///|
let m_application_info__dump : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ApplicationInfo", b"dump", b"(Landroid/util/Printer;Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ApplicationInfo#dump(android.util.Printer,%20java.lang.String)>
pub fn[T : @AndroidUtil.IsPrinter] ApplicationInfo::dump(
  self : ApplicationInfo,
  pw : T,
  prefix : String,
) -> Unit {
  let args = m_application_info__dump.borrow_args(2)
  let held0 = pw.as_printer().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, prefix)
  m_application_info__dump.invoke_void(self.0, args)
  args.drop_locals()
  m_application_info__dump.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_application_info__get_category_title : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ApplicationInfo", b"getCategoryTitle", b"(Landroid/content/Context;I)Ljava/lang/CharSequence;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ApplicationInfo#getCategoryTitle(android.content.Context,%20int)>
pub fn[T : @AndroidContent.IsContext] ApplicationInfo::get_category_title(
  context : T,
  category : Int32,
) -> @JavaLang.CharSequence? {
  let args = m_application_info__get_category_title.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, category)
  let value = m_application_info__get_category_title.invoke_static_obj(args)
  m_application_info__get_category_title.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_application_info__gwp_asan_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ApplicationInfo", b"getGwpAsanMode", b"()I", false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/ApplicationInfo#getGwpAsanMode()>
pub fn ApplicationInfo::gwp_asan_mode(
  self : ApplicationInfo,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_application_info__gwp_asan_mode.invoke_i32_0(self.0)
  value
}

///|
pub fn ApplicationInfo::gwp_asan_mode_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_application_info__is_profileable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ApplicationInfo", b"isProfileable", b"()Z", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/ApplicationInfo#isProfileable()>
pub fn ApplicationInfo::is_profileable(
  self : ApplicationInfo,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_application_info__is_profileable.invoke_bool_0(self.0)
  value
}

///|
pub fn ApplicationInfo::is_profileable_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_application_info__is_profileable_by_shell : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ApplicationInfo", b"isProfileableByShell", b"()Z", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/ApplicationInfo#isProfileableByShell()>
pub fn ApplicationInfo::is_profileable_by_shell(
  self : ApplicationInfo,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_application_info__is_profileable_by_shell.invoke_bool_0(self.0)
  value
}

///|
pub fn ApplicationInfo::is_profileable_by_shell_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_application_info__is_resource_overlay : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ApplicationInfo", b"isResourceOverlay", b"()Z", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/ApplicationInfo#isResourceOverlay()>
pub fn ApplicationInfo::is_resource_overlay(
  self : ApplicationInfo,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_application_info__is_resource_overlay.invoke_bool_0(self.0)
  value
}

///|
pub fn ApplicationInfo::is_resource_overlay_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_application_info__is_virtual_preload : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ApplicationInfo", b"isVirtualPreload", b"()Z", false,
)

///|
/// Since: Android 27 (API 27) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/ApplicationInfo#isVirtualPreload()>
pub fn ApplicationInfo::is_virtual_preload(
  self : ApplicationInfo,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(27)
  let value = m_application_info__is_virtual_preload.invoke_bool_0(self.0)
  value
}

///|
pub fn ApplicationInfo::is_virtual_preload_available() -> Bool {
  @JniRuntime.api_available(27)
}

///|
let m_application_info__known_activity_embedding_certs : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ApplicationInfo", b"getKnownActivityEmbeddingCerts", b"()Ljava/util/Set;",
  false,
)

///|
/// signature: ()Ljava/util/Set<Ljava/lang/String;>;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/ApplicationInfo#getKnownActivityEmbeddingCerts()>
pub fn ApplicationInfo::known_activity_embedding_certs(
  self : ApplicationInfo,
) -> @JavaUtil.Set[@JavaLang.JString] raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_application_info__known_activity_embedding_certs.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.Set::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.Set::from_jobject(obj)
  }
}

///|
pub fn ApplicationInfo::known_activity_embedding_certs_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_application_info__load_description : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ApplicationInfo", b"loadDescription", b"(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ApplicationInfo#loadDescription(android.content.pm.PackageManager)>
pub fn[T : IsPackageManager] ApplicationInfo::load_description(
  self : ApplicationInfo,
  pm : T,
) -> @JavaLang.CharSequence? {
  let value = m_application_info__load_description.invoke_obj_obj(
    self.0,
    pm.as_package_manager().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_application_info__memtag_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ApplicationInfo", b"getMemtagMode", b"()I", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/ApplicationInfo#getMemtagMode()>
pub fn ApplicationInfo::memtag_mode(
  self : ApplicationInfo,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_application_info__memtag_mode.invoke_i32_0(self.0)
  value
}

///|
pub fn ApplicationInfo::memtag_mode_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_application_info__native_heap_zero_initialized : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ApplicationInfo", b"getNativeHeapZeroInitialized", b"()I",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/ApplicationInfo#getNativeHeapZeroInitialized()>
pub fn ApplicationInfo::native_heap_zero_initialized(
  self : ApplicationInfo,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_application_info__native_heap_zero_initialized.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn ApplicationInfo::native_heap_zero_initialized_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_application_info__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ApplicationInfo", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ApplicationInfo#ApplicationInfo()>
pub fn ApplicationInfo::new() -> ApplicationInfo {
  let made = m_application_info__new.invoke_new_0()
  match made {
    Some(obj) => ApplicationInfo::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ApplicationInfo::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_application_info__new_application_info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ApplicationInfo", b"<init>", b"(Landroid/content/pm/ApplicationInfo;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ApplicationInfo#ApplicationInfo(android.content.pm.ApplicationInfo)>
pub fn[T : IsApplicationInfo] ApplicationInfo::new_application_info(
  orig : T,
) -> ApplicationInfo {
  let made = m_application_info__new_application_info.invoke_new_obj(
    orig.as_application_info().as_jobject(),
  )
  match made {
    Some(obj) => ApplicationInfo::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ApplicationInfo::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_application_info__request_raw_external_storage_access : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ApplicationInfo", b"getRequestRawExternalStorageAccess", b"()I",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/ApplicationInfo#getRequestRawExternalStorageAccess()>
pub fn ApplicationInfo::request_raw_external_storage_access(
  self : ApplicationInfo,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_application_info__request_raw_external_storage_access.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn ApplicationInfo::request_raw_external_storage_access_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_application_info__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ApplicationInfo", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ApplicationInfo#toString()>
pub fn ApplicationInfo::to_string_(self : ApplicationInfo) -> String? {
  let value = m_application_info__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_application_info__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ApplicationInfo", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ApplicationInfo#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] ApplicationInfo::write_to_parcel(
  self : ApplicationInfo,
  dest : T,
  parcelable_flags : Int32,
) -> Unit {
  m_application_info__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    parcelable_flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] ApplicationInfo::cast(
  obj : T,
) -> ApplicationInfo? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageItemInfo#loadLabel(android.content.pm.PackageManager)>
pub fn[T : IsPackageManager] ApplicationInfo::load_label(
  self : ApplicationInfo,
  pm : T,
) -> @JavaLang.CharSequence {
  self.as_package_item_info().load_label(pm)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageItemInfo#loadIcon(android.content.pm.PackageManager)>
pub fn[T : IsPackageManager] ApplicationInfo::load_icon(
  self : ApplicationInfo,
  pm : T,
) -> @AndroidGraphicsDrawable.Drawable? {
  self.as_package_item_info().load_icon(pm)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageItemInfo#loadUnbadgedIcon(android.content.pm.PackageManager)>
pub fn[T : IsPackageManager] ApplicationInfo::load_unbadged_icon(
  self : ApplicationInfo,
  pm : T,
) -> @AndroidGraphicsDrawable.Drawable? {
  self.as_package_item_info().load_unbadged_icon(pm)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageItemInfo#loadBanner(android.content.pm.PackageManager)>
pub fn[T : IsPackageManager] ApplicationInfo::load_banner(
  self : ApplicationInfo,
  pm : T,
) -> @AndroidGraphicsDrawable.Drawable? {
  self.as_package_item_info().load_banner(pm)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageItemInfo#loadLogo(android.content.pm.PackageManager)>
pub fn[T : IsPackageManager] ApplicationInfo::load_logo(
  self : ApplicationInfo,
  pm : T,
) -> @AndroidGraphicsDrawable.Drawable? {
  self.as_package_item_info().load_logo(pm)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageItemInfo#loadXmlMetaData(android.content.pm.PackageManager,%20java.lang.String)>
pub fn[T : IsPackageManager] ApplicationInfo::load_xml_meta_data(
  self : ApplicationInfo,
  pm : T,
  name : String,
) -> @AndroidContentRes.XmlResourceParser? {
  self.as_package_item_info().load_xml_meta_data(pm, name)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageItemInfo#dumpFront(android.util.Printer,%20java.lang.String)>
pub fn[T : @AndroidUtil.IsPrinter] ApplicationInfo::dump_front(
  self : ApplicationInfo,
  pw : T,
  prefix : String,
) -> Unit {
  self.as_package_item_info().dump_front(pw, prefix)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageItemInfo#dumpBack(android.util.Printer,%20java.lang.String)>
pub fn[T : @AndroidUtil.IsPrinter] ApplicationInfo::dump_back(
  self : ApplicationInfo,
  pw : T,
  prefix : String,
) -> Unit {
  self.as_package_item_info().dump_back(pw, prefix)
}
