///|
/// Encapsulates results of a single profiling request operation.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/ProfilingResult>
/// java: android.os.ProfilingResult
pub struct ProfilingResult(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ProfilingResult with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ProfilingResult with fn from_jobject(obj) {
  ProfilingResult(obj)
}

///|
pub impl @JniRuntime.JavaObject for ProfilingResult with fn static_class_name() {
  Some(b"android/os/ProfilingResult")
}

///|
pub impl Eq for ProfilingResult with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ProfilingResult with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ProfilingResult with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ProfilingResult with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ProfilingResult with Eq::{equal, not_equal}

///|
pub extend ProfilingResult with Hash::{hash_combine, hash}

///|
pub extend ProfilingResult with Show::{output, to_string}

///|
pub impl @debug.Debug for ProfilingResult with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ProfilingResult",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ProfilingResult with @debug.Debug::{to_repr}

///|
pub(open) trait IsProfilingResult {
  fn as_profiling_result(Self) -> ProfilingResult
}

///|
pub impl IsProfilingResult for ProfilingResult with fn as_profiling_result(self) {
  self
}

///|
pub extend ProfilingResult with IsProfilingResult::{as_profiling_result}

///|
pub impl IsParcelable for ProfilingResult with fn as_parcelable(self) {
  Parcelable::from_jobject(self.0)
}

///|
pub extend ProfilingResult with IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for ProfilingResult with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ProfilingResult with @JavaLang.IsObject::{as_object}

///|
let f_profiling_result__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/os/ProfilingResult", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/os/ProfilingResult;>;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/ProfilingResult#CREATOR>
pub fn ProfilingResult::get_creator() -> Parcelable_Creator[@JniRuntime.JObject] raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  match f_profiling_result__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Parcelable_Creator::from_jobject(obj)
  }
}

///|
pub fn ProfilingResult::creator_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
/// Docs: <https://developer.android.com/reference/android/os/ProfilingResult#ERROR_FAILED_EXECUTING>
pub const ProfilingResult_ERROR_FAILED_EXECUTING : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/os/ProfilingResult#ERROR_FAILED_INVALID_REQUEST>
pub const ProfilingResult_ERROR_FAILED_INVALID_REQUEST : Int32 = 7

///|
/// Docs: <https://developer.android.com/reference/android/os/ProfilingResult#ERROR_FAILED_NO_DISK_SPACE>
pub const ProfilingResult_ERROR_FAILED_NO_DISK_SPACE : Int32 = 6

///|
/// Docs: <https://developer.android.com/reference/android/os/ProfilingResult#ERROR_FAILED_POST_PROCESSING>
pub const ProfilingResult_ERROR_FAILED_POST_PROCESSING : Int32 = 5

///|
/// Docs: <https://developer.android.com/reference/android/os/ProfilingResult#ERROR_FAILED_PROFILING_IN_PROGRESS>
pub const ProfilingResult_ERROR_FAILED_PROFILING_IN_PROGRESS : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/os/ProfilingResult#ERROR_FAILED_RATE_LIMIT_PROCESS>
pub const ProfilingResult_ERROR_FAILED_RATE_LIMIT_PROCESS : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/os/ProfilingResult#ERROR_FAILED_RATE_LIMIT_SYSTEM>
pub const ProfilingResult_ERROR_FAILED_RATE_LIMIT_SYSTEM : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/os/ProfilingResult#ERROR_NONE>
pub const ProfilingResult_ERROR_NONE : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/os/ProfilingResult#ERROR_UNKNOWN>
pub const ProfilingResult_ERROR_UNKNOWN : Int32 = 8

///|
let m_profiling_result__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/ProfilingResult", b"describeContents", b"()I", false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/ProfilingResult#describeContents()>
pub fn ProfilingResult::describe_contents(
  self : ProfilingResult,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_profiling_result__describe_contents.invoke_i32_0(self.0)
  value
}

///|
pub fn ProfilingResult::describe_contents_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_profiling_result__error_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/ProfilingResult", b"getErrorCode", b"()I", false,
)

///|
/// The result ErrorCode for the profiling request indicating the failure reason if applicable.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/ProfilingResult#getErrorCode()>
pub fn ProfilingResult::error_code(
  self : ProfilingResult,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_profiling_result__error_code.invoke_i32_0(self.0)
  value
}

///|
pub fn ProfilingResult::error_code_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_profiling_result__error_message : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/ProfilingResult", b"getErrorMessage", b"()Ljava/lang/String;", false,
)

///|
/// Additional details about failures that occurred, if applicable.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/ProfilingResult#getErrorMessage()>
pub fn ProfilingResult::error_message(
  self : ProfilingResult,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_profiling_result__error_message.invoke_string_0(self.0)
  value
}

///|
pub fn ProfilingResult::error_message_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_profiling_result__result_file_path : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/ProfilingResult", b"getResultFilePath", b"()Ljava/lang/String;", false,
)

///|
/// The file path of the profiling result data.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/ProfilingResult#getResultFilePath()>
pub fn ProfilingResult::result_file_path(
  self : ProfilingResult,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_profiling_result__result_file_path.invoke_string_0(self.0)
  value
}

///|
pub fn ProfilingResult::result_file_path_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_profiling_result__tag : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/ProfilingResult", b"getTag", b"()Ljava/lang/String;", false,
)

///|
/// The tag defined by the caller at request time.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/ProfilingResult#getTag()>
pub fn ProfilingResult::tag(
  self : ProfilingResult,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_profiling_result__tag.invoke_string_0(self.0)
  value
}

///|
pub fn ProfilingResult::tag_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_profiling_result__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/ProfilingResult", b"writeToParcel", b"(Landroid/os/Parcel;I)V", false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/ProfilingResult#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : IsParcel] ProfilingResult::write_to_parcel(
  self : ProfilingResult,
  dest : T,
  flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  m_profiling_result__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn ProfilingResult::write_to_parcel_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
pub fn[T : @JniRuntime.JavaObject] ProfilingResult::cast(
  obj : T,
) -> ProfilingResult? {
  @JniRuntime.cast(obj.as_jobject())
}
