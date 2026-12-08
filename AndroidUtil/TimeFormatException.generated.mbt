///|
/// Docs: <https://developer.android.com/reference/android/util/TimeFormatException>
/// java: android.util.TimeFormatException
pub struct TimeFormatException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TimeFormatException with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TimeFormatException with fn from_jobject(
  obj,
) {
  TimeFormatException(obj)
}

///|
pub impl @JniRuntime.JavaObject for TimeFormatException with fn static_class_name() {
  Some(b"android/util/TimeFormatException")
}

///|
pub impl Eq for TimeFormatException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TimeFormatException with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TimeFormatException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TimeFormatException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TimeFormatException with Eq::{equal, not_equal}

///|
pub extend TimeFormatException with Hash::{hash_combine, hash}

///|
pub extend TimeFormatException with Show::{output, to_string}

///|
pub impl @debug.Debug for TimeFormatException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "TimeFormatException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TimeFormatException with @debug.Debug::{to_repr}

///|
pub(open) trait IsTimeFormatException {
  fn as_time_format_exception(Self) -> TimeFormatException
}

///|
pub impl IsTimeFormatException for TimeFormatException with fn as_time_format_exception(
  self,
) {
  self
}

///|
pub extend TimeFormatException with IsTimeFormatException::{
  as_time_format_exception,
}

///|
pub impl @JavaIo.IsSerializable for TimeFormatException with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend TimeFormatException with @JavaIo.IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsException for TimeFormatException with fn as_exception(
  self,
) {
  @JavaLang.Exception::from_jobject(self.0)
}

///|
pub extend TimeFormatException with @JavaLang.IsException::{as_exception}

///|
pub impl @JavaLang.IsObject for TimeFormatException with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TimeFormatException with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsRuntimeException for TimeFormatException with fn as_runtime_exception(
  self,
) {
  @JavaLang.RuntimeException::from_jobject(self.0)
}

///|
pub extend TimeFormatException with @JavaLang.IsRuntimeException::{
  as_runtime_exception,
}

///|
pub impl @JavaLang.IsThrowable for TimeFormatException with fn as_throwable(
  self,
) {
  @JavaLang.Throwable::from_jobject(self.0)
}

///|
pub extend TimeFormatException with @JavaLang.IsThrowable::{as_throwable}

///|
pub fn[T : @JniRuntime.JavaObject] TimeFormatException::cast(
  obj : T,
) -> TimeFormatException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn TimeFormatException::message(self : TimeFormatException) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn TimeFormatException::localized_message(
  self : TimeFormatException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn TimeFormatException::cause(
  self : TimeFormatException,
) -> @JavaLang.Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] TimeFormatException::init_cause(
  self : TimeFormatException,
  cause : T?,
) -> @JavaLang.Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn TimeFormatException::to_string_(self : TimeFormatException) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn TimeFormatException::print_stack_trace(
  self : TimeFormatException,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn TimeFormatException::fill_in_stack_trace(
  self : TimeFormatException,
) -> @JavaLang.Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn TimeFormatException::stack_trace(
  self : TimeFormatException,
) -> @JniRuntime.JObjectArray[@JavaLang.StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn TimeFormatException::set_stack_trace(
  self : TimeFormatException,
  stack_trace : @JniRuntime.JObjectArray[@JavaLang.StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] TimeFormatException::add_suppressed(
  self : TimeFormatException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn TimeFormatException::suppressed(
  self : TimeFormatException,
) -> @JniRuntime.JObjectArray[@JavaLang.Throwable] {
  self.as_throwable().suppressed()
}
