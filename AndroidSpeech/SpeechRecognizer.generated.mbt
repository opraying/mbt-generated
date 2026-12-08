///|
/// Docs: <https://developer.android.com/reference/android/speech/SpeechRecognizer>
/// java: android.speech.SpeechRecognizer
pub struct SpeechRecognizer(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SpeechRecognizer with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SpeechRecognizer with fn from_jobject(obj) {
  SpeechRecognizer(obj)
}

///|
pub impl @JniRuntime.JavaObject for SpeechRecognizer with fn static_class_name() {
  Some(b"android/speech/SpeechRecognizer")
}

///|
pub impl Eq for SpeechRecognizer with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SpeechRecognizer with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SpeechRecognizer with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SpeechRecognizer with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SpeechRecognizer with Eq::{equal, not_equal}

///|
pub extend SpeechRecognizer with Hash::{hash_combine, hash}

///|
pub extend SpeechRecognizer with Show::{output, to_string}

///|
pub impl @debug.Debug for SpeechRecognizer with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SpeechRecognizer",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SpeechRecognizer with @debug.Debug::{to_repr}

///|
pub(open) trait IsSpeechRecognizer {
  fn as_speech_recognizer(Self) -> SpeechRecognizer
}

///|
pub impl IsSpeechRecognizer for SpeechRecognizer with fn as_speech_recognizer(
  self,
) {
  self
}

///|
pub extend SpeechRecognizer with IsSpeechRecognizer::{as_speech_recognizer}

///|
pub impl @JavaLang.IsObject for SpeechRecognizer with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SpeechRecognizer with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/speech/SpeechRecognizer#CONFIDENCE_SCORES>
pub const SpeechRecognizer_CONFIDENCE_SCORES : String = "confidence_scores"

///|
/// Docs: <https://developer.android.com/reference/android/speech/SpeechRecognizer#DETECTED_LANGUAGE>
pub const SpeechRecognizer_DETECTED_LANGUAGE : String = "detected_language"

///|
/// Docs: <https://developer.android.com/reference/android/speech/SpeechRecognizer#ERROR_AUDIO>
pub const SpeechRecognizer_ERROR_AUDIO : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/speech/SpeechRecognizer#ERROR_CANNOT_CHECK_SUPPORT>
pub const SpeechRecognizer_ERROR_CANNOT_CHECK_SUPPORT : Int32 = 14

///|
/// Docs: <https://developer.android.com/reference/android/speech/SpeechRecognizer#ERROR_CANNOT_LISTEN_TO_DOWNLOAD_EVENTS>
pub const SpeechRecognizer_ERROR_CANNOT_LISTEN_TO_DOWNLOAD_EVENTS : Int32 = 15

///|
/// Docs: <https://developer.android.com/reference/android/speech/SpeechRecognizer#ERROR_CLIENT>
pub const SpeechRecognizer_ERROR_CLIENT : Int32 = 5

///|
/// Docs: <https://developer.android.com/reference/android/speech/SpeechRecognizer#ERROR_INSUFFICIENT_PERMISSIONS>
pub const SpeechRecognizer_ERROR_INSUFFICIENT_PERMISSIONS : Int32 = 9

///|
/// Docs: <https://developer.android.com/reference/android/speech/SpeechRecognizer#ERROR_LANGUAGE_NOT_SUPPORTED>
pub const SpeechRecognizer_ERROR_LANGUAGE_NOT_SUPPORTED : Int32 = 12

///|
/// Docs: <https://developer.android.com/reference/android/speech/SpeechRecognizer#ERROR_LANGUAGE_UNAVAILABLE>
pub const SpeechRecognizer_ERROR_LANGUAGE_UNAVAILABLE : Int32 = 13

///|
/// Docs: <https://developer.android.com/reference/android/speech/SpeechRecognizer#ERROR_NETWORK>
pub const SpeechRecognizer_ERROR_NETWORK : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/speech/SpeechRecognizer#ERROR_NETWORK_TIMEOUT>
pub const SpeechRecognizer_ERROR_NETWORK_TIMEOUT : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/speech/SpeechRecognizer#ERROR_NO_MATCH>
pub const SpeechRecognizer_ERROR_NO_MATCH : Int32 = 7

///|
/// Docs: <https://developer.android.com/reference/android/speech/SpeechRecognizer#ERROR_RECOGNIZER_BUSY>
pub const SpeechRecognizer_ERROR_RECOGNIZER_BUSY : Int32 = 8

///|
/// Docs: <https://developer.android.com/reference/android/speech/SpeechRecognizer#ERROR_SERVER>
pub const SpeechRecognizer_ERROR_SERVER : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/speech/SpeechRecognizer#ERROR_SERVER_DISCONNECTED>
pub const SpeechRecognizer_ERROR_SERVER_DISCONNECTED : Int32 = 11

///|
/// Docs: <https://developer.android.com/reference/android/speech/SpeechRecognizer#ERROR_SPEECH_TIMEOUT>
pub const SpeechRecognizer_ERROR_SPEECH_TIMEOUT : Int32 = 6

///|
/// Docs: <https://developer.android.com/reference/android/speech/SpeechRecognizer#ERROR_TOO_MANY_REQUESTS>
pub const SpeechRecognizer_ERROR_TOO_MANY_REQUESTS : Int32 = 10

///|
/// Docs: <https://developer.android.com/reference/android/speech/SpeechRecognizer#LANGUAGE_DETECTION_CONFIDENCE_LEVEL>
pub const SpeechRecognizer_LANGUAGE_DETECTION_CONFIDENCE_LEVEL : String = "language_detection_confidence_level"

///|
/// Docs: <https://developer.android.com/reference/android/speech/SpeechRecognizer#LANGUAGE_DETECTION_CONFIDENCE_LEVEL_CONFIDENT>
pub const SpeechRecognizer_LANGUAGE_DETECTION_CONFIDENCE_LEVEL_CONFIDENT : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/speech/SpeechRecognizer#LANGUAGE_DETECTION_CONFIDENCE_LEVEL_HIGHLY_CONFIDENT>
pub const SpeechRecognizer_LANGUAGE_DETECTION_CONFIDENCE_LEVEL_HIGHLY_CONFIDENT : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/speech/SpeechRecognizer#LANGUAGE_DETECTION_CONFIDENCE_LEVEL_NOT_CONFIDENT>
pub const SpeechRecognizer_LANGUAGE_DETECTION_CONFIDENCE_LEVEL_NOT_CONFIDENT : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/speech/SpeechRecognizer#LANGUAGE_DETECTION_CONFIDENCE_LEVEL_UNKNOWN>
pub const SpeechRecognizer_LANGUAGE_DETECTION_CONFIDENCE_LEVEL_UNKNOWN : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/speech/SpeechRecognizer#LANGUAGE_SWITCH_RESULT>
pub const SpeechRecognizer_LANGUAGE_SWITCH_RESULT : String = "language_switch_result"

///|
/// Docs: <https://developer.android.com/reference/android/speech/SpeechRecognizer#LANGUAGE_SWITCH_RESULT_FAILED>
pub const SpeechRecognizer_LANGUAGE_SWITCH_RESULT_FAILED : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/speech/SpeechRecognizer#LANGUAGE_SWITCH_RESULT_NOT_ATTEMPTED>
pub const SpeechRecognizer_LANGUAGE_SWITCH_RESULT_NOT_ATTEMPTED : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/speech/SpeechRecognizer#LANGUAGE_SWITCH_RESULT_SKIPPED_NO_MODEL>
pub const SpeechRecognizer_LANGUAGE_SWITCH_RESULT_SKIPPED_NO_MODEL : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/speech/SpeechRecognizer#LANGUAGE_SWITCH_RESULT_SUCCEEDED>
pub const SpeechRecognizer_LANGUAGE_SWITCH_RESULT_SUCCEEDED : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/speech/SpeechRecognizer#RECOGNITION_PARTS>
pub const SpeechRecognizer_RECOGNITION_PARTS : String = "recognition_parts"

///|
/// Docs: <https://developer.android.com/reference/android/speech/SpeechRecognizer#RESULTS_ALTERNATIVES>
pub const SpeechRecognizer_RESULTS_ALTERNATIVES : String = "results_alternatives"

///|
/// Docs: <https://developer.android.com/reference/android/speech/SpeechRecognizer#RESULTS_RECOGNITION>
pub const SpeechRecognizer_RESULTS_RECOGNITION : String = "results_recognition"

///|
/// Docs: <https://developer.android.com/reference/android/speech/SpeechRecognizer#TOP_LOCALE_ALTERNATIVES>
pub const SpeechRecognizer_TOP_LOCALE_ALTERNATIVES : String = "top_locale_alternatives"

///|
let m_speech_recognizer__cancel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/SpeechRecognizer", b"cancel", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/speech/SpeechRecognizer#cancel()>
pub fn SpeechRecognizer::cancel(self : SpeechRecognizer) -> Unit {
  m_speech_recognizer__cancel.invoke_void_0(self.0)
}

///|
let m_speech_recognizer__check_recognition_support : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/SpeechRecognizer", b"checkRecognitionSupport", b"(Landroid/content/Intent;Ljava/util/concurrent/Executor;Landroid/speech/RecognitionSupportCallback;)V",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/speech/SpeechRecognizer#checkRecognitionSupport(android.content.Intent,%20java.util.concurrent.Executor,%20android.speech.RecognitionSupportCallback)>
pub fn[
  T0 : @AndroidContent.IsIntent,
  T1 : @JavaUtilConcurrent.IsExecutor,
  T2 : IsRecognitionSupportCallback,
] SpeechRecognizer::check_recognition_support(
  self : SpeechRecognizer,
  recognizer_intent : T0,
  executor : T1,
  support_listener : T2,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_speech_recognizer__check_recognition_support.borrow_args(3)
  let held0 = recognizer_intent.as_intent().as_jobject()
  args.set_obj(0, held0)
  let held1 = executor.as_executor().as_jobject()
  args.set_obj(1, held1)
  let held2 = support_listener.as_recognition_support_callback().as_jobject()
  args.set_obj(2, held2)
  m_speech_recognizer__check_recognition_support.invoke_void(self.0, args)
  m_speech_recognizer__check_recognition_support.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
pub fn SpeechRecognizer::check_recognition_support_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_speech_recognizer__create_on_device_speech_recognizer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/SpeechRecognizer", b"createOnDeviceSpeechRecognizer", b"(Landroid/content/Context;)Landroid/speech/SpeechRecognizer;",
  true,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/speech/SpeechRecognizer#createOnDeviceSpeechRecognizer(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] SpeechRecognizer::create_on_device_speech_recognizer(
  context : T,
) -> SpeechRecognizer raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_speech_recognizer__create_on_device_speech_recognizer.invoke_static_obj_obj(
    context.as_context().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      SpeechRecognizer::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => SpeechRecognizer::from_jobject(obj)
  }
}

///|
pub fn SpeechRecognizer::create_on_device_speech_recognizer_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_speech_recognizer__create_speech_recognizer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/SpeechRecognizer", b"createSpeechRecognizer", b"(Landroid/content/Context;)Landroid/speech/SpeechRecognizer;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/speech/SpeechRecognizer#createSpeechRecognizer(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] SpeechRecognizer::create_speech_recognizer(
  context : T,
) -> SpeechRecognizer? {
  let value = m_speech_recognizer__create_speech_recognizer.invoke_static_obj_obj(
    context.as_context().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(SpeechRecognizer::from_jobject(obj))
  }
}

///|
let m_speech_recognizer__create_speech_recognizer_component_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/SpeechRecognizer", b"createSpeechRecognizer", b"(Landroid/content/Context;Landroid/content/ComponentName;)Landroid/speech/SpeechRecognizer;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/speech/SpeechRecognizer#createSpeechRecognizer(android.content.Context,%20android.content.ComponentName)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidContent.IsComponentName] SpeechRecognizer::create_speech_recognizer_component_name(
  context : T0,
  service_component : T1,
) -> SpeechRecognizer? {
  let args = m_speech_recognizer__create_speech_recognizer_component_name.borrow_args(
    2,
  )
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = service_component.as_component_name().as_jobject()
  args.set_obj(1, held1)
  let value = m_speech_recognizer__create_speech_recognizer_component_name.invoke_static_obj(
    args,
  )
  m_speech_recognizer__create_speech_recognizer_component_name.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(SpeechRecognizer::from_jobject(obj))
  }
}

///|
let m_speech_recognizer__destroy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/SpeechRecognizer", b"destroy", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/speech/SpeechRecognizer#destroy()>
pub fn SpeechRecognizer::destroy(self : SpeechRecognizer) -> Unit {
  m_speech_recognizer__destroy.invoke_void_0(self.0)
}

///|
let m_speech_recognizer__is_on_device_recognition_available : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/SpeechRecognizer", b"isOnDeviceRecognitionAvailable", b"(Landroid/content/Context;)Z",
  true,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/speech/SpeechRecognizer#isOnDeviceRecognitionAvailable(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] SpeechRecognizer::is_on_device_recognition_available(
  context : T,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_speech_recognizer__is_on_device_recognition_available.invoke_static_bool_obj(
    context.as_context().as_jobject(),
  )
  value
}

///|
pub fn SpeechRecognizer::is_on_device_recognition_available_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_speech_recognizer__is_recognition_available : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/SpeechRecognizer", b"isRecognitionAvailable", b"(Landroid/content/Context;)Z",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/speech/SpeechRecognizer#isRecognitionAvailable(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] SpeechRecognizer::is_recognition_available(
  context : T,
) -> Bool {
  let value = m_speech_recognizer__is_recognition_available.invoke_static_bool_obj(
    context.as_context().as_jobject(),
  )
  value
}

///|
let m_speech_recognizer__set_recognition_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/SpeechRecognizer", b"setRecognitionListener", b"(Landroid/speech/RecognitionListener;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/speech/SpeechRecognizer#setRecognitionListener(android.speech.RecognitionListener)>
pub fn[T : IsRecognitionListener] SpeechRecognizer::set_recognition_listener(
  self : SpeechRecognizer,
  listener : T,
) -> Unit {
  m_speech_recognizer__set_recognition_listener.invoke_void_obj(
    self.0,
    listener.as_recognition_listener().as_jobject(),
  )
}

///|
let m_speech_recognizer__start_listening : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/SpeechRecognizer", b"startListening", b"(Landroid/content/Intent;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/speech/SpeechRecognizer#startListening(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] SpeechRecognizer::start_listening(
  self : SpeechRecognizer,
  recognizer_intent : T,
) -> Unit {
  m_speech_recognizer__start_listening.invoke_void_obj(
    self.0,
    recognizer_intent.as_intent().as_jobject(),
  )
}

///|
let m_speech_recognizer__stop_listening : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/SpeechRecognizer", b"stopListening", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/speech/SpeechRecognizer#stopListening()>
pub fn SpeechRecognizer::stop_listening(self : SpeechRecognizer) -> Unit {
  m_speech_recognizer__stop_listening.invoke_void_0(self.0)
}

///|
let m_speech_recognizer__trigger_model_download : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/SpeechRecognizer", b"triggerModelDownload", b"(Landroid/content/Intent;)V",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/speech/SpeechRecognizer#triggerModelDownload(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] SpeechRecognizer::trigger_model_download(
  self : SpeechRecognizer,
  recognizer_intent : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  m_speech_recognizer__trigger_model_download.invoke_void_obj(
    self.0,
    recognizer_intent.as_intent().as_jobject(),
  )
}

///|
pub fn SpeechRecognizer::trigger_model_download_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_speech_recognizer__trigger_model_download_executor_model_download_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/SpeechRecognizer", b"triggerModelDownload", b"(Landroid/content/Intent;Ljava/util/concurrent/Executor;Landroid/speech/ModelDownloadListener;)V",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/speech/SpeechRecognizer#triggerModelDownload(android.content.Intent,%20java.util.concurrent.Executor,%20android.speech.ModelDownloadListener)>
pub fn[
  T0 : @AndroidContent.IsIntent,
  T1 : @JavaUtilConcurrent.IsExecutor,
  T2 : IsModelDownloadListener,
] SpeechRecognizer::trigger_model_download_executor_model_download_listener(
  self : SpeechRecognizer,
  recognizer_intent : T0,
  executor : T1,
  listener : T2,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_speech_recognizer__trigger_model_download_executor_model_download_listener.borrow_args(
    3,
  )
  let held0 = recognizer_intent.as_intent().as_jobject()
  args.set_obj(0, held0)
  let held1 = executor.as_executor().as_jobject()
  args.set_obj(1, held1)
  let held2 = listener.as_model_download_listener().as_jobject()
  args.set_obj(2, held2)
  m_speech_recognizer__trigger_model_download_executor_model_download_listener.invoke_void(
    self.0,
    args,
  )
  m_speech_recognizer__trigger_model_download_executor_model_download_listener.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
pub fn SpeechRecognizer::trigger_model_download_executor_model_download_listener_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
pub fn[T : @JniRuntime.JavaObject] SpeechRecognizer::cast(
  obj : T,
) -> SpeechRecognizer? {
  @JniRuntime.cast(obj.as_jobject())
}
