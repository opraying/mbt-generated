///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/speech/ModelDownloadListener>
/// java: android.speech.ModelDownloadListener
pub struct ModelDownloadListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ModelDownloadListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ModelDownloadListener with fn from_jobject(
  obj,
) {
  ModelDownloadListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for ModelDownloadListener with fn static_class_name() {
  Some(b"android/speech/ModelDownloadListener")
}

///|
pub impl Eq for ModelDownloadListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ModelDownloadListener with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ModelDownloadListener with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ModelDownloadListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ModelDownloadListener with Eq::{equal, not_equal}

///|
pub extend ModelDownloadListener with Hash::{hash_combine, hash}

///|
pub extend ModelDownloadListener with Show::{output, to_string}

///|
pub impl @debug.Debug for ModelDownloadListener with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ModelDownloadListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ModelDownloadListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsModelDownloadListener {
  fn as_model_download_listener(Self) -> ModelDownloadListener
}

///|
pub impl IsModelDownloadListener for ModelDownloadListener with fn as_model_download_listener(
  self,
) {
  self
}

///|
pub extend ModelDownloadListener with IsModelDownloadListener::{
  as_model_download_listener,
}

///|
pub impl @JavaLang.IsObject for ModelDownloadListener with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ModelDownloadListener with @JavaLang.IsObject::{as_object}

///|
let m_model_download_listener__on_error : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/ModelDownloadListener", b"onError", b"(I)V", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/speech/ModelDownloadListener#onError(int)>
pub fn ModelDownloadListener::on_error(
  self : ModelDownloadListener,
  arg0 : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  m_model_download_listener__on_error.invoke_void_i32(self.0, arg0)
}

///|
pub fn ModelDownloadListener::on_error_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_model_download_listener__on_progress : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/ModelDownloadListener", b"onProgress", b"(I)V", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/speech/ModelDownloadListener#onProgress(int)>
pub fn ModelDownloadListener::on_progress(
  self : ModelDownloadListener,
  progress : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  m_model_download_listener__on_progress.invoke_void_i32(self.0, progress)
}

///|
pub fn ModelDownloadListener::on_progress_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_model_download_listener__on_scheduled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/ModelDownloadListener", b"onScheduled", b"()V", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/speech/ModelDownloadListener#onScheduled()>
pub fn ModelDownloadListener::on_scheduled(
  self : ModelDownloadListener,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  m_model_download_listener__on_scheduled.invoke_void_0(self.0)
}

///|
pub fn ModelDownloadListener::on_scheduled_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_model_download_listener__on_success : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/ModelDownloadListener", b"onSuccess", b"()V", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/speech/ModelDownloadListener#onSuccess()>
pub fn ModelDownloadListener::on_success(
  self : ModelDownloadListener,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  m_model_download_listener__on_success.invoke_void_0(self.0)
}

///|
pub fn ModelDownloadListener::on_success_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
pub fn[T : @JniRuntime.JavaObject] ModelDownloadListener::cast(
  obj : T,
) -> ModelDownloadListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.speech.ModelDownloadListener`.
pub fn ModelDownloadListener::implement(
  on_progress? : (Int32) -> Unit raise?,
  on_success? : () -> Unit raise?,
  on_scheduled? : () -> Unit raise?,
  on_error? : (Int32) -> Unit raise?,
) -> ModelDownloadListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/speech/ModelDownloadListener"],
    (__sig, __args) => {
      if __sig == "onProgress(I)V" && __args.length() >= 1 {
        match on_progress {
          None => None
          Some(__cb) => {
            let __a0 = @JniRuntime.unbox_int(__args[0])
            __cb(__a0)
            None
          }
        }
      } else if __sig == "onSuccess()V" {
        match on_success {
          None => None
          Some(__cb) => {
            __cb()
            None
          }
        }
      } else if __sig == "onScheduled()V" {
        match on_scheduled {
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
      } else {
        None
      }
    },
  )
  ModelDownloadListener::from_jobject(__proxy)
}
