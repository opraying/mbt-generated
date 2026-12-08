///|
/// Docs: <https://developer.android.com/reference/java/nio/file/ReadOnlyFileSystemException>
/// java: java.nio.file.ReadOnlyFileSystemException
pub struct ReadOnlyFileSystemException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ReadOnlyFileSystemException with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ReadOnlyFileSystemException with fn from_jobject(
  obj,
) {
  ReadOnlyFileSystemException(obj)
}

///|
pub impl @JniRuntime.JavaObject for ReadOnlyFileSystemException with fn static_class_name() {
  Some(b"java/nio/file/ReadOnlyFileSystemException")
}

///|
pub impl Eq for ReadOnlyFileSystemException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ReadOnlyFileSystemException with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ReadOnlyFileSystemException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ReadOnlyFileSystemException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ReadOnlyFileSystemException with Eq::{equal, not_equal}

///|
pub extend ReadOnlyFileSystemException with Hash::{hash_combine, hash}

///|
pub extend ReadOnlyFileSystemException with Show::{output, to_string}

///|
pub impl @debug.Debug for ReadOnlyFileSystemException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ReadOnlyFileSystemException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ReadOnlyFileSystemException with @debug.Debug::{to_repr}

///|
pub(open) trait IsReadOnlyFileSystemException {
  fn as_read_only_file_system_exception(Self) -> ReadOnlyFileSystemException
}

///|
pub impl IsReadOnlyFileSystemException for ReadOnlyFileSystemException with fn as_read_only_file_system_exception(
  self,
) {
  self
}

///|
pub extend ReadOnlyFileSystemException with IsReadOnlyFileSystemException::{
  as_read_only_file_system_exception,
}

///|
pub impl @JavaIo.IsSerializable for ReadOnlyFileSystemException with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend ReadOnlyFileSystemException with @JavaIo.IsSerializable::{
  as_serializable,
}

///|
pub impl @JavaLang.IsException for ReadOnlyFileSystemException with fn as_exception(
  self,
) {
  @JavaLang.Exception::from_jobject(self.0)
}

///|
pub extend ReadOnlyFileSystemException with @JavaLang.IsException::{
  as_exception,
}

///|
pub impl @JavaLang.IsObject for ReadOnlyFileSystemException with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ReadOnlyFileSystemException with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsRuntimeException for ReadOnlyFileSystemException with fn as_runtime_exception(
  self,
) {
  @JavaLang.RuntimeException::from_jobject(self.0)
}

///|
pub extend ReadOnlyFileSystemException with @JavaLang.IsRuntimeException::{
  as_runtime_exception,
}

///|
pub impl @JavaLang.IsThrowable for ReadOnlyFileSystemException with fn as_throwable(
  self,
) {
  @JavaLang.Throwable::from_jobject(self.0)
}

///|
pub extend ReadOnlyFileSystemException with @JavaLang.IsThrowable::{
  as_throwable,
}

///|
pub impl @JavaLang.IsUnsupportedOperationException for ReadOnlyFileSystemException with fn as_unsupported_operation_exception(
  self,
) {
  @JavaLang.UnsupportedOperationException::from_jobject(self.0)
}

///|
pub extend ReadOnlyFileSystemException with @JavaLang.IsUnsupportedOperationException::{
  as_unsupported_operation_exception,
}

///|
let m_read_only_file_system_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/ReadOnlyFileSystemException", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/ReadOnlyFileSystemException#ReadOnlyFileSystemException()>
pub fn ReadOnlyFileSystemException::new() -> ReadOnlyFileSystemException {
  let made = m_read_only_file_system_exception__new.invoke_new_0()
  match made {
    Some(obj) => ReadOnlyFileSystemException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ReadOnlyFileSystemException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ReadOnlyFileSystemException::cast(
  obj : T,
) -> ReadOnlyFileSystemException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn ReadOnlyFileSystemException::message(
  self : ReadOnlyFileSystemException,
) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn ReadOnlyFileSystemException::localized_message(
  self : ReadOnlyFileSystemException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn ReadOnlyFileSystemException::cause(
  self : ReadOnlyFileSystemException,
) -> @JavaLang.Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] ReadOnlyFileSystemException::init_cause(
  self : ReadOnlyFileSystemException,
  cause : T?,
) -> @JavaLang.Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn ReadOnlyFileSystemException::to_string_(
  self : ReadOnlyFileSystemException,
) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn ReadOnlyFileSystemException::print_stack_trace(
  self : ReadOnlyFileSystemException,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn ReadOnlyFileSystemException::fill_in_stack_trace(
  self : ReadOnlyFileSystemException,
) -> @JavaLang.Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn ReadOnlyFileSystemException::stack_trace(
  self : ReadOnlyFileSystemException,
) -> @JniRuntime.JObjectArray[@JavaLang.StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn ReadOnlyFileSystemException::set_stack_trace(
  self : ReadOnlyFileSystemException,
  stack_trace : @JniRuntime.JObjectArray[@JavaLang.StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] ReadOnlyFileSystemException::add_suppressed(
  self : ReadOnlyFileSystemException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn ReadOnlyFileSystemException::suppressed(
  self : ReadOnlyFileSystemException,
) -> @JniRuntime.JObjectArray[@JavaLang.Throwable] {
  self.as_throwable().suppressed()
}
