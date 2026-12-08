///|
/// Docs: <https://developer.android.com/reference/java/nio/file/AccessDeniedException>
/// java: java.nio.file.AccessDeniedException
pub struct AccessDeniedException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AccessDeniedException with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AccessDeniedException with fn from_jobject(
  obj,
) {
  AccessDeniedException(obj)
}

///|
pub impl @JniRuntime.JavaObject for AccessDeniedException with fn static_class_name() {
  Some(b"java/nio/file/AccessDeniedException")
}

///|
pub impl Eq for AccessDeniedException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AccessDeniedException with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AccessDeniedException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AccessDeniedException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AccessDeniedException with Eq::{equal, not_equal}

///|
pub extend AccessDeniedException with Hash::{hash_combine, hash}

///|
pub extend AccessDeniedException with Show::{output, to_string}

///|
pub impl @debug.Debug for AccessDeniedException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "AccessDeniedException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AccessDeniedException with @debug.Debug::{to_repr}

///|
pub(open) trait IsAccessDeniedException {
  fn as_access_denied_exception(Self) -> AccessDeniedException
}

///|
pub impl IsAccessDeniedException for AccessDeniedException with fn as_access_denied_exception(
  self,
) {
  self
}

///|
pub extend AccessDeniedException with IsAccessDeniedException::{
  as_access_denied_exception,
}

///|
pub impl @JavaIo.IsIOException for AccessDeniedException with fn as_io_exception(
  self,
) {
  @JavaIo.IOException::from_jobject(self.0)
}

///|
pub extend AccessDeniedException with @JavaIo.IsIOException::{as_io_exception}

///|
pub impl @JavaIo.IsSerializable for AccessDeniedException with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend AccessDeniedException with @JavaIo.IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsException for AccessDeniedException with fn as_exception(
  self,
) {
  @JavaLang.Exception::from_jobject(self.0)
}

///|
pub extend AccessDeniedException with @JavaLang.IsException::{as_exception}

///|
pub impl @JavaLang.IsObject for AccessDeniedException with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AccessDeniedException with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsThrowable for AccessDeniedException with fn as_throwable(
  self,
) {
  @JavaLang.Throwable::from_jobject(self.0)
}

///|
pub extend AccessDeniedException with @JavaLang.IsThrowable::{as_throwable}

///|
pub impl IsFileSystemException for AccessDeniedException with fn as_file_system_exception(
  self,
) {
  FileSystemException::from_jobject(self.0)
}

///|
pub extend AccessDeniedException with IsFileSystemException::{
  as_file_system_exception,
}

///|
let m_access_denied_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/AccessDeniedException", b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/AccessDeniedException#AccessDeniedException(java.lang.String)>
pub fn AccessDeniedException::new(file : String) -> AccessDeniedException {
  let args = m_access_denied_exception__new.borrow_args(1)
  args.set_string(0, file)
  let made = m_access_denied_exception__new.invoke_new(args)
  args.drop_locals()
  m_access_denied_exception__new.release_args()
  match made {
    Some(obj) => AccessDeniedException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AccessDeniedException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_access_denied_exception__new_string_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/AccessDeniedException", b"<init>", b"(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/AccessDeniedException#AccessDeniedException(java.lang.String,%20java.lang.String,%20java.lang.String)>
pub fn AccessDeniedException::new_string_string(
  file : String,
  other : String,
  reason : String,
) -> AccessDeniedException {
  let args = m_access_denied_exception__new_string_string.borrow_args(3)
  args.set_string(0, file)
  args.set_string(1, other)
  args.set_string(2, reason)
  let made = m_access_denied_exception__new_string_string.invoke_new(args)
  args.drop_locals()
  m_access_denied_exception__new_string_string.release_args()
  match made {
    Some(obj) => AccessDeniedException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AccessDeniedException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] AccessDeniedException::cast(
  obj : T,
) -> AccessDeniedException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/FileSystemException#getFile()>
pub fn AccessDeniedException::file(self : AccessDeniedException) -> String? {
  self.as_file_system_exception().file()
}

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/FileSystemException#getOtherFile()>
pub fn AccessDeniedException::other_file(
  self : AccessDeniedException,
) -> String? {
  self.as_file_system_exception().other_file()
}

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/FileSystemException#getReason()>
pub fn AccessDeniedException::reason(self : AccessDeniedException) -> String? {
  self.as_file_system_exception().reason()
}

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/FileSystemException#getMessage()>
pub fn AccessDeniedException::message(self : AccessDeniedException) -> String? {
  self.as_file_system_exception().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn AccessDeniedException::localized_message(
  self : AccessDeniedException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn AccessDeniedException::cause(
  self : AccessDeniedException,
) -> @JavaLang.Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] AccessDeniedException::init_cause(
  self : AccessDeniedException,
  cause : T?,
) -> @JavaLang.Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn AccessDeniedException::to_string_(
  self : AccessDeniedException,
) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn AccessDeniedException::print_stack_trace(
  self : AccessDeniedException,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn AccessDeniedException::fill_in_stack_trace(
  self : AccessDeniedException,
) -> @JavaLang.Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn AccessDeniedException::stack_trace(
  self : AccessDeniedException,
) -> @JniRuntime.JObjectArray[@JavaLang.StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn AccessDeniedException::set_stack_trace(
  self : AccessDeniedException,
  stack_trace : @JniRuntime.JObjectArray[@JavaLang.StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] AccessDeniedException::add_suppressed(
  self : AccessDeniedException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn AccessDeniedException::suppressed(
  self : AccessDeniedException,
) -> @JniRuntime.JObjectArray[@JavaLang.Throwable] {
  self.as_throwable().suppressed()
}
