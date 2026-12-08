///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/speech/RecognitionSupportCallback>
/// java: android.speech.RecognitionSupportCallback
pub struct RecognitionSupportCallback(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for RecognitionSupportCallback with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for RecognitionSupportCallback with fn from_jobject(
  obj,
) {
  RecognitionSupportCallback(obj)
}

///|
pub impl @JniRuntime.JavaObject for RecognitionSupportCallback with fn static_class_name() {
  Some(b"android/speech/RecognitionSupportCallback")
}

///|
pub impl Eq for RecognitionSupportCallback with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for RecognitionSupportCallback with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for RecognitionSupportCallback with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend RecognitionSupportCallback with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend RecognitionSupportCallback with Eq::{equal, not_equal}

///|
pub extend RecognitionSupportCallback with Hash::{hash_combine, hash}

///|
pub extend RecognitionSupportCallback with Show::{output, to_string}

///|
pub impl @debug.Debug for RecognitionSupportCallback with fn to_repr(self) {
  @debug.Repr::opaque_(
    "RecognitionSupportCallback",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend RecognitionSupportCallback with @debug.Debug::{to_repr}

///|
pub(open) trait IsRecognitionSupportCallback {
  fn as_recognition_support_callback(Self) -> RecognitionSupportCallback
}

///|
pub impl IsRecognitionSupportCallback for RecognitionSupportCallback with fn as_recognition_support_callback(
  self,
) {
  self
}

///|
pub extend RecognitionSupportCallback with IsRecognitionSupportCallback::{
  as_recognition_support_callback,
}

///|
pub impl @JavaLang.IsObject for RecognitionSupportCallback with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend RecognitionSupportCallback with @JavaLang.IsObject::{as_object}

///|
let m_recognition_support_callback__on_error : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/RecognitionSupportCallback", b"onError", b"(I)V", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/speech/RecognitionSupportCallback#onError(int)>
pub fn RecognitionSupportCallback::on_error(
  self : RecognitionSupportCallback,
  arg0 : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  m_recognition_support_callback__on_error.invoke_void_i32(self.0, arg0)
}

///|
pub fn RecognitionSupportCallback::on_error_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_recognition_support_callback__on_support_result : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/RecognitionSupportCallback", b"onSupportResult", b"(Landroid/speech/RecognitionSupport;)V",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/speech/RecognitionSupportCallback#onSupportResult(android.speech.RecognitionSupport)>
pub fn[T : IsRecognitionSupport] RecognitionSupportCallback::on_support_result(
  self : RecognitionSupportCallback,
  arg0 : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  m_recognition_support_callback__on_support_result.invoke_void_obj(
    self.0,
    arg0.as_recognition_support().as_jobject(),
  )
}

///|
pub fn RecognitionSupportCallback::on_support_result_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
pub fn[T : @JniRuntime.JavaObject] RecognitionSupportCallback::cast(
  obj : T,
) -> RecognitionSupportCallback? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.speech.RecognitionSupportCallback`.
pub fn RecognitionSupportCallback::implement(
  on_support_result? : (RecognitionSupport) -> Unit raise?,
  on_error? : (Int32) -> Unit raise?,
) -> RecognitionSupportCallback raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/speech/RecognitionSupportCallback"],
    (__sig, __args) => {
      if __sig == "onSupportResult(Landroid/speech/RecognitionSupport;)V" &&
        __args.length() >= 1 {
        match on_support_result {
          None => None
          Some(__cb) => {
            let __a0 : RecognitionSupport = match __args[0] {
              None => {
                @JniRuntime.abort_null()
                RecognitionSupport::from_jobject(@JniRuntime.null_object())
              }
              Some(obj) => RecognitionSupport::from_jobject(obj)
            }
            __cb(__a0)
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
      } else {
        None
      }
    },
  )
  RecognitionSupportCallback::from_jobject(__proxy)
}
