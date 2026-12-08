///|
/// Describes information related to an application process's startup.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/ApplicationStartInfo>
/// java: android.app.ApplicationStartInfo
pub struct ApplicationStartInfo(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ApplicationStartInfo with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ApplicationStartInfo with fn from_jobject(
  obj,
) {
  ApplicationStartInfo(obj)
}

///|
pub impl @JniRuntime.JavaObject for ApplicationStartInfo with fn static_class_name() {
  Some(b"android/app/ApplicationStartInfo")
}

///|
pub impl Eq for ApplicationStartInfo with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ApplicationStartInfo with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ApplicationStartInfo with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ApplicationStartInfo with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ApplicationStartInfo with Eq::{equal, not_equal}

///|
pub extend ApplicationStartInfo with Hash::{hash_combine, hash}

///|
pub extend ApplicationStartInfo with Show::{output, to_string}

///|
pub impl @debug.Debug for ApplicationStartInfo with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ApplicationStartInfo",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ApplicationStartInfo with @debug.Debug::{to_repr}

///|
pub(open) trait IsApplicationStartInfo {
  fn as_application_start_info(Self) -> ApplicationStartInfo
}

///|
pub impl IsApplicationStartInfo for ApplicationStartInfo with fn as_application_start_info(
  self,
) {
  self
}

///|
pub extend ApplicationStartInfo with IsApplicationStartInfo::{
  as_application_start_info,
}

///|
pub impl @AndroidOs.IsParcelable for ApplicationStartInfo with fn as_parcelable(
  self,
) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend ApplicationStartInfo with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for ApplicationStartInfo with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ApplicationStartInfo with @JavaLang.IsObject::{as_object}

///|
let f_application_start_info__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/app/ApplicationStartInfo", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/app/ApplicationStartInfo;>;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/ApplicationStartInfo#CREATOR>
pub fn ApplicationStartInfo::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  match f_application_start_info__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
pub fn ApplicationStartInfo::creator_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/ApplicationStartInfo#LAUNCH_MODE_SINGLE_INSTANCE>
pub const ApplicationStartInfo_LAUNCH_MODE_SINGLE_INSTANCE : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/app/ApplicationStartInfo#LAUNCH_MODE_SINGLE_INSTANCE_PER_TASK>
pub const ApplicationStartInfo_LAUNCH_MODE_SINGLE_INSTANCE_PER_TASK : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/app/ApplicationStartInfo#LAUNCH_MODE_SINGLE_TASK>
pub const ApplicationStartInfo_LAUNCH_MODE_SINGLE_TASK : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/app/ApplicationStartInfo#LAUNCH_MODE_SINGLE_TOP>
pub const ApplicationStartInfo_LAUNCH_MODE_SINGLE_TOP : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/app/ApplicationStartInfo#LAUNCH_MODE_STANDARD>
pub const ApplicationStartInfo_LAUNCH_MODE_STANDARD : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/app/ApplicationStartInfo#STARTUP_STATE_ERROR>
pub const ApplicationStartInfo_STARTUP_STATE_ERROR : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/app/ApplicationStartInfo#STARTUP_STATE_FIRST_FRAME_DRAWN>
pub const ApplicationStartInfo_STARTUP_STATE_FIRST_FRAME_DRAWN : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/app/ApplicationStartInfo#STARTUP_STATE_STARTED>
pub const ApplicationStartInfo_STARTUP_STATE_STARTED : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/app/ApplicationStartInfo#START_REASON_ALARM>
pub const ApplicationStartInfo_START_REASON_ALARM : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/app/ApplicationStartInfo#START_REASON_BACKUP>
pub const ApplicationStartInfo_START_REASON_BACKUP : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/app/ApplicationStartInfo#START_REASON_BOOT_COMPLETE>
pub const ApplicationStartInfo_START_REASON_BOOT_COMPLETE : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/app/ApplicationStartInfo#START_REASON_BROADCAST>
pub const ApplicationStartInfo_START_REASON_BROADCAST : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/app/ApplicationStartInfo#START_REASON_CONTENT_PROVIDER>
pub const ApplicationStartInfo_START_REASON_CONTENT_PROVIDER : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/app/ApplicationStartInfo#START_REASON_JOB>
pub const ApplicationStartInfo_START_REASON_JOB : Int32 = 5

///|
/// Docs: <https://developer.android.com/reference/android/app/ApplicationStartInfo#START_REASON_LAUNCHER>
pub const ApplicationStartInfo_START_REASON_LAUNCHER : Int32 = 6

///|
/// Docs: <https://developer.android.com/reference/android/app/ApplicationStartInfo#START_REASON_LAUNCHER_RECENTS>
pub const ApplicationStartInfo_START_REASON_LAUNCHER_RECENTS : Int32 = 7

///|
/// Docs: <https://developer.android.com/reference/android/app/ApplicationStartInfo#START_REASON_OTHER>
pub const ApplicationStartInfo_START_REASON_OTHER : Int32 = 8

///|
/// Docs: <https://developer.android.com/reference/android/app/ApplicationStartInfo#START_REASON_PUSH>
pub const ApplicationStartInfo_START_REASON_PUSH : Int32 = 9

///|
/// Docs: <https://developer.android.com/reference/android/app/ApplicationStartInfo#START_REASON_SERVICE>
pub const ApplicationStartInfo_START_REASON_SERVICE : Int32 = 10

///|
/// Docs: <https://developer.android.com/reference/android/app/ApplicationStartInfo#START_REASON_START_ACTIVITY>
pub const ApplicationStartInfo_START_REASON_START_ACTIVITY : Int32 = 11

///|
/// Docs: <https://developer.android.com/reference/android/app/ApplicationStartInfo#START_TIMESTAMP_APPLICATION_ONCREATE>
pub const ApplicationStartInfo_START_TIMESTAMP_APPLICATION_ONCREATE : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/app/ApplicationStartInfo#START_TIMESTAMP_BIND_APPLICATION>
pub const ApplicationStartInfo_START_TIMESTAMP_BIND_APPLICATION : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/app/ApplicationStartInfo#START_TIMESTAMP_FIRST_FRAME>
pub const ApplicationStartInfo_START_TIMESTAMP_FIRST_FRAME : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/app/ApplicationStartInfo#START_TIMESTAMP_FORK>
pub const ApplicationStartInfo_START_TIMESTAMP_FORK : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/app/ApplicationStartInfo#START_TIMESTAMP_FULLY_DRAWN>
pub const ApplicationStartInfo_START_TIMESTAMP_FULLY_DRAWN : Int32 = 5

///|
/// Docs: <https://developer.android.com/reference/android/app/ApplicationStartInfo#START_TIMESTAMP_INITIAL_RENDERTHREAD_FRAME>
pub const ApplicationStartInfo_START_TIMESTAMP_INITIAL_RENDERTHREAD_FRAME : Int32 = 6

///|
/// Docs: <https://developer.android.com/reference/android/app/ApplicationStartInfo#START_TIMESTAMP_LAUNCH>
pub const ApplicationStartInfo_START_TIMESTAMP_LAUNCH : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/app/ApplicationStartInfo#START_TIMESTAMP_RESERVED_RANGE_DEVELOPER>
pub const ApplicationStartInfo_START_TIMESTAMP_RESERVED_RANGE_DEVELOPER : Int32 = 30

///|
/// Docs: <https://developer.android.com/reference/android/app/ApplicationStartInfo#START_TIMESTAMP_RESERVED_RANGE_DEVELOPER_START>
pub const ApplicationStartInfo_START_TIMESTAMP_RESERVED_RANGE_DEVELOPER_START : Int32 = 21

///|
/// Docs: <https://developer.android.com/reference/android/app/ApplicationStartInfo#START_TIMESTAMP_RESERVED_RANGE_SYSTEM>
pub const ApplicationStartInfo_START_TIMESTAMP_RESERVED_RANGE_SYSTEM : Int32 = 20

///|
/// Docs: <https://developer.android.com/reference/android/app/ApplicationStartInfo#START_TIMESTAMP_SURFACEFLINGER_COMPOSITION_COMPLETE>
pub const ApplicationStartInfo_START_TIMESTAMP_SURFACEFLINGER_COMPOSITION_COMPLETE : Int32 = 7

///|
/// Docs: <https://developer.android.com/reference/android/app/ApplicationStartInfo#START_TYPE_COLD>
pub const ApplicationStartInfo_START_TYPE_COLD : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/app/ApplicationStartInfo#START_TYPE_HOT>
pub const ApplicationStartInfo_START_TYPE_HOT : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/app/ApplicationStartInfo#START_TYPE_UNSET>
pub const ApplicationStartInfo_START_TYPE_UNSET : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/app/ApplicationStartInfo#START_TYPE_WARM>
pub const ApplicationStartInfo_START_TYPE_WARM : Int32 = 2

///|
let m_application_start_info__defining_uid : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ApplicationStartInfo", b"getDefiningUid", b"()I", false,
)

///|
/// Return the defining kernel user identifier, maybe different from `#getRealUid` and `#getPackageUid`, if an external service has the android.R.styleable#AndroidManifestService_useAppZygote
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/ApplicationStartInfo#getDefiningUid()>
pub fn ApplicationStartInfo::defining_uid(
  self : ApplicationStartInfo,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_application_start_info__defining_uid.invoke_i32_0(self.0)
  value
}

///|
pub fn ApplicationStartInfo::defining_uid_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_application_start_info__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ApplicationStartInfo", b"describeContents", b"()I", false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/ApplicationStartInfo#describeContents()>
pub fn ApplicationStartInfo::describe_contents(
  self : ApplicationStartInfo,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_application_start_info__describe_contents.invoke_i32_0(self.0)
  value
}

///|
pub fn ApplicationStartInfo::describe_contents_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_application_start_info__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ApplicationStartInfo", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/ApplicationStartInfo#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] ApplicationStartInfo::equals(
  self : ApplicationStartInfo,
  other : T?,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let held0 = match other {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_application_start_info__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
pub fn ApplicationStartInfo::equals_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_application_start_info__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ApplicationStartInfo", b"hashCode", b"()I", false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/ApplicationStartInfo#hashCode()>
pub fn ApplicationStartInfo::hash_code(
  self : ApplicationStartInfo,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_application_start_info__hash_code.invoke_i32_0(self.0)
  value
}

///|
pub fn ApplicationStartInfo::hash_code_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_application_start_info__intent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ApplicationStartInfo", b"getIntent", b"()Landroid/content/Intent;",
  false,
)

///|
/// The intent used to launch the application.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/ApplicationStartInfo#getIntent()>
pub fn ApplicationStartInfo::intent(
  self : ApplicationStartInfo,
) -> @AndroidContent.Intent? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_application_start_info__intent.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidContent.Intent::from_jobject(obj))
  }
}

///|
pub fn ApplicationStartInfo::intent_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_application_start_info__launch_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ApplicationStartInfo", b"getLaunchMode", b"()I", false,
)

///|
/// An instruction on how the activity should be launched.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/ApplicationStartInfo#getLaunchMode()>
pub fn ApplicationStartInfo::launch_mode(
  self : ApplicationStartInfo,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_application_start_info__launch_mode.invoke_i32_0(self.0)
  value
}

///|
pub fn ApplicationStartInfo::launch_mode_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_application_start_info__package_uid : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ApplicationStartInfo", b"getPackageUid", b"()I", false,
)

///|
/// Similar to `#getRealUid`, it's the kernel user identifier that is assigned at the package installation time.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/ApplicationStartInfo#getPackageUid()>
pub fn ApplicationStartInfo::package_uid(
  self : ApplicationStartInfo,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_application_start_info__package_uid.invoke_i32_0(self.0)
  value
}

///|
pub fn ApplicationStartInfo::package_uid_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_application_start_info__pid : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ApplicationStartInfo", b"getPid", b"()I", false,
)

///|
/// The process id. Note: field will be set for any `#getStartupState` value.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/ApplicationStartInfo#getPid()>
pub fn ApplicationStartInfo::pid(
  self : ApplicationStartInfo,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_application_start_info__pid.invoke_i32_0(self.0)
  value
}

///|
pub fn ApplicationStartInfo::pid_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_application_start_info__process_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ApplicationStartInfo", b"getProcessName", b"()Ljava/lang/String;",
  false,
)

///|
/// The actual process name it was running with.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/ApplicationStartInfo#getProcessName()>
pub fn ApplicationStartInfo::process_name(
  self : ApplicationStartInfo,
) -> String raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_application_start_info__process_name.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
pub fn ApplicationStartInfo::process_name_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_application_start_info__real_uid : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ApplicationStartInfo", b"getRealUid", b"()I", false,
)

///|
/// The kernel user identifier of the process, most of the time the system uses this to do access control checks.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/ApplicationStartInfo#getRealUid()>
pub fn ApplicationStartInfo::real_uid(
  self : ApplicationStartInfo,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_application_start_info__real_uid.invoke_i32_0(self.0)
  value
}

///|
pub fn ApplicationStartInfo::real_uid_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_application_start_info__reason : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ApplicationStartInfo", b"getReason", b"()I", false,
)

///|
/// The reason code of what triggered the process's start.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/ApplicationStartInfo#getReason()>
pub fn ApplicationStartInfo::reason(
  self : ApplicationStartInfo,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_application_start_info__reason.invoke_i32_0(self.0)
  value
}

///|
pub fn ApplicationStartInfo::reason_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_application_start_info__start_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ApplicationStartInfo", b"getStartType", b"()I", false,
)

///|
/// The state of the app at startup.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/ApplicationStartInfo#getStartType()>
pub fn ApplicationStartInfo::start_type(
  self : ApplicationStartInfo,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_application_start_info__start_type.invoke_i32_0(self.0)
  value
}

///|
pub fn ApplicationStartInfo::start_type_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_application_start_info__startup_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ApplicationStartInfo", b"getStartupState", b"()I", false,
)

///|
/// Current state of startup.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/ApplicationStartInfo#getStartupState()>
pub fn ApplicationStartInfo::startup_state(
  self : ApplicationStartInfo,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_application_start_info__startup_state.invoke_i32_0(self.0)
  value
}

///|
pub fn ApplicationStartInfo::startup_state_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_application_start_info__startup_timestamps : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ApplicationStartInfo", b"getStartupTimestamps", b"()Ljava/util/Map;",
  false,
)

///|
/// Various clock monotonic timestamps in nanoseconds throughout the startup process.
/// signature: ()Ljava/util/Map<Ljava/lang/Integer;Ljava/lang/Long;>;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/ApplicationStartInfo#getStartupTimestamps()>
pub fn ApplicationStartInfo::startup_timestamps(
  self : ApplicationStartInfo,
) -> @JavaUtil.Map[@JavaLang.Integer, @JavaLang.Long] raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_application_start_info__startup_timestamps.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.Map::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.Map::from_jobject(obj)
  }
}

///|
pub fn ApplicationStartInfo::startup_timestamps_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_application_start_info__was_force_stopped : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ApplicationStartInfo", b"wasForceStopped", b"()Z", false,
)

///|
/// Informs whether this is the first process launch for an app since it was `ApplicationInfo#FLAG_STOPPED force-stopped` for some reason.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/ApplicationStartInfo#wasForceStopped()>
pub fn ApplicationStartInfo::was_force_stopped(
  self : ApplicationStartInfo,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_application_start_info__was_force_stopped.invoke_bool_0(self.0)
  value
}

///|
pub fn ApplicationStartInfo::was_force_stopped_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_application_start_info__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ApplicationStartInfo", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/ApplicationStartInfo#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] ApplicationStartInfo::write_to_parcel(
  self : ApplicationStartInfo,
  dest : T,
  flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  m_application_start_info__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn ApplicationStartInfo::write_to_parcel_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
pub fn[T : @JniRuntime.JavaObject] ApplicationStartInfo::cast(
  obj : T,
) -> ApplicationStartInfo? {
  @JniRuntime.cast(obj.as_jobject())
}
