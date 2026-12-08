///|
/// Docs: <https://developer.android.com/reference/java/nio/file/NotDirectoryException>
/// java: java.nio.file.NotDirectoryException
pub struct NotDirectoryException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for NotDirectoryException with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for NotDirectoryException with fn from_jobject(
  obj,
) {
  NotDirectoryException(obj)
}

///|
pub impl @JniRuntime.JavaObject for NotDirectoryException with fn static_class_name() {
  Some(b"java/nio/file/NotDirectoryException")
}

///|
pub impl Eq for NotDirectoryException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for NotDirectoryException with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for NotDirectoryException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend NotDirectoryException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend NotDirectoryException with Eq::{equal, not_equal}

///|
pub extend NotDirectoryException with Hash::{hash_combine, hash}

///|
pub extend NotDirectoryException with Show::{output, to_string}

///|
pub impl @debug.Debug for NotDirectoryException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "NotDirectoryException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend NotDirectoryException with @debug.Debug::{to_repr}

///|
pub(open) trait IsNotDirectoryException {
  fn as_not_directory_exception(Self) -> NotDirectoryException
}

///|
pub impl IsNotDirectoryException for NotDirectoryException with fn as_not_directory_exception(
  self,
) {
  self
}

///|
pub extend NotDirectoryException with IsNotDirectoryException::{
  as_not_directory_exception,
}

///|
pub impl @JavaIo.IsIOException for NotDirectoryException with fn as_io_exception(
  self,
) {
  @JavaIo.IOException::from_jobject(self.0)
}

///|
pub extend NotDirectoryException with @JavaIo.IsIOException::{as_io_exception}

///|
pub impl @JavaIo.IsSerializable for NotDirectoryException with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend NotDirectoryException with @JavaIo.IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsException for NotDirectoryException with fn as_exception(
  self,
) {
  @JavaLang.Exception::from_jobject(self.0)
}

///|
pub extend NotDirectoryException with @JavaLang.IsException::{as_exception}

///|
pub impl @JavaLang.IsObject for NotDirectoryException with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend NotDirectoryException with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsThrowable for NotDirectoryException with fn as_throwable(
  self,
) {
  @JavaLang.Throwable::from_jobject(self.0)
}

///|
pub extend NotDirectoryException with @JavaLang.IsThrowable::{as_throwable}

///|
pub impl IsFileSystemException for NotDirectoryException with fn as_file_system_exception(
  self,
) {
  FileSystemException::from_jobject(self.0)
}

///|
pub extend NotDirectoryException with IsFileSystemException::{
  as_file_system_exception,
}

///|
let m_not_directory_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/NotDirectoryException", b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/NotDirectoryException#NotDirectoryException(java.lang.String)>
pub fn NotDirectoryException::new(file : String) -> NotDirectoryException {
  let args = m_not_directory_exception__new.borrow_args(1)
  args.set_string(0, file)
  let made = m_not_directory_exception__new.invoke_new(args)
  args.drop_locals()
  m_not_directory_exception__new.release_args()
  match made {
    Some(obj) => NotDirectoryException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      NotDirectoryException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] NotDirectoryException::cast(
  obj : T,
) -> NotDirectoryException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/FileSystemException#getFile()>
pub fn NotDirectoryException::file(self : NotDirectoryException) -> String? {
  self.as_file_system_exception().file()
}

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/FileSystemException#getOtherFile()>
pub fn NotDirectoryException::other_file(
  self : NotDirectoryException,
) -> String? {
  self.as_file_system_exception().other_file()
}

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/FileSystemException#getReason()>
pub fn NotDirectoryException::reason(self : NotDirectoryException) -> String? {
  self.as_file_system_exception().reason()
}

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/FileSystemException#getMessage()>
pub fn NotDirectoryException::message(self : NotDirectoryException) -> String? {
  self.as_file_system_exception().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn NotDirectoryException::localized_message(
  self : NotDirectoryException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn NotDirectoryException::cause(
  self : NotDirectoryException,
) -> @JavaLang.Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] NotDirectoryException::init_cause(
  self : NotDirectoryException,
  cause : T?,
) -> @JavaLang.Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn NotDirectoryException::to_string_(
  self : NotDirectoryException,
) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn NotDirectoryException::print_stack_trace(
  self : NotDirectoryException,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn NotDirectoryException::fill_in_stack_trace(
  self : NotDirectoryException,
) -> @JavaLang.Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn NotDirectoryException::stack_trace(
  self : NotDirectoryException,
) -> @JniRuntime.JObjectArray[@JavaLang.StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn NotDirectoryException::set_stack_trace(
  self : NotDirectoryException,
  stack_trace : @JniRuntime.JObjectArray[@JavaLang.StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] NotDirectoryException::add_suppressed(
  self : NotDirectoryException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn NotDirectoryException::suppressed(
  self : NotDirectoryException,
) -> @JniRuntime.JObjectArray[@JavaLang.Throwable] {
  self.as_throwable().suppressed()
}
