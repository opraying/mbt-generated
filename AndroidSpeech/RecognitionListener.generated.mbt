///|
/// Docs: <https://developer.android.com/reference/android/speech/RecognitionListener>
/// java: android.speech.RecognitionListener
pub struct RecognitionListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for RecognitionListener with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for RecognitionListener with fn from_jobject(
  obj,
) {
  RecognitionListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for RecognitionListener with fn static_class_name() {
  Some(b"android/speech/RecognitionListener")
}

///|
pub impl Eq for RecognitionListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for RecognitionListener with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for RecognitionListener with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend RecognitionListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend RecognitionListener with Eq::{equal, not_equal}

///|
pub extend RecognitionListener with Hash::{hash_combine, hash}

///|
pub extend RecognitionListener with Show::{output, to_string}

///|
pub impl @debug.Debug for RecognitionListener with fn to_repr(self) {
  @debug.Repr::opaque_(
    "RecognitionListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend RecognitionListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsRecognitionListener {
  fn as_recognition_listener(Self) -> RecognitionListener
}

///|
pub impl IsRecognitionListener for RecognitionListener with fn as_recognition_listener(
  self,
) {
  self
}

///|
pub extend RecognitionListener with IsRecognitionListener::{
  as_recognition_listener,
}

///|
pub impl @JavaLang.IsObject for RecognitionListener with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend RecognitionListener with @JavaLang.IsObject::{as_object}

///|
let m_recognition_listener__on_beginning_of_speech : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/RecognitionListener", b"onBeginningOfSpeech", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/speech/RecognitionListener#onBeginningOfSpeech()>
pub fn RecognitionListener::on_beginning_of_speech(
  self : RecognitionListener,
) -> Unit {
  m_recognition_listener__on_beginning_of_speech.invoke_void_0(self.0)
}

///|
let m_recognition_listener__on_buffer_received : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/RecognitionListener", b"onBufferReceived", b"([B)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/speech/RecognitionListener#onBufferReceived(byte[])>
pub fn RecognitionListener::on_buffer_received(
  self : RecognitionListener,
  arg0 : @JniRuntime.JByteArray,
) -> Unit {
  m_recognition_listener__on_buffer_received.invoke_void_obj(
    self.0,
    arg0.as_jobject(),
  )
}

///|
let m_recognition_listener__on_end_of_segmented_session : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/RecognitionListener", b"onEndOfSegmentedSession", b"()V", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/speech/RecognitionListener#onEndOfSegmentedSession()>
pub fn RecognitionListener::on_end_of_segmented_session(
  self : RecognitionListener,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  m_recognition_listener__on_end_of_segmented_session.invoke_void_0(self.0)
}

///|
pub fn RecognitionListener::on_end_of_segmented_session_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_recognition_listener__on_end_of_speech : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/RecognitionListener", b"onEndOfSpeech", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/speech/RecognitionListener#onEndOfSpeech()>
pub fn RecognitionListener::on_end_of_speech(
  self : RecognitionListener,
) -> Unit {
  m_recognition_listener__on_end_of_speech.invoke_void_0(self.0)
}

///|
let m_recognition_listener__on_error : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/RecognitionListener", b"onError", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/speech/RecognitionListener#onError(int)>
pub fn RecognitionListener::on_error(
  self : RecognitionListener,
  arg0 : Int32,
) -> Unit {
  m_recognition_listener__on_error.invoke_void_i32(self.0, arg0)
}

///|
let m_recognition_listener__on_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/RecognitionListener", b"onEvent", b"(ILandroid/os/Bundle;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/speech/RecognitionListener#onEvent(int,%20android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] RecognitionListener::on_event(
  self : RecognitionListener,
  arg0 : Int32,
  arg1 : T,
) -> Unit {
  m_recognition_listener__on_event.invoke_void_i32_obj(
    self.0,
    arg0,
    arg1.as_bundle().as_jobject(),
  )
}

///|
let m_recognition_listener__on_language_detection : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/RecognitionListener", b"onLanguageDetection", b"(Landroid/os/Bundle;)V",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/speech/RecognitionListener#onLanguageDetection(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] RecognitionListener::on_language_detection(
  self : RecognitionListener,
  results : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  m_recognition_listener__on_language_detection.invoke_void_obj(
    self.0,
    results.as_bundle().as_jobject(),
  )
}

///|
pub fn RecognitionListener::on_language_detection_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_recognition_listener__on_partial_results : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/RecognitionListener", b"onPartialResults", b"(Landroid/os/Bundle;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/speech/RecognitionListener#onPartialResults(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] RecognitionListener::on_partial_results(
  self : RecognitionListener,
  arg0 : T,
) -> Unit {
  m_recognition_listener__on_partial_results.invoke_void_obj(
    self.0,
    arg0.as_bundle().as_jobject(),
  )
}

///|
let m_recognition_listener__on_ready_for_speech : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/RecognitionListener", b"onReadyForSpeech", b"(Landroid/os/Bundle;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/speech/RecognitionListener#onReadyForSpeech(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] RecognitionListener::on_ready_for_speech(
  self : RecognitionListener,
  arg0 : T,
) -> Unit {
  m_recognition_listener__on_ready_for_speech.invoke_void_obj(
    self.0,
    arg0.as_bundle().as_jobject(),
  )
}

///|
let m_recognition_listener__on_results : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/RecognitionListener", b"onResults", b"(Landroid/os/Bundle;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/speech/RecognitionListener#onResults(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] RecognitionListener::on_results(
  self : RecognitionListener,
  arg0 : T,
) -> Unit {
  m_recognition_listener__on_results.invoke_void_obj(
    self.0,
    arg0.as_bundle().as_jobject(),
  )
}

///|
let m_recognition_listener__on_rms_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/RecognitionListener", b"onRmsChanged", b"(F)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/speech/RecognitionListener#onRmsChanged(float)>
pub fn RecognitionListener::on_rms_changed(
  self : RecognitionListener,
  arg0 : Float,
) -> Unit {
  m_recognition_listener__on_rms_changed.invoke_void_f32(self.0, arg0)
}

///|
let m_recognition_listener__on_segment_results : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/RecognitionListener", b"onSegmentResults", b"(Landroid/os/Bundle;)V",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/speech/RecognitionListener#onSegmentResults(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] RecognitionListener::on_segment_results(
  self : RecognitionListener,
  segment_results : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  m_recognition_listener__on_segment_results.invoke_void_obj(
    self.0,
    segment_results.as_bundle().as_jobject(),
  )
}

///|
pub fn RecognitionListener::on_segment_results_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
pub fn[T : @JniRuntime.JavaObject] RecognitionListener::cast(
  obj : T,
) -> RecognitionListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.speech.RecognitionListener`.
pub fn RecognitionListener::implement(
  on_ready_for_speech? : (@AndroidOs.Bundle?) -> Unit raise?,
  on_beginning_of_speech? : () -> Unit raise?,
  on_rms_changed? : (Float) -> Unit raise?,
  on_buffer_received? : (@JniRuntime.JByteArray?) -> Unit raise?,
  on_end_of_speech? : () -> Unit raise?,
  on_error? : (Int32) -> Unit raise?,
  on_results? : (@AndroidOs.Bundle?) -> Unit raise?,
  on_partial_results? : (@AndroidOs.Bundle?) -> Unit raise?,
  on_event? : (Int32, @AndroidOs.Bundle?) -> Unit raise?,
) -> RecognitionListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/speech/RecognitionListener"],
    (__sig, __args) => {
      if __sig == "onReadyForSpeech(Landroid/os/Bundle;)V" &&
        __args.length() >= 1 {
        match on_ready_for_speech {
          None => None
          Some(__cb) => {
            let __a0 : @AndroidOs.Bundle? = match __args[0] {
              None => None
              Some(obj) => Some(@AndroidOs.Bundle::from_jobject(obj))
            }
            __cb(__a0)
            None
          }
        }
      } else if __sig == "onBeginningOfSpeech()V" {
        match on_beginning_of_speech {
          None => None
          Some(__cb) => {
            __cb()
            None
          }
        }
      } else if __sig == "onRmsChanged(F)V" && __args.length() >= 1 {
        match on_rms_changed {
          None => None
          Some(__cb) => {
            let __a0 = @JniRuntime.unbox_float(__args[0])
            __cb(__a0)
            None
          }
        }
      } else if __sig == "onBufferReceived([B)V" && __args.length() >= 1 {
        match on_buffer_received {
          None => None
          Some(__cb) => {
            let __a0 : @JniRuntime.JByteArray? = match __args[0] {
              None => None
              Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
            }
            __cb(__a0)
            None
          }
        }
      } else if __sig == "onEndOfSpeech()V" {
        match on_end_of_speech {
          None => None
          Some(__cb) => {
            __cb()
            None
          }
        }
      } else if __sig == "onError(I)V" && __args.length() >= 1 {
        match on_error {
          None => None
          Some(__cb) => {
            let __a0 = @JniRuntime.unbox_int(__args[0])
            __cb(__a0)
            None
          }
        }
      } else if __sig == "onResults(Landroid/os/Bundle;)V" &&
        __args.length() >= 1 {
        match on_results {
          None => None
          Some(__cb) => {
            let __a0 : @AndroidOs.Bundle? = match __args[0] {
              None => None
              Some(obj) => Some(@AndroidOs.Bundle::from_jobject(obj))
            }
            __cb(__a0)
            None
          }
        }
      } else if __sig == "onPartialResults(Landroid/os/Bundle;)V" &&
        __args.length() >= 1 {
        match on_partial_results {
          None => None
          Some(__cb) => {
            let __a0 : @AndroidOs.Bundle? = match __args[0] {
              None => None
              Some(obj) => Some(@AndroidOs.Bundle::from_jobject(obj))
            }
            __cb(__a0)
            None
          }
        }
      } else if __sig == "onEvent(ILandroid/os/Bundle;)V" &&
        __args.length() >= 2 {
        match on_event {
          None => None
          Some(__cb) => {
            let __a0 = @JniRuntime.unbox_int(__args[0])
            let __a1 : @AndroidOs.Bundle? = match __args[1] {
              None => None
              Some(obj) => Some(@AndroidOs.Bundle::from_jobject(obj))
            }
            __cb(__a0, __a1)
            None
          }
        }
      } else {
        None
      }
    },
  )
  RecognitionListener::from_jobject(__proxy)
}
