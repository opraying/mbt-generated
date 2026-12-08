///|
/// Docs: <https://developer.android.com/reference/java/nio/file/NoSuchFileException>
/// java: java.nio.file.NoSuchFileException
pub struct NoSuchFileException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for NoSuchFileException with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for NoSuchFileException with fn from_jobject(
  obj,
) {
  NoSuchFileException(obj)
}

///|
pub impl @JniRuntime.JavaObject for NoSuchFileException with fn static_class_name() {
  Some(b"java/nio/file/NoSuchFileException")
}

///|
pub impl Eq for NoSuchFileException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for NoSuchFileException with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for NoSuchFileException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend NoSuchFileException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend NoSuchFileException with Eq::{equal, not_equal}

///|
pub extend NoSuchFileException with Hash::{hash_combine, hash}

///|
pub extend NoSuchFileException with Show::{output, to_string}

///|
pub impl @debug.Debug for NoSuchFileException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "NoSuchFileException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend NoSuchFileException with @debug.Debug::{to_repr}

///|
pub(open) trait IsNoSuchFileException {
  fn as_no_such_file_exception(Self) -> NoSuchFileException
}

///|
pub impl IsNoSuchFileException for NoSuchFileException with fn as_no_such_file_exception(
  self,
) {
  self
}

///|
pub extend NoSuchFileException with IsNoSuchFileException::{
  as_no_such_file_exception,
}

///|
pub impl @JavaIo.IsIOException for NoSuchFileException with fn as_io_exception(
  self,
) {
  @JavaIo.IOException::from_jobject(self.0)
}

///|
pub extend NoSuchFileException with @JavaIo.IsIOException::{as_io_exception}

///|
pub impl @JavaIo.IsSerializable for NoSuchFileException with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend NoSuchFileException with @JavaIo.IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsException for NoSuchFileException with fn as_exception(
  self,
) {
  @JavaLang.Exception::from_jobject(self.0)
}

///|
pub extend NoSuchFileException with @JavaLang.IsException::{as_exception}

///|
pub impl @JavaLang.IsObject for NoSuchFileException with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend NoSuchFileException with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsThrowable for NoSuchFileException with fn as_throwable(
  self,
) {
  @JavaLang.Throwable::from_jobject(self.0)
}

///|
pub extend NoSuchFileException with @JavaLang.IsThrowable::{as_throwable}

///|
pub impl IsFileSystemException for NoSuchFileException with fn as_file_system_exception(
  self,
) {
  FileSystemException::from_jobject(self.0)
}

///|
pub extend NoSuchFileException with IsFileSystemException::{
  as_file_system_exception,
}

///|
let m_no_such_file_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/NoSuchFileException", b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/NoSuchFileException#NoSuchFileException(java.lang.String)>
pub fn NoSuchFileException::new(file : String) -> NoSuchFileException {
  let args = m_no_such_file_exception__new.borrow_args(1)
  args.set_string(0, file)
  let made = m_no_such_file_exception__new.invoke_new(args)
  args.drop_locals()
  m_no_such_file_exception__new.release_args()
  match made {
    Some(obj) => NoSuchFileException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      NoSuchFileException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_no_such_file_exception__new_string_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/NoSuchFileException", b"<init>", b"(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/NoSuchFileException#NoSuchFileException(java.lang.String,%20java.lang.String,%20java.lang.String)>
pub fn NoSuchFileException::new_string_string(
  file : String,
  other : String,
  reason : String,
) -> NoSuchFileException {
  let args = m_no_such_file_exception__new_string_string.borrow_args(3)
  args.set_string(0, file)
  args.set_string(1, other)
  args.set_string(2, reason)
  let made = m_no_such_file_exception__new_string_string.invoke_new(args)
  args.drop_locals()
  m_no_such_file_exception__new_string_string.release_args()
  match made {
    Some(obj) => NoSuchFileException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      NoSuchFileException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] NoSuchFileException::cast(
  obj : T,
) -> NoSuchFileException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/FileSystemException#getFile()>
pub fn NoSuchFileException::file(self : NoSuchFileException) -> String? {
  self.as_file_system_exception().file()
}

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/FileSystemException#getOtherFile()>
pub fn NoSuchFileException::other_file(self : NoSuchFileException) -> String? {
  self.as_file_system_exception().other_file()
}

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/FileSystemException#getReason()>
pub fn NoSuchFileException::reason(self : NoSuchFileException) -> String? {
  self.as_file_system_exception().reason()
}

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/FileSystemException#getMessage()>
pub fn NoSuchFileException::message(self : NoSuchFileException) -> String? {
  self.as_file_system_exception().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn NoSuchFileException::localized_message(
  self : NoSuchFileException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn NoSuchFileException::cause(
  self : NoSuchFileException,
) -> @JavaLang.Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] NoSuchFileException::init_cause(
  self : NoSuchFileException,
  cause : T?,
) -> @JavaLang.Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn NoSuchFileException::to_string_(self : NoSuchFileException) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn NoSuchFileException::print_stack_trace(
  self : NoSuchFileException,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn NoSuchFileException::fill_in_stack_trace(
  self : NoSuchFileException,
) -> @JavaLang.Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn NoSuchFileException::stack_trace(
  self : NoSuchFileException,
) -> @JniRuntime.JObjectArray[@JavaLang.StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn NoSuchFileException::set_stack_trace(
  self : NoSuchFileException,
  stack_trace : @JniRuntime.JObjectArray[@JavaLang.StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] NoSuchFileException::add_suppressed(
  self : NoSuchFileException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn NoSuchFileException::suppressed(
  self : NoSuchFileException,
) -> @JniRuntime.JObjectArray[@JavaLang.Throwable] {
  self.as_throwable().suppressed()
}
