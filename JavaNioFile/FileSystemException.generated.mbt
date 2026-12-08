///|
/// Docs: <https://developer.android.com/reference/java/nio/file/FileSystemException>
/// java: java.nio.file.FileSystemException
pub struct FileSystemException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for FileSystemException with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for FileSystemException with fn from_jobject(
  obj,
) {
  FileSystemException(obj)
}

///|
pub impl @JniRuntime.JavaObject for FileSystemException with fn static_class_name() {
  Some(b"java/nio/file/FileSystemException")
}

///|
pub impl Eq for FileSystemException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for FileSystemException with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for FileSystemException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend FileSystemException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend FileSystemException with Eq::{equal, not_equal}

///|
pub extend FileSystemException with Hash::{hash_combine, hash}

///|
pub extend FileSystemException with Show::{output, to_string}

///|
pub impl @debug.Debug for FileSystemException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "FileSystemException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend FileSystemException with @debug.Debug::{to_repr}

///|
pub(open) trait IsFileSystemException {
  fn as_file_system_exception(Self) -> FileSystemException
}

///|
pub impl IsFileSystemException for FileSystemException with fn as_file_system_exception(
  self,
) {
  self
}

///|
pub extend FileSystemException with IsFileSystemException::{
  as_file_system_exception,
}

///|
pub impl @JavaIo.IsIOException for FileSystemException with fn as_io_exception(
  self,
) {
  @JavaIo.IOException::from_jobject(self.0)
}

///|
pub extend FileSystemException with @JavaIo.IsIOException::{as_io_exception}

///|
pub impl @JavaIo.IsSerializable for FileSystemException with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend FileSystemException with @JavaIo.IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsException for FileSystemException with fn as_exception(
  self,
) {
  @JavaLang.Exception::from_jobject(self.0)
}

///|
pub extend FileSystemException with @JavaLang.IsException::{as_exception}

///|
pub impl @JavaLang.IsObject for FileSystemException with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend FileSystemException with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsThrowable for FileSystemException with fn as_throwable(
  self,
) {
  @JavaLang.Throwable::from_jobject(self.0)
}

///|
pub extend FileSystemException with @JavaLang.IsThrowable::{as_throwable}

///|
let m_file_system_exception__file : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/FileSystemException", b"getFile", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/FileSystemException#getFile()>
pub fn FileSystemException::file(self : FileSystemException) -> String? {
  let value = m_file_system_exception__file.invoke_string_0(self.0)
  value
}

///|
let m_file_system_exception__message : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/FileSystemException", b"getMessage", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/FileSystemException#getMessage()>
pub fn FileSystemException::message(self : FileSystemException) -> String? {
  let value = m_file_system_exception__message.invoke_string_0(self.0)
  value
}

///|
let m_file_system_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/FileSystemException", b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/FileSystemException#FileSystemException(java.lang.String)>
pub fn FileSystemException::new(file : String) -> FileSystemException {
  let args = m_file_system_exception__new.borrow_args(1)
  args.set_string(0, file)
  let made = m_file_system_exception__new.invoke_new(args)
  args.drop_locals()
  m_file_system_exception__new.release_args()
  match made {
    Some(obj) => FileSystemException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      FileSystemException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_file_system_exception__new_string_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/FileSystemException", b"<init>", b"(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/FileSystemException#FileSystemException(java.lang.String,%20java.lang.String,%20java.lang.String)>
pub fn FileSystemException::new_string_string(
  file : String,
  other : String,
  reason : String,
) -> FileSystemException {
  let args = m_file_system_exception__new_string_string.borrow_args(3)
  args.set_string(0, file)
  args.set_string(1, other)
  args.set_string(2, reason)
  let made = m_file_system_exception__new_string_string.invoke_new(args)
  args.drop_locals()
  m_file_system_exception__new_string_string.release_args()
  match made {
    Some(obj) => FileSystemException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      FileSystemException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_file_system_exception__other_file : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/FileSystemException", b"getOtherFile", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/FileSystemException#getOtherFile()>
pub fn FileSystemException::other_file(self : FileSystemException) -> String? {
  let value = m_file_system_exception__other_file.invoke_string_0(self.0)
  value
}

///|
let m_file_system_exception__reason : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/FileSystemException", b"getReason", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/FileSystemException#getReason()>
pub fn FileSystemException::reason(self : FileSystemException) -> String? {
  let value = m_file_system_exception__reason.invoke_string_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] FileSystemException::cast(
  obj : T,
) -> FileSystemException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn FileSystemException::localized_message(
  self : FileSystemException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn FileSystemException::cause(
  self : FileSystemException,
) -> @JavaLang.Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] FileSystemException::init_cause(
  self : FileSystemException,
  cause : T?,
) -> @JavaLang.Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn FileSystemException::to_string_(self : FileSystemException) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn FileSystemException::print_stack_trace(
  self : FileSystemException,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn FileSystemException::fill_in_stack_trace(
  self : FileSystemException,
) -> @JavaLang.Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn FileSystemException::stack_trace(
  self : FileSystemException,
) -> @JniRuntime.JObjectArray[@JavaLang.StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn FileSystemException::set_stack_trace(
  self : FileSystemException,
  stack_trace : @JniRuntime.JObjectArray[@JavaLang.StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] FileSystemException::add_suppressed(
  self : FileSystemException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn FileSystemException::suppressed(
  self : FileSystemException,
) -> @JniRuntime.JObjectArray[@JavaLang.Throwable] {
  self.as_throwable().suppressed()
}
