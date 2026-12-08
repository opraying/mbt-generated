///|
/// Docs: <https://developer.android.com/reference/java/nio/InvalidMarkException>
/// java: java.nio.InvalidMarkException
pub struct InvalidMarkException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for InvalidMarkException with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for InvalidMarkException with fn from_jobject(
  obj,
) {
  InvalidMarkException(obj)
}

///|
pub impl @JniRuntime.JavaObject for InvalidMarkException with fn static_class_name() {
  Some(b"java/nio/InvalidMarkException")
}

///|
pub impl Eq for InvalidMarkException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for InvalidMarkException with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for InvalidMarkException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend InvalidMarkException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend InvalidMarkException with Eq::{equal, not_equal}

///|
pub extend InvalidMarkException with Hash::{hash_combine, hash}

///|
pub extend InvalidMarkException with Show::{output, to_string}

///|
pub impl @debug.Debug for InvalidMarkException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "InvalidMarkException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend InvalidMarkException with @debug.Debug::{to_repr}

///|
pub(open) trait IsInvalidMarkException {
  fn as_invalid_mark_exception(Self) -> InvalidMarkException
}

///|
pub impl IsInvalidMarkException for InvalidMarkException with fn as_invalid_mark_exception(
  self,
) {
  self
}

///|
pub extend InvalidMarkException with IsInvalidMarkException::{
  as_invalid_mark_exception,
}

///|
pub fn InvalidMarkException::as_serializable(
  self : InvalidMarkException,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub impl @JavaLang.IsException for InvalidMarkException with fn as_exception(
  self,
) {
  @JavaLang.Exception::from_jobject(self.0)
}

///|
pub extend InvalidMarkException with @JavaLang.IsException::{as_exception}

///|
pub impl @JavaLang.IsIllegalStateException for InvalidMarkException with fn as_illegal_state_exception(
  self,
) {
  @JavaLang.IllegalStateException::from_jobject(self.0)
}

///|
pub extend InvalidMarkException with @JavaLang.IsIllegalStateException::{
  as_illegal_state_exception,
}

///|
pub impl @JavaLang.IsObject for InvalidMarkException with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend InvalidMarkException with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsRuntimeException for InvalidMarkException with fn as_runtime_exception(
  self,
) {
  @JavaLang.RuntimeException::from_jobject(self.0)
}

///|
pub extend InvalidMarkException with @JavaLang.IsRuntimeException::{
  as_runtime_exception,
}

///|
pub impl @JavaLang.IsThrowable for InvalidMarkException with fn as_throwable(
  self,
) {
  @JavaLang.Throwable::from_jobject(self.0)
}

///|
pub extend InvalidMarkException with @JavaLang.IsThrowable::{as_throwable}

///|
let m_invalid_mark_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/InvalidMarkException", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/InvalidMarkException#InvalidMarkException()>
pub fn InvalidMarkException::new() -> InvalidMarkException {
  let made = m_invalid_mark_exception__new.invoke_new_0()
  match made {
    Some(obj) => InvalidMarkException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      InvalidMarkException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] InvalidMarkException::cast(
  obj : T,
) -> InvalidMarkException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn InvalidMarkException::message(self : InvalidMarkException) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn InvalidMarkException::localized_message(
  self : InvalidMarkException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn InvalidMarkException::cause(
  self : InvalidMarkException,
) -> @JavaLang.Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] InvalidMarkException::init_cause(
  self : InvalidMarkException,
  cause : T?,
) -> @JavaLang.Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn InvalidMarkException::to_string_(self : InvalidMarkException) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn InvalidMarkException::print_stack_trace(
  self : InvalidMarkException,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Prints this throwable and its backtrace to the specified print stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace(java.io.PrintStream)>
pub fn InvalidMarkException::print_stack_trace_print_stream(
  self : InvalidMarkException,
  s : @JniRuntime.JObject,
) -> Unit {
  self.as_throwable().print_stack_trace_print_stream(s)
}

///|
/// Prints this throwable and its backtrace to the specified print writer.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace(java.io.PrintWriter)>
pub fn InvalidMarkException::print_stack_trace_print_writer(
  self : InvalidMarkException,
  s : @JniRuntime.JObject,
) -> Unit {
  self.as_throwable().print_stack_trace_print_writer(s)
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn InvalidMarkException::fill_in_stack_trace(
  self : InvalidMarkException,
) -> @JavaLang.Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn InvalidMarkException::stack_trace(
  self : InvalidMarkException,
) -> @JniRuntime.JObjectArray[@JavaLang.StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn InvalidMarkException::set_stack_trace(
  self : InvalidMarkException,
  stack_trace : @JniRuntime.JObjectArray[@JavaLang.StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] InvalidMarkException::add_suppressed(
  self : InvalidMarkException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn InvalidMarkException::suppressed(
  self : InvalidMarkException,
) -> @JniRuntime.JObjectArray[@JavaLang.Throwable] {
  self.as_throwable().suppressed()
}
