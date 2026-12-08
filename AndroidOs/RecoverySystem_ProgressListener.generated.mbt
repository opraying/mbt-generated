///|
/// Interface definition for a callback to be invoked regularly as verification proceeds.
/// Docs: <https://developer.android.com/reference/android/os/RecoverySystem.ProgressListener>
/// java: android.os.RecoverySystem$ProgressListener
pub struct RecoverySystem_ProgressListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for RecoverySystem_ProgressListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for RecoverySystem_ProgressListener with fn from_jobject(
  obj,
) {
  RecoverySystem_ProgressListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for RecoverySystem_ProgressListener with fn static_class_name() {
  Some(b"android/os/RecoverySystem$ProgressListener")
}

///|
pub impl Eq for RecoverySystem_ProgressListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for RecoverySystem_ProgressListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for RecoverySystem_ProgressListener with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend RecoverySystem_ProgressListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend RecoverySystem_ProgressListener with Eq::{equal, not_equal}

///|
pub extend RecoverySystem_ProgressListener with Hash::{hash_combine, hash}

///|
pub extend RecoverySystem_ProgressListener with Show::{output, to_string}

///|
pub impl @debug.Debug for RecoverySystem_ProgressListener with fn to_repr(self) {
  @debug.Repr::opaque_(
    "RecoverySystem_ProgressListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend RecoverySystem_ProgressListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsRecoverySystem_ProgressListener {
  fn as_recovery_system_progress_listener(Self) -> RecoverySystem_ProgressListener
}

///|
pub impl IsRecoverySystem_ProgressListener for RecoverySystem_ProgressListener with fn as_recovery_system_progress_listener(
  self,
) {
  self
}

///|
pub extend RecoverySystem_ProgressListener with IsRecoverySystem_ProgressListener::{
  as_recovery_system_progress_listener,
}

///|
pub impl @JavaLang.IsObject for RecoverySystem_ProgressListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend RecoverySystem_ProgressListener with @JavaLang.IsObject::{as_object}

///|
let m_recovery_system_progress_listener__on_progress : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/RecoverySystem$ProgressListener", b"onProgress", b"(I)V", false,
)

///|
/// Called periodically as the verification progresses.
/// Docs: <https://developer.android.com/reference/android/os/RecoverySystem.ProgressListener#onProgress(int)>
pub fn RecoverySystem_ProgressListener::on_progress(
  self : RecoverySystem_ProgressListener,
  progress : Int32,
) -> Unit {
  m_recovery_system_progress_listener__on_progress.invoke_void_i32(
    self.0,
    progress,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] RecoverySystem_ProgressListener::cast(
  obj : T,
) -> RecoverySystem_ProgressListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.os.RecoverySystem$ProgressListener.onProgress`.
pub fn RecoverySystem_ProgressListener::implement(
  on_progress : (Int32) -> Unit raise?,
) -> RecoverySystem_ProgressListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/os/RecoverySystem$ProgressListener"],
    (__sig, __args) => {
      if __sig == "onProgress(I)V" && __args.length() >= 1 {
        let __a0 = @JniRuntime.unbox_int(__args[0])
        on_progress(__a0)
        None
      } else {
        None
      }
    },
  )
  RecoverySystem_ProgressListener::from_jobject(__proxy)
}
