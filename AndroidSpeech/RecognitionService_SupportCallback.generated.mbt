///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/speech/RecognitionService.SupportCallback>
/// java: android.speech.RecognitionService$SupportCallback
pub struct RecognitionService_SupportCallback(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for RecognitionService_SupportCallback with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for RecognitionService_SupportCallback with fn from_jobject(
  obj,
) {
  RecognitionService_SupportCallback(obj)
}

///|
pub impl @JniRuntime.JavaObject for RecognitionService_SupportCallback with fn static_class_name() {
  Some(b"android/speech/RecognitionService$SupportCallback")
}

///|
pub impl Eq for RecognitionService_SupportCallback with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for RecognitionService_SupportCallback with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for RecognitionService_SupportCallback with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend RecognitionService_SupportCallback with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend RecognitionService_SupportCallback with Eq::{equal, not_equal}

///|
pub extend RecognitionService_SupportCallback with Hash::{hash_combine, hash}

///|
pub extend RecognitionService_SupportCallback with Show::{output, to_string}

///|
pub impl @debug.Debug for RecognitionService_SupportCallback with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "RecognitionService_SupportCallback",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend RecognitionService_SupportCallback with @debug.Debug::{to_repr}

///|
pub(open) trait IsRecognitionService_SupportCallback {
  fn as_recognition_service_support_callback(Self) -> RecognitionService_SupportCallback
}

///|
pub impl IsRecognitionService_SupportCallback for RecognitionService_SupportCallback with fn as_recognition_service_support_callback(
  self,
) {
  self
}

///|
pub extend RecognitionService_SupportCallback with IsRecognitionService_SupportCallback::{
  as_recognition_service_support_callback,
}

///|
pub impl @JavaLang.IsObject for RecognitionService_SupportCallback with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend RecognitionService_SupportCallback with @JavaLang.IsObject::{
  as_object,
}

///|
let m_recognition_service_support_callback__on_error : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/RecognitionService$SupportCallback", b"onError", b"(I)V", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/speech/RecognitionService.SupportCallback#onError(int)>
pub fn RecognitionService_SupportCallback::on_error(
  self : RecognitionService_SupportCallback,
  error_code : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  m_recognition_service_support_callback__on_error.invoke_void_i32(
    self.0,
    error_code,
  )
}

///|
pub fn RecognitionService_SupportCallback::on_error_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_recognition_service_support_callback__on_support_result : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/RecognitionService$SupportCallback", b"onSupportResult", b"(Landroid/speech/RecognitionSupport;)V",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/speech/RecognitionService.SupportCallback#onSupportResult(android.speech.RecognitionSupport)>
pub fn[T : IsRecognitionSupport] RecognitionService_SupportCallback::on_support_result(
  self : RecognitionService_SupportCallback,
  recognition_support : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  m_recognition_service_support_callback__on_support_result.invoke_void_obj(
    self.0,
    recognition_support.as_recognition_support().as_jobject(),
  )
}

///|
pub fn RecognitionService_SupportCallback::on_support_result_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
pub fn[T : @JniRuntime.JavaObject] RecognitionService_SupportCallback::cast(
  obj : T,
) -> RecognitionService_SupportCallback? {
  @JniRuntime.cast(obj.as_jobject())
}
