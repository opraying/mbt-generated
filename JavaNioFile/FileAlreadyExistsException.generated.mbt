///|
/// Docs: <https://developer.android.com/reference/java/nio/file/FileAlreadyExistsException>
/// java: java.nio.file.FileAlreadyExistsException
pub struct FileAlreadyExistsException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for FileAlreadyExistsException with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for FileAlreadyExistsException with fn from_jobject(
  obj,
) {
  FileAlreadyExistsException(obj)
}

///|
pub impl @JniRuntime.JavaObject for FileAlreadyExistsException with fn static_class_name() {
  Some(b"java/nio/file/FileAlreadyExistsException")
}

///|
pub impl Eq for FileAlreadyExistsException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for FileAlreadyExistsException with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for FileAlreadyExistsException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend FileAlreadyExistsException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend FileAlreadyExistsException with Eq::{equal, not_equal}

///|
pub extend FileAlreadyExistsException with Hash::{hash_combine, hash}

///|
pub extend FileAlreadyExistsException with Show::{output, to_string}

///|
pub impl @debug.Debug for FileAlreadyExistsException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "FileAlreadyExistsException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend FileAlreadyExistsException with @debug.Debug::{to_repr}

///|
pub(open) trait IsFileAlreadyExistsException {
  fn as_file_already_exists_exception(Self) -> FileAlreadyExistsException
}

///|
pub impl IsFileAlreadyExistsException for FileAlreadyExistsException with fn as_file_already_exists_exception(
  self,
) {
  self
}

///|
pub extend FileAlreadyExistsException with IsFileAlreadyExistsException::{
  as_file_already_exists_exception,
}

///|
pub impl @JavaIo.IsIOException for FileAlreadyExistsException with fn as_io_exception(
  self,
) {
  @JavaIo.IOException::from_jobject(self.0)
}

///|
pub extend FileAlreadyExistsException with @JavaIo.IsIOException::{
  as_io_exception,
}

///|
pub impl @JavaIo.IsSerializable for FileAlreadyExistsException with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend FileAlreadyExistsException with @JavaIo.IsSerializable::{
  as_serializable,
}

///|
pub impl @JavaLang.IsException for FileAlreadyExistsException with fn as_exception(
  self,
) {
  @JavaLang.Exception::from_jobject(self.0)
}

///|
pub extend FileAlreadyExistsException with @JavaLang.IsException::{as_exception}

///|
pub impl @JavaLang.IsObject for FileAlreadyExistsException with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend FileAlreadyExistsException with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsThrowable for FileAlreadyExistsException with fn as_throwable(
  self,
) {
  @JavaLang.Throwable::from_jobject(self.0)
}

///|
pub extend FileAlreadyExistsException with @JavaLang.IsThrowable::{as_throwable}

///|
pub impl IsFileSystemException for FileAlreadyExistsException with fn as_file_system_exception(
  self,
) {
  FileSystemException::from_jobject(self.0)
}

///|
pub extend FileAlreadyExistsException with IsFileSystemException::{
  as_file_system_exception,
}

///|
let m_file_already_exists_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/FileAlreadyExistsException", b"<init>", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/FileAlreadyExistsException#FileAlreadyExistsException(java.lang.String)>
pub fn FileAlreadyExistsException::new(
  file : String,
) -> FileAlreadyExistsException {
  let args = m_file_already_exists_exception__new.borrow_args(1)
  args.set_string(0, file)
  let made = m_file_already_exists_exception__new.invoke_new(args)
  args.drop_locals()
  m_file_already_exists_exception__new.release_args()
  match made {
    Some(obj) => FileAlreadyExistsException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      FileAlreadyExistsException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_file_already_exists_exception__new_string_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/FileAlreadyExistsException", b"<init>", b"(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/FileAlreadyExistsException#FileAlreadyExistsException(java.lang.String,%20java.lang.String,%20java.lang.String)>
pub fn FileAlreadyExistsException::new_string_string(
  file : String,
  other : String,
  reason : String,
) -> FileAlreadyExistsException {
  let args = m_file_already_exists_exception__new_string_string.borrow_args(3)
  args.set_string(0, file)
  args.set_string(1, other)
  args.set_string(2, reason)
  let made = m_file_already_exists_exception__new_string_string.invoke_new(args)
  args.drop_locals()
  m_file_already_exists_exception__new_string_string.release_args()
  match made {
    Some(obj) => FileAlreadyExistsException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      FileAlreadyExistsException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] FileAlreadyExistsException::cast(
  obj : T,
) -> FileAlreadyExistsException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/FileSystemException#getFile()>
pub fn FileAlreadyExistsException::file(
  self : FileAlreadyExistsException,
) -> String? {
  self.as_file_system_exception().file()
}

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/FileSystemException#getOtherFile()>
pub fn FileAlreadyExistsException::other_file(
  self : FileAlreadyExistsException,
) -> String? {
  self.as_file_system_exception().other_file()
}

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/FileSystemException#getReason()>
pub fn FileAlreadyExistsException::reason(
  self : FileAlreadyExistsException,
) -> String? {
  self.as_file_system_exception().reason()
}

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/FileSystemException#getMessage()>
pub fn FileAlreadyExistsException::message(
  self : FileAlreadyExistsException,
) -> String? {
  self.as_file_system_exception().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn FileAlreadyExistsException::localized_message(
  self : FileAlreadyExistsException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn FileAlreadyExistsException::cause(
  self : FileAlreadyExistsException,
) -> @JavaLang.Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] FileAlreadyExistsException::init_cause(
  self : FileAlreadyExistsException,
  cause : T?,
) -> @JavaLang.Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn FileAlreadyExistsException::to_string_(
  self : FileAlreadyExistsException,
) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn FileAlreadyExistsException::print_stack_trace(
  self : FileAlreadyExistsException,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn FileAlreadyExistsException::fill_in_stack_trace(
  self : FileAlreadyExistsException,
) -> @JavaLang.Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn FileAlreadyExistsException::stack_trace(
  self : FileAlreadyExistsException,
) -> @JniRuntime.JObjectArray[@JavaLang.StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn FileAlreadyExistsException::set_stack_trace(
  self : FileAlreadyExistsException,
  stack_trace : @JniRuntime.JObjectArray[@JavaLang.StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] FileAlreadyExistsException::add_suppressed(
  self : FileAlreadyExistsException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn FileAlreadyExistsException::suppressed(
  self : FileAlreadyExistsException,
) -> @JniRuntime.JObjectArray[@JavaLang.Throwable] {
  self.as_throwable().suppressed()
}
