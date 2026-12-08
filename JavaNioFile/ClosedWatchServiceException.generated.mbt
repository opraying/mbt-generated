///|
/// Docs: <https://developer.android.com/reference/java/nio/file/ClosedWatchServiceException>
/// java: java.nio.file.ClosedWatchServiceException
pub struct ClosedWatchServiceException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ClosedWatchServiceException with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ClosedWatchServiceException with fn from_jobject(
  obj,
) {
  ClosedWatchServiceException(obj)
}

///|
pub impl @JniRuntime.JavaObject for ClosedWatchServiceException with fn static_class_name() {
  Some(b"java/nio/file/ClosedWatchServiceException")
}

///|
pub impl Eq for ClosedWatchServiceException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ClosedWatchServiceException with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ClosedWatchServiceException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ClosedWatchServiceException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ClosedWatchServiceException with Eq::{equal, not_equal}

///|
pub extend ClosedWatchServiceException with Hash::{hash_combine, hash}

///|
pub extend ClosedWatchServiceException with Show::{output, to_string}

///|
pub impl @debug.Debug for ClosedWatchServiceException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ClosedWatchServiceException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ClosedWatchServiceException with @debug.Debug::{to_repr}

///|
pub(open) trait IsClosedWatchServiceException {
  fn as_closed_watch_service_exception(Self) -> ClosedWatchServiceException
}

///|
pub impl IsClosedWatchServiceException for ClosedWatchServiceException with fn as_closed_watch_service_exception(
  self,
) {
  self
}

///|
pub extend ClosedWatchServiceException with IsClosedWatchServiceException::{
  as_closed_watch_service_exception,
}

///|
pub impl @JavaIo.IsSerializable for ClosedWatchServiceException with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend ClosedWatchServiceException with @JavaIo.IsSerializable::{
  as_serializable,
}

///|
pub impl @JavaLang.IsException for ClosedWatchServiceException with fn as_exception(
  self,
) {
  @JavaLang.Exception::from_jobject(self.0)
}

///|
pub extend ClosedWatchServiceException with @JavaLang.IsException::{
  as_exception,
}

///|
pub impl @JavaLang.IsIllegalStateException for ClosedWatchServiceException with fn as_illegal_state_exception(
  self,
) {
  @JavaLang.IllegalStateException::from_jobject(self.0)
}

///|
pub extend ClosedWatchServiceException with @JavaLang.IsIllegalStateException::{
  as_illegal_state_exception,
}

///|
pub impl @JavaLang.IsObject for ClosedWatchServiceException with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ClosedWatchServiceException with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsRuntimeException for ClosedWatchServiceException with fn as_runtime_exception(
  self,
) {
  @JavaLang.RuntimeException::from_jobject(self.0)
}

///|
pub extend ClosedWatchServiceException with @JavaLang.IsRuntimeException::{
  as_runtime_exception,
}

///|
pub impl @JavaLang.IsThrowable for ClosedWatchServiceException with fn as_throwable(
  self,
) {
  @JavaLang.Throwable::from_jobject(self.0)
}

///|
pub extend ClosedWatchServiceException with @JavaLang.IsThrowable::{
  as_throwable,
}

///|
let m_closed_watch_service_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/ClosedWatchServiceException", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/ClosedWatchServiceException#ClosedWatchServiceException()>
pub fn ClosedWatchServiceException::new() -> ClosedWatchServiceException {
  let made = m_closed_watch_service_exception__new.invoke_new_0()
  match made {
    Some(obj) => ClosedWatchServiceException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ClosedWatchServiceException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ClosedWatchServiceException::cast(
  obj : T,
) -> ClosedWatchServiceException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn ClosedWatchServiceException::message(
  self : ClosedWatchServiceException,
) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn ClosedWatchServiceException::localized_message(
  self : ClosedWatchServiceException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn ClosedWatchServiceException::cause(
  self : ClosedWatchServiceException,
) -> @JavaLang.Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] ClosedWatchServiceException::init_cause(
  self : ClosedWatchServiceException,
  cause : T?,
) -> @JavaLang.Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn ClosedWatchServiceException::to_string_(
  self : ClosedWatchServiceException,
) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn ClosedWatchServiceException::print_stack_trace(
  self : ClosedWatchServiceException,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn ClosedWatchServiceException::fill_in_stack_trace(
  self : ClosedWatchServiceException,
) -> @JavaLang.Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn ClosedWatchServiceException::stack_trace(
  self : ClosedWatchServiceException,
) -> @JniRuntime.JObjectArray[@JavaLang.StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn ClosedWatchServiceException::set_stack_trace(
  self : ClosedWatchServiceException,
  stack_trace : @JniRuntime.JObjectArray[@JavaLang.StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] ClosedWatchServiceException::add_suppressed(
  self : ClosedWatchServiceException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn ClosedWatchServiceException::suppressed(
  self : ClosedWatchServiceException,
) -> @JniRuntime.JObjectArray[@JavaLang.Throwable] {
  self.as_throwable().suppressed()
}
