///|
/// Describes the information of an application process's death.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/ApplicationExitInfo>
/// java: android.app.ApplicationExitInfo
pub struct ApplicationExitInfo(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ApplicationExitInfo with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ApplicationExitInfo with fn from_jobject(
  obj,
) {
  ApplicationExitInfo(obj)
}

///|
pub impl @JniRuntime.JavaObject for ApplicationExitInfo with fn static_class_name() {
  Some(b"android/app/ApplicationExitInfo")
}

///|
pub impl Eq for ApplicationExitInfo with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ApplicationExitInfo with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ApplicationExitInfo with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ApplicationExitInfo with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ApplicationExitInfo with Eq::{equal, not_equal}

///|
pub extend ApplicationExitInfo with Hash::{hash_combine, hash}

///|
pub extend ApplicationExitInfo with Show::{output, to_string}

///|
pub impl @debug.Debug for ApplicationExitInfo with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ApplicationExitInfo",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ApplicationExitInfo with @debug.Debug::{to_repr}

///|
pub(open) trait IsApplicationExitInfo {
  fn as_application_exit_info(Self) -> ApplicationExitInfo
}

///|
pub impl IsApplicationExitInfo for ApplicationExitInfo with fn as_application_exit_info(
  self,
) {
  self
}

///|
pub extend ApplicationExitInfo with IsApplicationExitInfo::{
  as_application_exit_info,
}

///|
pub impl @AndroidOs.IsParcelable for ApplicationExitInfo with fn as_parcelable(
  self,
) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend ApplicationExitInfo with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for ApplicationExitInfo with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ApplicationExitInfo with @JavaLang.IsObject::{as_object}

///|
let f_application_exit_info__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/app/ApplicationExitInfo", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/app/ApplicationExitInfo;>;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/ApplicationExitInfo#CREATOR>
pub fn ApplicationExitInfo::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  match f_application_exit_info__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
pub fn ApplicationExitInfo::creator_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/ApplicationExitInfo#REASON_ANR>
pub const ApplicationExitInfo_REASON_ANR : Int32 = 6

///|
/// Docs: <https://developer.android.com/reference/android/app/ApplicationExitInfo#REASON_CRASH>
pub const ApplicationExitInfo_REASON_CRASH : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/app/ApplicationExitInfo#REASON_CRASH_NATIVE>
pub const ApplicationExitInfo_REASON_CRASH_NATIVE : Int32 = 5

///|
/// Docs: <https://developer.android.com/reference/android/app/ApplicationExitInfo#REASON_DEPENDENCY_DIED>
pub const ApplicationExitInfo_REASON_DEPENDENCY_DIED : Int32 = 12

///|
/// Docs: <https://developer.android.com/reference/android/app/ApplicationExitInfo#REASON_EXCESSIVE_RESOURCE_USAGE>
pub const ApplicationExitInfo_REASON_EXCESSIVE_RESOURCE_USAGE : Int32 = 9

///|
/// Docs: <https://developer.android.com/reference/android/app/ApplicationExitInfo#REASON_EXIT_SELF>
pub const ApplicationExitInfo_REASON_EXIT_SELF : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/app/ApplicationExitInfo#REASON_FREEZER>
pub const ApplicationExitInfo_REASON_FREEZER : Int32 = 14

///|
/// Docs: <https://developer.android.com/reference/android/app/ApplicationExitInfo#REASON_INITIALIZATION_FAILURE>
pub const ApplicationExitInfo_REASON_INITIALIZATION_FAILURE : Int32 = 7

///|
/// Docs: <https://developer.android.com/reference/android/app/ApplicationExitInfo#REASON_LOW_MEMORY>
pub const ApplicationExitInfo_REASON_LOW_MEMORY : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/app/ApplicationExitInfo#REASON_OTHER>
pub const ApplicationExitInfo_REASON_OTHER : Int32 = 13

///|
/// Docs: <https://developer.android.com/reference/android/app/ApplicationExitInfo#REASON_PACKAGE_STATE_CHANGE>
pub const ApplicationExitInfo_REASON_PACKAGE_STATE_CHANGE : Int32 = 15

///|
/// Docs: <https://developer.android.com/reference/android/app/ApplicationExitInfo#REASON_PACKAGE_UPDATED>
pub const ApplicationExitInfo_REASON_PACKAGE_UPDATED : Int32 = 16

///|
/// Docs: <https://developer.android.com/reference/android/app/ApplicationExitInfo#REASON_PERMISSION_CHANGE>
pub const ApplicationExitInfo_REASON_PERMISSION_CHANGE : Int32 = 8

///|
/// Docs: <https://developer.android.com/reference/android/app/ApplicationExitInfo#REASON_SIGNALED>
pub const ApplicationExitInfo_REASON_SIGNALED : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/app/ApplicationExitInfo#REASON_UNKNOWN>
pub const ApplicationExitInfo_REASON_UNKNOWN : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/app/ApplicationExitInfo#REASON_USER_REQUESTED>
pub const ApplicationExitInfo_REASON_USER_REQUESTED : Int32 = 10

///|
/// Docs: <https://developer.android.com/reference/android/app/ApplicationExitInfo#REASON_USER_STOPPED>
pub const ApplicationExitInfo_REASON_USER_STOPPED : Int32 = 11

///|
let m_application_exit_info__defining_uid : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ApplicationExitInfo", b"getDefiningUid", b"()I", false,
)

///|
/// Return the defining kernel user identifier, maybe different from `#getRealUid` and `#getPackageUid`, if an external service has the `android.R.styleable#AndroidManifestService_useAppZygote android:useAppZygote`
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/ApplicationExitInfo#getDefiningUid()>
pub fn ApplicationExitInfo::defining_uid(
  self : ApplicationExitInfo,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_application_exit_info__defining_uid.invoke_i32_0(self.0)
  value
}

///|
pub fn ApplicationExitInfo::defining_uid_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_application_exit_info__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ApplicationExitInfo", b"describeContents", b"()I", false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/ApplicationExitInfo#describeContents()>
pub fn ApplicationExitInfo::describe_contents(
  self : ApplicationExitInfo,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_application_exit_info__describe_contents.invoke_i32_0(self.0)
  value
}

///|
pub fn ApplicationExitInfo::describe_contents_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_application_exit_info__description : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ApplicationExitInfo", b"getDescription", b"()Ljava/lang/String;",
  false,
)

///|
/// The human readable description of the process's death, given by the system; could be null.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/ApplicationExitInfo#getDescription()>
pub fn ApplicationExitInfo::description(
  self : ApplicationExitInfo,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_application_exit_info__description.invoke_string_0(self.0)
  value
}

///|
pub fn ApplicationExitInfo::description_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_application_exit_info__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ApplicationExitInfo", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/ApplicationExitInfo#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] ApplicationExitInfo::equals(
  self : ApplicationExitInfo,
  other : T?,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let held0 = match other {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_application_exit_info__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
pub fn ApplicationExitInfo::equals_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_application_exit_info__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ApplicationExitInfo", b"hashCode", b"()I", false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/ApplicationExitInfo#hashCode()>
pub fn ApplicationExitInfo::hash_code(
  self : ApplicationExitInfo,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_application_exit_info__hash_code.invoke_i32_0(self.0)
  value
}

///|
pub fn ApplicationExitInfo::hash_code_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_application_exit_info__importance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ApplicationExitInfo", b"getImportance", b"()I", false,
)

///|
/// The importance of the process that it used to have before the death.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/ApplicationExitInfo#getImportance()>
pub fn ApplicationExitInfo::importance(
  self : ApplicationExitInfo,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_application_exit_info__importance.invoke_i32_0(self.0)
  value
}

///|
pub fn ApplicationExitInfo::importance_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_application_exit_info__package_uid : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ApplicationExitInfo", b"getPackageUid", b"()I", false,
)

///|
/// Similar to `#getRealUid`, it's the kernel user identifier that is assigned at the package installation time.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/ApplicationExitInfo#getPackageUid()>
pub fn ApplicationExitInfo::package_uid(
  self : ApplicationExitInfo,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_application_exit_info__package_uid.invoke_i32_0(self.0)
  value
}

///|
pub fn ApplicationExitInfo::package_uid_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_application_exit_info__pid : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ApplicationExitInfo", b"getPid", b"()I", false,
)

///|
/// The process id of the process that died.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/ApplicationExitInfo#getPid()>
pub fn ApplicationExitInfo::pid(
  self : ApplicationExitInfo,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_application_exit_info__pid.invoke_i32_0(self.0)
  value
}

///|
pub fn ApplicationExitInfo::pid_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_application_exit_info__process_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ApplicationExitInfo", b"getProcessName", b"()Ljava/lang/String;",
  false,
)

///|
/// The actual process name it was running with.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/ApplicationExitInfo#getProcessName()>
pub fn ApplicationExitInfo::process_name(
  self : ApplicationExitInfo,
) -> String raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_application_exit_info__process_name.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
pub fn ApplicationExitInfo::process_name_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_application_exit_info__process_state_summary : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ApplicationExitInfo", b"getProcessStateSummary", b"()[B", false,
)

///|
/// Return the state data set by calling `android.app.ActivityManager#setProcessStateSummary(byte[])` ActivityManager.setProcessStateSummary(byte[])} from the process before its death.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/ApplicationExitInfo#getProcessStateSummary()>
pub fn ApplicationExitInfo::process_state_summary(
  self : ApplicationExitInfo,
) -> @JniRuntime.JByteArray? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_application_exit_info__process_state_summary.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
  }
}

///|
pub fn ApplicationExitInfo::process_state_summary_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_application_exit_info__pss : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ApplicationExitInfo", b"getPss", b"()J", false,
)

///|
/// Last proportional set size of the memory that the process had used in kB.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/ApplicationExitInfo#getPss()>
pub fn ApplicationExitInfo::pss(
  self : ApplicationExitInfo,
) -> Int64 raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_application_exit_info__pss.invoke_i64_0(self.0)
  value
}

///|
pub fn ApplicationExitInfo::pss_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_application_exit_info__real_uid : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ApplicationExitInfo", b"getRealUid", b"()I", false,
)

///|
/// The kernel user identifier of the process, most of the time the system uses this to do access control checks.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/ApplicationExitInfo#getRealUid()>
pub fn ApplicationExitInfo::real_uid(
  self : ApplicationExitInfo,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_application_exit_info__real_uid.invoke_i32_0(self.0)
  value
}

///|
pub fn ApplicationExitInfo::real_uid_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_application_exit_info__reason : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ApplicationExitInfo", b"getReason", b"()I", false,
)

///|
/// The reason code of the process's death.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/ApplicationExitInfo#getReason()>
pub fn ApplicationExitInfo::reason(
  self : ApplicationExitInfo,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_application_exit_info__reason.invoke_i32_0(self.0)
  value
}

///|
pub fn ApplicationExitInfo::reason_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_application_exit_info__rss : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ApplicationExitInfo", b"getRss", b"()J", false,
)

///|
/// Last resident set size of the memory that the process had used in kB.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/ApplicationExitInfo#getRss()>
pub fn ApplicationExitInfo::rss(
  self : ApplicationExitInfo,
) -> Int64 raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_application_exit_info__rss.invoke_i64_0(self.0)
  value
}

///|
pub fn ApplicationExitInfo::rss_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_application_exit_info__status : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ApplicationExitInfo", b"getStatus", b"()I", false,
)

///|
/// The exit status argument of exit() if the application calls it, or the signal number if the application is signaled.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/ApplicationExitInfo#getStatus()>
pub fn ApplicationExitInfo::status(
  self : ApplicationExitInfo,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_application_exit_info__status.invoke_i32_0(self.0)
  value
}

///|
pub fn ApplicationExitInfo::status_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_application_exit_info__timestamp : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ApplicationExitInfo", b"getTimestamp", b"()J", false,
)

///|
/// The timestamp of the process's death, in milliseconds since the epoch, as returned by `java.lang.System#currentTimeMillis() System.currentTimeMillis()`.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/ApplicationExitInfo#getTimestamp()>
pub fn ApplicationExitInfo::timestamp(
  self : ApplicationExitInfo,
) -> Int64 raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_application_exit_info__timestamp.invoke_i64_0(self.0)
  value
}

///|
pub fn ApplicationExitInfo::timestamp_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_application_exit_info__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ApplicationExitInfo", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/ApplicationExitInfo#toString()>
pub fn ApplicationExitInfo::to_string_(
  self : ApplicationExitInfo,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_application_exit_info__to_string_.invoke_string_0(self.0)
  value
}

///|
pub fn ApplicationExitInfo::to_string__available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_application_exit_info__trace_input_stream : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ApplicationExitInfo", b"getTraceInputStream", b"()Ljava/io/InputStream;",
  false,
)

///|
/// Return the InputStream to the traces that was taken by the system prior to the death of the process; typically it'll be available when the reason is `#REASON_ANR`, though if the process
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/ApplicationExitInfo#getTraceInputStream()>
pub fn ApplicationExitInfo::trace_input_stream(
  self : ApplicationExitInfo,
) -> @JavaIo.InputStream? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_application_exit_info__trace_input_stream.invoke_obj_0(self.0)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JavaIo.InputStream::from_jobject(obj))
  }
}

///|
pub fn ApplicationExitInfo::trace_input_stream_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_application_exit_info__user_handle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ApplicationExitInfo", b"getUserHandle", b"()Landroid/os/UserHandle;",
  false,
)

///|
/// Return the user id of the record on a multi-user system.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/ApplicationExitInfo#getUserHandle()>
pub fn ApplicationExitInfo::user_handle(
  self : ApplicationExitInfo,
) -> @AndroidOs.UserHandle raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_application_exit_info__user_handle.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.UserHandle::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.UserHandle::from_jobject(obj)
  }
}

///|
pub fn ApplicationExitInfo::user_handle_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_application_exit_info__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ApplicationExitInfo", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/ApplicationExitInfo#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] ApplicationExitInfo::write_to_parcel(
  self : ApplicationExitInfo,
  dest : T,
  flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  m_application_exit_info__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn ApplicationExitInfo::write_to_parcel_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
pub fn[T : @JniRuntime.JavaObject] ApplicationExitInfo::cast(
  obj : T,
) -> ApplicationExitInfo? {
  @JniRuntime.cast(obj.as_jobject())
}
