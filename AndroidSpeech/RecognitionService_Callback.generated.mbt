///|
/// Docs: <https://developer.android.com/reference/android/speech/RecognitionService.Callback>
/// java: android.speech.RecognitionService$Callback
pub struct RecognitionService_Callback(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for RecognitionService_Callback with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for RecognitionService_Callback with fn from_jobject(
  obj,
) {
  RecognitionService_Callback(obj)
}

///|
pub impl @JniRuntime.JavaObject for RecognitionService_Callback with fn static_class_name() {
  Some(b"android/speech/RecognitionService$Callback")
}

///|
pub impl Eq for RecognitionService_Callback with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for RecognitionService_Callback with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for RecognitionService_Callback with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend RecognitionService_Callback with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend RecognitionService_Callback with Eq::{equal, not_equal}

///|
pub extend RecognitionService_Callback with Hash::{hash_combine, hash}

///|
pub extend RecognitionService_Callback with Show::{output, to_string}

///|
pub impl @debug.Debug for RecognitionService_Callback with fn to_repr(self) {
  @debug.Repr::opaque_(
    "RecognitionService_Callback",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend RecognitionService_Callback with @debug.Debug::{to_repr}

///|
pub(open) trait IsRecognitionService_Callback {
  fn as_recognition_service_callback(Self) -> RecognitionService_Callback
}

///|
pub impl IsRecognitionService_Callback for RecognitionService_Callback with fn as_recognition_service_callback(
  self,
) {
  self
}

///|
pub extend RecognitionService_Callback with IsRecognitionService_Callback::{
  as_recognition_service_callback,
}

///|
pub impl @JavaLang.IsObject for RecognitionService_Callback with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend RecognitionService_Callback with @JavaLang.IsObject::{as_object}

///|
let m_recognition_service_callback__beginning_of_speech : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/RecognitionService$Callback", b"beginningOfSpeech", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/speech/RecognitionService.Callback#beginningOfSpeech()>
pub fn RecognitionService_Callback::beginning_of_speech(
  self : RecognitionService_Callback,
) -> Unit raise @JniRuntime.JniError {
  m_recognition_service_callback__beginning_of_speech.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_recognition_service_callback__buffer_received : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/RecognitionService$Callback", b"bufferReceived", b"([B)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/speech/RecognitionService.Callback#bufferReceived(byte[])>
pub fn RecognitionService_Callback::buffer_received(
  self : RecognitionService_Callback,
  buffer : @JniRuntime.JByteArray,
) -> Unit raise @JniRuntime.JniError {
  m_recognition_service_callback__buffer_received.invoke_void_obj(
    self.0,
    buffer.as_jobject(),
  )
  @JniRuntime.check_jni()
}

///|
let m_recognition_service_callback__calling_attribution_source : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/RecognitionService$Callback", b"getCallingAttributionSource",
  b"()Landroid/content/AttributionSource;", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/speech/RecognitionService.Callback#getCallingAttributionSource()>
pub fn RecognitionService_Callback::calling_attribution_source(
  self : RecognitionService_Callback,
) -> @AndroidContent.AttributionSource raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_recognition_service_callback__calling_attribution_source.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidContent.AttributionSource::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidContent.AttributionSource::from_jobject(obj)
  }
}

///|
pub fn RecognitionService_Callback::calling_attribution_source_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_recognition_service_callback__calling_uid : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/RecognitionService$Callback", b"getCallingUid", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/speech/RecognitionService.Callback#getCallingUid()>
pub fn RecognitionService_Callback::calling_uid(
  self : RecognitionService_Callback,
) -> Int32 {
  let value = m_recognition_service_callback__calling_uid.invoke_i32_0(self.0)
  value
}

///|
let m_recognition_service_callback__end_of_segmented_session : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/RecognitionService$Callback", b"endOfSegmentedSession", b"()V",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/speech/RecognitionService.Callback#endOfSegmentedSession()>
pub fn RecognitionService_Callback::end_of_segmented_session(
  self : RecognitionService_Callback,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  m_recognition_service_callback__end_of_segmented_session.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
pub fn RecognitionService_Callback::end_of_segmented_session_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_recognition_service_callback__end_of_speech : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/RecognitionService$Callback", b"endOfSpeech", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/speech/RecognitionService.Callback#endOfSpeech()>
pub fn RecognitionService_Callback::end_of_speech(
  self : RecognitionService_Callback,
) -> Unit raise @JniRuntime.JniError {
  m_recognition_service_callback__end_of_speech.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_recognition_service_callback__error : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/RecognitionService$Callback", b"error", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/speech/RecognitionService.Callback#error(int)>
pub fn RecognitionService_Callback::error(
  self : RecognitionService_Callback,
  error : Int32,
) -> Unit raise @JniRuntime.JniError {
  m_recognition_service_callback__error.invoke_void_i32(self.0, error)
  @JniRuntime.check_jni()
}

///|
let m_recognition_service_callback__language_detection : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/RecognitionService$Callback", b"languageDetection", b"(Landroid/os/Bundle;)V",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/speech/RecognitionService.Callback#languageDetection(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] RecognitionService_Callback::language_detection(
  self : RecognitionService_Callback,
  results : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  m_recognition_service_callback__language_detection.invoke_void_obj(
    self.0,
    results.as_bundle().as_jobject(),
  )
}

///|
pub fn RecognitionService_Callback::language_detection_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_recognition_service_callback__partial_results : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/RecognitionService$Callback", b"partialResults", b"(Landroid/os/Bundle;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/speech/RecognitionService.Callback#partialResults(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] RecognitionService_Callback::partial_results(
  self : RecognitionService_Callback,
  partial_results : T,
) -> Unit raise @JniRuntime.JniError {
  m_recognition_service_callback__partial_results.invoke_void_obj(
    self.0,
    partial_results.as_bundle().as_jobject(),
  )
  @JniRuntime.check_jni()
}

///|
let m_recognition_service_callback__ready_for_speech : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/RecognitionService$Callback", b"readyForSpeech", b"(Landroid/os/Bundle;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/speech/RecognitionService.Callback#readyForSpeech(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] RecognitionService_Callback::ready_for_speech(
  self : RecognitionService_Callback,
  params : T,
) -> Unit raise @JniRuntime.JniError {
  m_recognition_service_callback__ready_for_speech.invoke_void_obj(
    self.0,
    params.as_bundle().as_jobject(),
  )
  @JniRuntime.check_jni()
}

///|
let m_recognition_service_callback__results : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/RecognitionService$Callback", b"results", b"(Landroid/os/Bundle;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/speech/RecognitionService.Callback#results(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] RecognitionService_Callback::results(
  self : RecognitionService_Callback,
  results : T,
) -> Unit raise @JniRuntime.JniError {
  m_recognition_service_callback__results.invoke_void_obj(
    self.0,
    results.as_bundle().as_jobject(),
  )
  @JniRuntime.check_jni()
}

///|
let m_recognition_service_callback__rms_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/RecognitionService$Callback", b"rmsChanged", b"(F)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/speech/RecognitionService.Callback#rmsChanged(float)>
pub fn RecognitionService_Callback::rms_changed(
  self : RecognitionService_Callback,
  rmsd_b : Float,
) -> Unit raise @JniRuntime.JniError {
  m_recognition_service_callback__rms_changed.invoke_void_f32(self.0, rmsd_b)
  @JniRuntime.check_jni()
}

///|
let m_recognition_service_callback__segment_results : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/RecognitionService$Callback", b"segmentResults", b"(Landroid/os/Bundle;)V",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/speech/RecognitionService.Callback#segmentResults(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] RecognitionService_Callback::segment_results(
  self : RecognitionService_Callback,
  results : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  m_recognition_service_callback__segment_results.invoke_void_obj(
    self.0,
    results.as_bundle().as_jobject(),
  )
  @JniRuntime.check_jni()
}

///|
pub fn RecognitionService_Callback::segment_results_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
pub fn[T : @JniRuntime.JavaObject] RecognitionService_Callback::cast(
  obj : T,
) -> RecognitionService_Callback? {
  @JniRuntime.cast(obj.as_jobject())
}
