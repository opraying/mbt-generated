///|
/// An interface describing the callback for bugreport progress and status.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/BugreportManager.BugreportCallback>
/// java: android.os.BugreportManager$BugreportCallback
pub struct BugreportManager_BugreportCallback(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for BugreportManager_BugreportCallback with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for BugreportManager_BugreportCallback with fn from_jobject(
  obj,
) {
  BugreportManager_BugreportCallback(obj)
}

///|
pub impl @JniRuntime.JavaObject for BugreportManager_BugreportCallback with fn static_class_name() {
  Some(b"android/os/BugreportManager$BugreportCallback")
}

///|
pub impl Eq for BugreportManager_BugreportCallback with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for BugreportManager_BugreportCallback with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for BugreportManager_BugreportCallback with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend BugreportManager_BugreportCallback with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend BugreportManager_BugreportCallback with Eq::{equal, not_equal}

///|
pub extend BugreportManager_BugreportCallback with Hash::{hash_combine, hash}

///|
pub extend BugreportManager_BugreportCallback with Show::{output, to_string}

///|
pub impl @debug.Debug for BugreportManager_BugreportCallback with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "BugreportManager_BugreportCallback",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend BugreportManager_BugreportCallback with @debug.Debug::{to_repr}

///|
pub(open) trait IsBugreportManager_BugreportCallback {
  fn as_bugreport_manager_bugreport_callback(Self) -> BugreportManager_BugreportCallback
}

///|
pub impl IsBugreportManager_BugreportCallback for BugreportManager_BugreportCallback with fn as_bugreport_manager_bugreport_callback(
  self,
) {
  self
}

///|
pub extend BugreportManager_BugreportCallback with IsBugreportManager_BugreportCallback::{
  as_bugreport_manager_bugreport_callback,
}

///|
pub impl @JavaLang.IsObject for BugreportManager_BugreportCallback with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend BugreportManager_BugreportCallback with @JavaLang.IsObject::{
  as_object,
}

///|
/// Docs: <https://developer.android.com/reference/android/os/BugreportManager.BugreportCallback#BUGREPORT_ERROR_ANOTHER_REPORT_IN_PROGRESS>
pub const BugreportManager_BugreportCallback_BUGREPORT_ERROR_ANOTHER_REPORT_IN_PROGRESS : Int32 = 5

///|
/// Docs: <https://developer.android.com/reference/android/os/BugreportManager.BugreportCallback#BUGREPORT_ERROR_INVALID_INPUT>
pub const BugreportManager_BugreportCallback_BUGREPORT_ERROR_INVALID_INPUT : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/os/BugreportManager.BugreportCallback#BUGREPORT_ERROR_NO_BUGREPORT_TO_RETRIEVE>
pub const BugreportManager_BugreportCallback_BUGREPORT_ERROR_NO_BUGREPORT_TO_RETRIEVE : Int32 = 6

///|
/// Docs: <https://developer.android.com/reference/android/os/BugreportManager.BugreportCallback#BUGREPORT_ERROR_RUNTIME>
pub const BugreportManager_BugreportCallback_BUGREPORT_ERROR_RUNTIME : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/os/BugreportManager.BugreportCallback#BUGREPORT_ERROR_USER_CONSENT_TIMED_OUT>
pub const BugreportManager_BugreportCallback_BUGREPORT_ERROR_USER_CONSENT_TIMED_OUT : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/os/BugreportManager.BugreportCallback#BUGREPORT_ERROR_USER_DENIED_CONSENT>
pub const BugreportManager_BugreportCallback_BUGREPORT_ERROR_USER_DENIED_CONSENT : Int32 = 3

///|
let m_bugreport_manager_bugreport_callback__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/BugreportManager$BugreportCallback", b"<init>", b"()V", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/BugreportManager.BugreportCallback#BugreportCallback()>
pub fn BugreportManager_BugreportCallback::new() -> BugreportManager_BugreportCallback raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let made = m_bugreport_manager_bugreport_callback__new.invoke_new_0()
  match made {
    Some(obj) => BugreportManager_BugreportCallback::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      BugreportManager_BugreportCallback::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
pub fn BugreportManager_BugreportCallback::new_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_bugreport_manager_bugreport_callback__on_early_report_finished : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/BugreportManager$BugreportCallback", b"onEarlyReportFinished", b"()V",
  false,
)

///|
/// Called when it is ready for calling app to show UI, showing any extra UI before this callback can interfere with bugreport generation.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/BugreportManager.BugreportCallback#onEarlyReportFinished()>
pub fn BugreportManager_BugreportCallback::on_early_report_finished(
  self : BugreportManager_BugreportCallback,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  m_bugreport_manager_bugreport_callback__on_early_report_finished.invoke_void_0(
    self.0,
  )
}

///|
pub fn BugreportManager_BugreportCallback::on_early_report_finished_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_bugreport_manager_bugreport_callback__on_error : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/BugreportManager$BugreportCallback", b"onError", b"(I)V", false,
)

///|
/// Called when taking bugreport resulted in an error.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/BugreportManager.BugreportCallback#onError(int)>
pub fn BugreportManager_BugreportCallback::on_error(
  self : BugreportManager_BugreportCallback,
  error_code : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  m_bugreport_manager_bugreport_callback__on_error.invoke_void_i32(
    self.0,
    error_code,
  )
}

///|
pub fn BugreportManager_BugreportCallback::on_error_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_bugreport_manager_bugreport_callback__on_finished : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/BugreportManager$BugreportCallback", b"onFinished", b"()V", false,
)

///|
/// Called when taking bugreport finishes successfully.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/BugreportManager.BugreportCallback#onFinished()>
pub fn BugreportManager_BugreportCallback::on_finished(
  self : BugreportManager_BugreportCallback,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  m_bugreport_manager_bugreport_callback__on_finished.invoke_void_0(self.0)
}

///|
pub fn BugreportManager_BugreportCallback::on_finished_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_bugreport_manager_bugreport_callback__on_progress : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/BugreportManager$BugreportCallback", b"onProgress", b"(F)V", false,
)

///|
/// Called when there is a progress update.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/BugreportManager.BugreportCallback#onProgress(float)>
pub fn BugreportManager_BugreportCallback::on_progress(
  self : BugreportManager_BugreportCallback,
  progress : Float,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  m_bugreport_manager_bugreport_callback__on_progress.invoke_void_f32(
    self.0,
    progress,
  )
}

///|
pub fn BugreportManager_BugreportCallback::on_progress_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
pub fn[T : @JniRuntime.JavaObject] BugreportManager_BugreportCallback::cast(
  obj : T,
) -> BugreportManager_BugreportCallback? {
  @JniRuntime.cast(obj.as_jobject())
}
