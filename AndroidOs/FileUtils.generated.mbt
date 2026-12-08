///|
/// Utility methods useful for working with files.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/FileUtils>
/// java: android.os.FileUtils
pub struct FileUtils(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for FileUtils with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for FileUtils with fn from_jobject(obj) {
  FileUtils(obj)
}

///|
pub impl @JniRuntime.JavaObject for FileUtils with fn static_class_name() {
  Some(b"android/os/FileUtils")
}

///|
pub impl Eq for FileUtils with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for FileUtils with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for FileUtils with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend FileUtils with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend FileUtils with Eq::{equal, not_equal}

///|
pub extend FileUtils with Hash::{hash_combine, hash}

///|
pub extend FileUtils with Show::{output, to_string}

///|
pub impl @debug.Debug for FileUtils with fn to_repr(self) {
  @debug.Repr::opaque_("FileUtils", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend FileUtils with @debug.Debug::{to_repr}

///|
pub(open) trait IsFileUtils {
  fn as_file_utils(Self) -> FileUtils
}

///|
pub impl IsFileUtils for FileUtils with fn as_file_utils(self) {
  self
}

///|
pub extend FileUtils with IsFileUtils::{as_file_utils}

///|
pub impl @JavaLang.IsObject for FileUtils with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend FileUtils with @JavaLang.IsObject::{as_object}

///|
let m_file_utils__close_quietly : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/FileUtils", b"closeQuietly", b"(Ljava/io/FileDescriptor;)V", true,
)

///|
/// Closes the given object quietly, ignoring any checked exceptions.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/FileUtils#closeQuietly(java.io.FileDescriptor)>
pub fn[T : @JavaIo.IsFileDescriptor] FileUtils::close_quietly(
  fd : T?,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let held0 = match fd {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_file_descriptor().as_jobject()
  }
  m_file_utils__close_quietly.invoke_static_void_obj(held0)
}

///|
pub fn FileUtils::close_quietly_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_file_utils__close_quietly_auto_closeable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/FileUtils", b"closeQuietly", b"(Ljava/lang/AutoCloseable;)V", true,
)

///|
/// Closes the given object quietly, ignoring any checked exceptions.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/FileUtils#closeQuietly(java.lang.AutoCloseable)>
pub fn[T : @JavaLang.IsAutoCloseable] FileUtils::close_quietly_auto_closeable(
  closeable : T?,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let held0 = match closeable {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_auto_closeable().as_jobject()
  }
  m_file_utils__close_quietly_auto_closeable.invoke_static_void_obj(held0)
}

///|
pub fn FileUtils::close_quietly_auto_closeable_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_file_utils__copy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/FileUtils", b"copy", b"(Ljava/io/FileDescriptor;Ljava/io/FileDescriptor;)J",
  true,
)

///|
/// Copy the contents of one FD to another.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/FileUtils#copy(java.io.FileDescriptor,%20java.io.FileDescriptor)>
pub fn[T0 : @JavaIo.IsFileDescriptor, T1 : @JavaIo.IsFileDescriptor] FileUtils::copy(
  in_ : T0,
  out : T1,
) -> Int64 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_file_utils__copy.borrow_args(2)
  let held0 = in_.as_file_descriptor().as_jobject()
  args.set_obj(0, held0)
  let held1 = out.as_file_descriptor().as_jobject()
  args.set_obj(1, held1)
  let value = m_file_utils__copy.invoke_static_i64(args)
  m_file_utils__copy.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
  value
}

///|
pub fn FileUtils::copy_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_file_utils__copy_cancellation_signal_executor_progress_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/FileUtils", b"copy", b"(Ljava/io/FileDescriptor;Ljava/io/FileDescriptor;Landroid/os/CancellationSignal;Ljava/util/concurrent/Executor;Landroid/os/FileUtils$ProgressListener;)J",
  true,
)

///|
/// Copy the contents of one FD to another.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/FileUtils#copy(java.io.FileDescriptor,%20java.io.FileDescriptor,%20android.os.CancellationSignal,%20java.util.concurrent.Executor,%20android.os.FileUtils.ProgressListener)>
pub fn[
  T0 : @JavaIo.IsFileDescriptor,
  T1 : @JavaIo.IsFileDescriptor,
  T2 : IsCancellationSignal,
  T3 : @JavaUtilConcurrent.IsExecutor,
  T4 : IsFileUtils_ProgressListener,
] FileUtils::copy_cancellation_signal_executor_progress_listener(
  in_ : T0,
  out : T1,
  signal : T2?,
  executor : T3?,
  listener : T4?,
) -> Int64 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_file_utils__copy_cancellation_signal_executor_progress_listener.borrow_args(
    5,
  )
  let held0 = in_.as_file_descriptor().as_jobject()
  args.set_obj(0, held0)
  let held1 = out.as_file_descriptor().as_jobject()
  args.set_obj(1, held1)
  let held2 = match signal {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_cancellation_signal().as_jobject()
  }
  args.set_obj(2, held2)
  let held3 = match executor {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_executor().as_jobject()
  }
  args.set_obj(3, held3)
  let held4 = match listener {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_file_utils_progress_listener().as_jobject()
  }
  args.set_obj(4, held4)
  let value = m_file_utils__copy_cancellation_signal_executor_progress_listener.invoke_static_i64(
    args,
  )
  m_file_utils__copy_cancellation_signal_executor_progress_listener.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
  @JniRuntime.check_jni()
  value
}

///|
pub fn FileUtils::copy_cancellation_signal_executor_progress_listener_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_file_utils__copy_input_stream_output_stream : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/FileUtils", b"copy", b"(Ljava/io/InputStream;Ljava/io/OutputStream;)J",
  true,
)

///|
/// Copy the contents of one stream to another.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/FileUtils#copy(java.io.InputStream,%20java.io.OutputStream)>
pub fn[T0 : @JavaIo.IsInputStream, T1 : @JavaIo.IsOutputStream] FileUtils::copy_input_stream_output_stream(
  in_ : T0,
  out : T1,
) -> Int64 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_file_utils__copy_input_stream_output_stream.borrow_args(2)
  let held0 = in_.as_input_stream().as_jobject()
  args.set_obj(0, held0)
  let held1 = out.as_output_stream().as_jobject()
  args.set_obj(1, held1)
  let value = m_file_utils__copy_input_stream_output_stream.invoke_static_i64(
    args,
  )
  m_file_utils__copy_input_stream_output_stream.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
  value
}

///|
pub fn FileUtils::copy_input_stream_output_stream_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_file_utils__copy_input_stream_output_stream_cancellation_signal_executor_progress_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/FileUtils", b"copy", b"(Ljava/io/InputStream;Ljava/io/OutputStream;Landroid/os/CancellationSignal;Ljava/util/concurrent/Executor;Landroid/os/FileUtils$ProgressListener;)J",
  true,
)

///|
/// Copy the contents of one stream to another.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/FileUtils#copy(java.io.InputStream,%20java.io.OutputStream,%20android.os.CancellationSignal,%20java.util.concurrent.Executor,%20android.os.FileUtils.ProgressListener)>
pub fn[
  T0 : @JavaIo.IsInputStream,
  T1 : @JavaIo.IsOutputStream,
  T2 : IsCancellationSignal,
  T3 : @JavaUtilConcurrent.IsExecutor,
  T4 : IsFileUtils_ProgressListener,
] FileUtils::copy_input_stream_output_stream_cancellation_signal_executor_progress_listener(
  in_ : T0,
  out : T1,
  signal : T2?,
  executor : T3?,
  listener : T4?,
) -> Int64 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_file_utils__copy_input_stream_output_stream_cancellation_signal_executor_progress_listener.borrow_args(
    5,
  )
  let held0 = in_.as_input_stream().as_jobject()
  args.set_obj(0, held0)
  let held1 = out.as_output_stream().as_jobject()
  args.set_obj(1, held1)
  let held2 = match signal {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_cancellation_signal().as_jobject()
  }
  args.set_obj(2, held2)
  let held3 = match executor {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_executor().as_jobject()
  }
  args.set_obj(3, held3)
  let held4 = match listener {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_file_utils_progress_listener().as_jobject()
  }
  args.set_obj(4, held4)
  let value = m_file_utils__copy_input_stream_output_stream_cancellation_signal_executor_progress_listener.invoke_static_i64(
    args,
  )
  m_file_utils__copy_input_stream_output_stream_cancellation_signal_executor_progress_listener.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
  @JniRuntime.check_jni()
  value
}

///|
pub fn FileUtils::copy_input_stream_output_stream_cancellation_signal_executor_progress_listener_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
pub fn[T : @JniRuntime.JavaObject] FileUtils::cast(obj : T) -> FileUtils? {
  @JniRuntime.cast(obj.as_jobject())
}
