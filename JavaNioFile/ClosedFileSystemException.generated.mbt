///|
/// Docs: <https://developer.android.com/reference/java/nio/file/ClosedFileSystemException>
/// java: java.nio.file.ClosedFileSystemException
pub struct ClosedFileSystemException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ClosedFileSystemException with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ClosedFileSystemException with fn from_jobject(
  obj,
) {
  ClosedFileSystemException(obj)
}

///|
pub impl @JniRuntime.JavaObject for ClosedFileSystemException with fn static_class_name() {
  Some(b"java/nio/file/ClosedFileSystemException")
}

///|
pub impl Eq for ClosedFileSystemException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ClosedFileSystemException with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ClosedFileSystemException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ClosedFileSystemException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ClosedFileSystemException with Eq::{equal, not_equal}

///|
pub extend ClosedFileSystemException with Hash::{hash_combine, hash}

///|
pub extend ClosedFileSystemException with Show::{output, to_string}

///|
pub impl @debug.Debug for ClosedFileSystemException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ClosedFileSystemException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ClosedFileSystemException with @debug.Debug::{to_repr}

///|
pub(open) trait IsClosedFileSystemException {
  fn as_closed_file_system_exception(Self) -> ClosedFileSystemException
}

///|
pub impl IsClosedFileSystemException for ClosedFileSystemException with fn as_closed_file_system_exception(
  self,
) {
  self
}

///|
pub extend ClosedFileSystemException with IsClosedFileSystemException::{
  as_closed_file_system_exception,
}

///|
pub impl @JavaIo.IsSerializable for ClosedFileSystemException with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend ClosedFileSystemException with @JavaIo.IsSerializable::{
  as_serializable,
}

///|
pub impl @JavaLang.IsException for ClosedFileSystemException with fn as_exception(
  self,
) {
  @JavaLang.Exception::from_jobject(self.0)
}

///|
pub extend ClosedFileSystemException with @JavaLang.IsException::{as_exception}

///|
pub impl @JavaLang.IsIllegalStateException for ClosedFileSystemException with fn as_illegal_state_exception(
  self,
) {
  @JavaLang.IllegalStateException::from_jobject(self.0)
}

///|
pub extend ClosedFileSystemException with @JavaLang.IsIllegalStateException::{
  as_illegal_state_exception,
}

///|
pub impl @JavaLang.IsObject for ClosedFileSystemException with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ClosedFileSystemException with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsRuntimeException for ClosedFileSystemException with fn as_runtime_exception(
  self,
) {
  @JavaLang.RuntimeException::from_jobject(self.0)
}

///|
pub extend ClosedFileSystemException with @JavaLang.IsRuntimeException::{
  as_runtime_exception,
}

///|
pub impl @JavaLang.IsThrowable for ClosedFileSystemException with fn as_throwable(
  self,
) {
  @JavaLang.Throwable::from_jobject(self.0)
}

///|
pub extend ClosedFileSystemException with @JavaLang.IsThrowable::{as_throwable}

///|
let m_closed_file_system_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/ClosedFileSystemException", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/ClosedFileSystemException#ClosedFileSystemException()>
pub fn ClosedFileSystemException::new() -> ClosedFileSystemException {
  let made = m_closed_file_system_exception__new.invoke_new_0()
  match made {
    Some(obj) => ClosedFileSystemException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ClosedFileSystemException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ClosedFileSystemException::cast(
  obj : T,
) -> ClosedFileSystemException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn ClosedFileSystemException::message(
  self : ClosedFileSystemException,
) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn ClosedFileSystemException::localized_message(
  self : ClosedFileSystemException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn ClosedFileSystemException::cause(
  self : ClosedFileSystemException,
) -> @JavaLang.Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] ClosedFileSystemException::init_cause(
  self : ClosedFileSystemException,
  cause : T?,
) -> @JavaLang.Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn ClosedFileSystemException::to_string_(
  self : ClosedFileSystemException,
) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn ClosedFileSystemException::print_stack_trace(
  self : ClosedFileSystemException,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn ClosedFileSystemException::fill_in_stack_trace(
  self : ClosedFileSystemException,
) -> @JavaLang.Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn ClosedFileSystemException::stack_trace(
  self : ClosedFileSystemException,
) -> @JniRuntime.JObjectArray[@JavaLang.StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn ClosedFileSystemException::set_stack_trace(
  self : ClosedFileSystemException,
  stack_trace : @JniRuntime.JObjectArray[@JavaLang.StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] ClosedFileSystemException::add_suppressed(
  self : ClosedFileSystemException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn ClosedFileSystemException::suppressed(
  self : ClosedFileSystemException,
) -> @JniRuntime.JObjectArray[@JavaLang.Throwable] {
  self.as_throwable().suppressed()
}
