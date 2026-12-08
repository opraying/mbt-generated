///|
/// Docs: <https://developer.android.com/reference/java/nio/file/FileSystemLoopException>
/// java: java.nio.file.FileSystemLoopException
pub struct FileSystemLoopException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for FileSystemLoopException with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for FileSystemLoopException with fn from_jobject(
  obj,
) {
  FileSystemLoopException(obj)
}

///|
pub impl @JniRuntime.JavaObject for FileSystemLoopException with fn static_class_name() {
  Some(b"java/nio/file/FileSystemLoopException")
}

///|
pub impl Eq for FileSystemLoopException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for FileSystemLoopException with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for FileSystemLoopException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend FileSystemLoopException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend FileSystemLoopException with Eq::{equal, not_equal}

///|
pub extend FileSystemLoopException with Hash::{hash_combine, hash}

///|
pub extend FileSystemLoopException with Show::{output, to_string}

///|
pub impl @debug.Debug for FileSystemLoopException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "FileSystemLoopException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend FileSystemLoopException with @debug.Debug::{to_repr}

///|
pub(open) trait IsFileSystemLoopException {
  fn as_file_system_loop_exception(Self) -> FileSystemLoopException
}

///|
pub impl IsFileSystemLoopException for FileSystemLoopException with fn as_file_system_loop_exception(
  self,
) {
  self
}

///|
pub extend FileSystemLoopException with IsFileSystemLoopException::{
  as_file_system_loop_exception,
}

///|
pub impl @JavaIo.IsIOException for FileSystemLoopException with fn as_io_exception(
  self,
) {
  @JavaIo.IOException::from_jobject(self.0)
}

///|
pub extend FileSystemLoopException with @JavaIo.IsIOException::{as_io_exception}

///|
pub impl @JavaIo.IsSerializable for FileSystemLoopException with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend FileSystemLoopException with @JavaIo.IsSerializable::{
  as_serializable,
}

///|
pub impl @JavaLang.IsException for FileSystemLoopException with fn as_exception(
  self,
) {
  @JavaLang.Exception::from_jobject(self.0)
}

///|
pub extend FileSystemLoopException with @JavaLang.IsException::{as_exception}

///|
pub impl @JavaLang.IsObject for FileSystemLoopException with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend FileSystemLoopException with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsThrowable for FileSystemLoopException with fn as_throwable(
  self,
) {
  @JavaLang.Throwable::from_jobject(self.0)
}

///|
pub extend FileSystemLoopException with @JavaLang.IsThrowable::{as_throwable}

///|
pub impl IsFileSystemException for FileSystemLoopException with fn as_file_system_exception(
  self,
) {
  FileSystemException::from_jobject(self.0)
}

///|
pub extend FileSystemLoopException with IsFileSystemException::{
  as_file_system_exception,
}

///|
let m_file_system_loop_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/FileSystemLoopException", b"<init>", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/FileSystemLoopException#FileSystemLoopException(java.lang.String)>
pub fn FileSystemLoopException::new(file : String) -> FileSystemLoopException {
  let args = m_file_system_loop_exception__new.borrow_args(1)
  args.set_string(0, file)
  let made = m_file_system_loop_exception__new.invoke_new(args)
  args.drop_locals()
  m_file_system_loop_exception__new.release_args()
  match made {
    Some(obj) => FileSystemLoopException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      FileSystemLoopException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] FileSystemLoopException::cast(
  obj : T,
) -> FileSystemLoopException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/FileSystemException#getFile()>
pub fn FileSystemLoopException::file(self : FileSystemLoopException) -> String? {
  self.as_file_system_exception().file()
}

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/FileSystemException#getOtherFile()>
pub fn FileSystemLoopException::other_file(
  self : FileSystemLoopException,
) -> String? {
  self.as_file_system_exception().other_file()
}

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/FileSystemException#getReason()>
pub fn FileSystemLoopException::reason(
  self : FileSystemLoopException,
) -> String? {
  self.as_file_system_exception().reason()
}

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/FileSystemException#getMessage()>
pub fn FileSystemLoopException::message(
  self : FileSystemLoopException,
) -> String? {
  self.as_file_system_exception().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn FileSystemLoopException::localized_message(
  self : FileSystemLoopException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn FileSystemLoopException::cause(
  self : FileSystemLoopException,
) -> @JavaLang.Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] FileSystemLoopException::init_cause(
  self : FileSystemLoopException,
  cause : T?,
) -> @JavaLang.Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn FileSystemLoopException::to_string_(
  self : FileSystemLoopException,
) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn FileSystemLoopException::print_stack_trace(
  self : FileSystemLoopException,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn FileSystemLoopException::fill_in_stack_trace(
  self : FileSystemLoopException,
) -> @JavaLang.Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn FileSystemLoopException::stack_trace(
  self : FileSystemLoopException,
) -> @JniRuntime.JObjectArray[@JavaLang.StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn FileSystemLoopException::set_stack_trace(
  self : FileSystemLoopException,
  stack_trace : @JniRuntime.JObjectArray[@JavaLang.StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] FileSystemLoopException::add_suppressed(
  self : FileSystemLoopException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn FileSystemLoopException::suppressed(
  self : FileSystemLoopException,
) -> @JniRuntime.JObjectArray[@JavaLang.Throwable] {
  self.as_throwable().suppressed()
}
