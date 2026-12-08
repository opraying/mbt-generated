///|
/// This API is not generally intended for third party application developers.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/Session2Command.Result>
/// java: android.media.Session2Command$Result
pub struct Session2Command_Result(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Session2Command_Result with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Session2Command_Result with fn from_jobject(
  obj,
) {
  Session2Command_Result(obj)
}

///|
pub impl @JniRuntime.JavaObject for Session2Command_Result with fn static_class_name() {
  Some(b"android/media/Session2Command$Result")
}

///|
pub impl Eq for Session2Command_Result with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Session2Command_Result with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Session2Command_Result with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Session2Command_Result with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Session2Command_Result with Eq::{equal, not_equal}

///|
pub extend Session2Command_Result with Hash::{hash_combine, hash}

///|
pub extend Session2Command_Result with Show::{output, to_string}

///|
pub impl @debug.Debug for Session2Command_Result with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Session2Command_Result",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Session2Command_Result with @debug.Debug::{to_repr}

///|
pub(open) trait IsSession2Command_Result {
  fn as_session2command_result(Self) -> Session2Command_Result
}

///|
pub impl IsSession2Command_Result for Session2Command_Result with fn as_session2command_result(
  self,
) {
  self
}

///|
pub extend Session2Command_Result with IsSession2Command_Result::{
  as_session2command_result,
}

///|
pub impl @JavaLang.IsObject for Session2Command_Result with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Session2Command_Result with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/media/Session2Command.Result#RESULT_ERROR_UNKNOWN_ERROR>
pub const Session2Command_Result_RESULT_ERROR_UNKNOWN_ERROR : Int32 = -1

///|
/// Docs: <https://developer.android.com/reference/android/media/Session2Command.Result#RESULT_INFO_SKIPPED>
pub const Session2Command_Result_RESULT_INFO_SKIPPED : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/media/Session2Command.Result#RESULT_SUCCESS>
pub const Session2Command_Result_RESULT_SUCCESS : Int32 = 0

///|
let m_session2command_result__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/Session2Command$Result", b"<init>", b"(ILandroid/os/Bundle;)V",
  false,
)

///|
/// Constructor of `Result`.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/Session2Command.Result#Result(int,%20android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] Session2Command_Result::new(
  result_code : Int32,
  result_data : T?,
) -> Session2Command_Result raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_session2command_result__new.borrow_args(2)
  args.set_i32(0, result_code)
  let held1 = match result_data {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  args.set_obj(1, held1)
  let made = m_session2command_result__new.invoke_new(args)
  m_session2command_result__new.release_args()
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => Session2Command_Result::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Session2Command_Result::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn Session2Command_Result::new_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_session2command_result__result_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/Session2Command$Result", b"getResultCode", b"()I", false,
)

///|
/// Returns the result code.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/Session2Command.Result#getResultCode()>
pub fn Session2Command_Result::result_code(
  self : Session2Command_Result,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_session2command_result__result_code.invoke_i32_0(self.0)
  value
}

///|
pub fn Session2Command_Result::result_code_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_session2command_result__result_data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/Session2Command$Result", b"getResultData", b"()Landroid/os/Bundle;",
  false,
)

///|
/// Returns the result data.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/Session2Command.Result#getResultData()>
pub fn Session2Command_Result::result_data(
  self : Session2Command_Result,
) -> @AndroidOs.Bundle? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_session2command_result__result_data.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidOs.Bundle::from_jobject(obj))
  }
}

///|
pub fn Session2Command_Result::result_data_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
pub fn[T : @JniRuntime.JavaObject] Session2Command_Result::cast(
  obj : T,
) -> Session2Command_Result? {
  @JniRuntime.cast(obj.as_jobject())
}
