///|
/// Docs: <https://developer.android.com/reference/java/nio/file/DirectoryNotEmptyException>
/// java: java.nio.file.DirectoryNotEmptyException
pub struct DirectoryNotEmptyException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DirectoryNotEmptyException with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DirectoryNotEmptyException with fn from_jobject(
  obj,
) {
  DirectoryNotEmptyException(obj)
}

///|
pub impl @JniRuntime.JavaObject for DirectoryNotEmptyException with fn static_class_name() {
  Some(b"java/nio/file/DirectoryNotEmptyException")
}

///|
pub impl Eq for DirectoryNotEmptyException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DirectoryNotEmptyException with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DirectoryNotEmptyException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DirectoryNotEmptyException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DirectoryNotEmptyException with Eq::{equal, not_equal}

///|
pub extend DirectoryNotEmptyException with Hash::{hash_combine, hash}

///|
pub extend DirectoryNotEmptyException with Show::{output, to_string}

///|
pub impl @debug.Debug for DirectoryNotEmptyException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DirectoryNotEmptyException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DirectoryNotEmptyException with @debug.Debug::{to_repr}

///|
pub(open) trait IsDirectoryNotEmptyException {
  fn as_directory_not_empty_exception(Self) -> DirectoryNotEmptyException
}

///|
pub impl IsDirectoryNotEmptyException for DirectoryNotEmptyException with fn as_directory_not_empty_exception(
  self,
) {
  self
}

///|
pub extend DirectoryNotEmptyException with IsDirectoryNotEmptyException::{
  as_directory_not_empty_exception,
}

///|
pub impl @JavaIo.IsIOException for DirectoryNotEmptyException with fn as_io_exception(
  self,
) {
  @JavaIo.IOException::from_jobject(self.0)
}

///|
pub extend DirectoryNotEmptyException with @JavaIo.IsIOException::{
  as_io_exception,
}

///|
pub impl @JavaIo.IsSerializable for DirectoryNotEmptyException with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend DirectoryNotEmptyException with @JavaIo.IsSerializable::{
  as_serializable,
}

///|
pub impl @JavaLang.IsException for DirectoryNotEmptyException with fn as_exception(
  self,
) {
  @JavaLang.Exception::from_jobject(self.0)
}

///|
pub extend DirectoryNotEmptyException with @JavaLang.IsException::{as_exception}

///|
pub impl @JavaLang.IsObject for DirectoryNotEmptyException with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DirectoryNotEmptyException with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsThrowable for DirectoryNotEmptyException with fn as_throwable(
  self,
) {
  @JavaLang.Throwable::from_jobject(self.0)
}

///|
pub extend DirectoryNotEmptyException with @JavaLang.IsThrowable::{as_throwable}

///|
pub impl IsFileSystemException for DirectoryNotEmptyException with fn as_file_system_exception(
  self,
) {
  FileSystemException::from_jobject(self.0)
}

///|
pub extend DirectoryNotEmptyException with IsFileSystemException::{
  as_file_system_exception,
}

///|
let m_directory_not_empty_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/DirectoryNotEmptyException", b"<init>", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/DirectoryNotEmptyException#DirectoryNotEmptyException(java.lang.String)>
pub fn DirectoryNotEmptyException::new(
  dir : String,
) -> DirectoryNotEmptyException {
  let args = m_directory_not_empty_exception__new.borrow_args(1)
  args.set_string(0, dir)
  let made = m_directory_not_empty_exception__new.invoke_new(args)
  args.drop_locals()
  m_directory_not_empty_exception__new.release_args()
  match made {
    Some(obj) => DirectoryNotEmptyException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      DirectoryNotEmptyException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] DirectoryNotEmptyException::cast(
  obj : T,
) -> DirectoryNotEmptyException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/FileSystemException#getFile()>
pub fn DirectoryNotEmptyException::file(
  self : DirectoryNotEmptyException,
) -> String? {
  self.as_file_system_exception().file()
}

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/FileSystemException#getOtherFile()>
pub fn DirectoryNotEmptyException::other_file(
  self : DirectoryNotEmptyException,
) -> String? {
  self.as_file_system_exception().other_file()
}

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/FileSystemException#getReason()>
pub fn DirectoryNotEmptyException::reason(
  self : DirectoryNotEmptyException,
) -> String? {
  self.as_file_system_exception().reason()
}

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/FileSystemException#getMessage()>
pub fn DirectoryNotEmptyException::message(
  self : DirectoryNotEmptyException,
) -> String? {
  self.as_file_system_exception().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn DirectoryNotEmptyException::localized_message(
  self : DirectoryNotEmptyException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn DirectoryNotEmptyException::cause(
  self : DirectoryNotEmptyException,
) -> @JavaLang.Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] DirectoryNotEmptyException::init_cause(
  self : DirectoryNotEmptyException,
  cause : T?,
) -> @JavaLang.Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn DirectoryNotEmptyException::to_string_(
  self : DirectoryNotEmptyException,
) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn DirectoryNotEmptyException::print_stack_trace(
  self : DirectoryNotEmptyException,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn DirectoryNotEmptyException::fill_in_stack_trace(
  self : DirectoryNotEmptyException,
) -> @JavaLang.Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn DirectoryNotEmptyException::stack_trace(
  self : DirectoryNotEmptyException,
) -> @JniRuntime.JObjectArray[@JavaLang.StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn DirectoryNotEmptyException::set_stack_trace(
  self : DirectoryNotEmptyException,
  stack_trace : @JniRuntime.JObjectArray[@JavaLang.StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] DirectoryNotEmptyException::add_suppressed(
  self : DirectoryNotEmptyException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn DirectoryNotEmptyException::suppressed(
  self : DirectoryNotEmptyException,
) -> @JniRuntime.JObjectArray[@JavaLang.Throwable] {
  self.as_throwable().suppressed()
}
