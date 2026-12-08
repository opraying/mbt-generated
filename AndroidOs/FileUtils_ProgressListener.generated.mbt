///|
/// Listener that is called periodically as progress is made.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/FileUtils.ProgressListener>
/// java: android.os.FileUtils$ProgressListener
pub struct FileUtils_ProgressListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for FileUtils_ProgressListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for FileUtils_ProgressListener with fn from_jobject(
  obj,
) {
  FileUtils_ProgressListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for FileUtils_ProgressListener with fn static_class_name() {
  Some(b"android/os/FileUtils$ProgressListener")
}

///|
pub impl Eq for FileUtils_ProgressListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for FileUtils_ProgressListener with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for FileUtils_ProgressListener with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend FileUtils_ProgressListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend FileUtils_ProgressListener with Eq::{equal, not_equal}

///|
pub extend FileUtils_ProgressListener with Hash::{hash_combine, hash}

///|
pub extend FileUtils_ProgressListener with Show::{output, to_string}

///|
pub impl @debug.Debug for FileUtils_ProgressListener with fn to_repr(self) {
  @debug.Repr::opaque_(
    "FileUtils_ProgressListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend FileUtils_ProgressListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsFileUtils_ProgressListener {
  fn as_file_utils_progress_listener(Self) -> FileUtils_ProgressListener
}

///|
pub impl IsFileUtils_ProgressListener for FileUtils_ProgressListener with fn as_file_utils_progress_listener(
  self,
) {
  self
}

///|
pub extend FileUtils_ProgressListener with IsFileUtils_ProgressListener::{
  as_file_utils_progress_listener,
}

///|
pub impl @JavaLang.IsObject for FileUtils_ProgressListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend FileUtils_ProgressListener with @JavaLang.IsObject::{as_object}

///|
let m_file_utils_progress_listener__on_progress : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/FileUtils$ProgressListener", b"onProgress", b"(J)V", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/FileUtils.ProgressListener#onProgress(long)>
pub fn FileUtils_ProgressListener::on_progress(
  self : FileUtils_ProgressListener,
  progress : Int64,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_file_utils_progress_listener__on_progress.invoke_void_i64(self.0, progress)
}

///|
pub fn FileUtils_ProgressListener::on_progress_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
pub fn[T : @JniRuntime.JavaObject] FileUtils_ProgressListener::cast(
  obj : T,
) -> FileUtils_ProgressListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.os.FileUtils$ProgressListener.onProgress`.
pub fn FileUtils_ProgressListener::implement(
  on_progress : (Int64) -> Unit raise?,
) -> FileUtils_ProgressListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/os/FileUtils$ProgressListener"],
    (__sig, __args) => {
      if __sig == "onProgress(J)V" && __args.length() >= 1 {
        let __a0 = @JniRuntime.unbox_long(__args[0])
        on_progress(__a0)
        None
      } else {
        None
      }
    },
  )
  FileUtils_ProgressListener::from_jobject(__proxy)
}
