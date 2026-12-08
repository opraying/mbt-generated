///|
/// Docs: <https://developer.android.com/reference/java/nio/BufferOverflowException>
/// java: java.nio.BufferOverflowException
pub struct BufferOverflowException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for BufferOverflowException with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for BufferOverflowException with fn from_jobject(
  obj,
) {
  BufferOverflowException(obj)
}

///|
pub impl @JniRuntime.JavaObject for BufferOverflowException with fn static_class_name() {
  Some(b"java/nio/BufferOverflowException")
}

///|
pub impl Eq for BufferOverflowException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for BufferOverflowException with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for BufferOverflowException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend BufferOverflowException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend BufferOverflowException with Eq::{equal, not_equal}

///|
pub extend BufferOverflowException with Hash::{hash_combine, hash}

///|
pub extend BufferOverflowException with Show::{output, to_string}

///|
pub impl @debug.Debug for BufferOverflowException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "BufferOverflowException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend BufferOverflowException with @debug.Debug::{to_repr}

///|
pub(open) trait IsBufferOverflowException {
  fn as_buffer_overflow_exception(Self) -> BufferOverflowException
}

///|
pub impl IsBufferOverflowException for BufferOverflowException with fn as_buffer_overflow_exception(
  self,
) {
  self
}

///|
pub extend BufferOverflowException with IsBufferOverflowException::{
  as_buffer_overflow_exception,
}

///|
pub fn BufferOverflowException::as_serializable(
  self : BufferOverflowException,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub impl @JavaLang.IsException for BufferOverflowException with fn as_exception(
  self,
) {
  @JavaLang.Exception::from_jobject(self.0)
}

///|
pub extend BufferOverflowException with @JavaLang.IsException::{as_exception}

///|
pub impl @JavaLang.IsObject for BufferOverflowException with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend BufferOverflowException with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsRuntimeException for BufferOverflowException with fn as_runtime_exception(
  self,
) {
  @JavaLang.RuntimeException::from_jobject(self.0)
}

///|
pub extend BufferOverflowException with @JavaLang.IsRuntimeException::{
  as_runtime_exception,
}

///|
pub impl @JavaLang.IsThrowable for BufferOverflowException with fn as_throwable(
  self,
) {
  @JavaLang.Throwable::from_jobject(self.0)
}

///|
pub extend BufferOverflowException with @JavaLang.IsThrowable::{as_throwable}

///|
let m_buffer_overflow_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/BufferOverflowException", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/BufferOverflowException#BufferOverflowException()>
pub fn BufferOverflowException::new() -> BufferOverflowException {
  let made = m_buffer_overflow_exception__new.invoke_new_0()
  match made {
    Some(obj) => BufferOverflowException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      BufferOverflowException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] BufferOverflowException::cast(
  obj : T,
) -> BufferOverflowException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn BufferOverflowException::message(
  self : BufferOverflowException,
) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn BufferOverflowException::localized_message(
  self : BufferOverflowException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn BufferOverflowException::cause(
  self : BufferOverflowException,
) -> @JavaLang.Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] BufferOverflowException::init_cause(
  self : BufferOverflowException,
  cause : T?,
) -> @JavaLang.Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn BufferOverflowException::to_string_(
  self : BufferOverflowException,
) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn BufferOverflowException::print_stack_trace(
  self : BufferOverflowException,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Prints this throwable and its backtrace to the specified print stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace(java.io.PrintStream)>
pub fn BufferOverflowException::print_stack_trace_print_stream(
  self : BufferOverflowException,
  s : @JniRuntime.JObject,
) -> Unit {
  self.as_throwable().print_stack_trace_print_stream(s)
}

///|
/// Prints this throwable and its backtrace to the specified print writer.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace(java.io.PrintWriter)>
pub fn BufferOverflowException::print_stack_trace_print_writer(
  self : BufferOverflowException,
  s : @JniRuntime.JObject,
) -> Unit {
  self.as_throwable().print_stack_trace_print_writer(s)
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn BufferOverflowException::fill_in_stack_trace(
  self : BufferOverflowException,
) -> @JavaLang.Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn BufferOverflowException::stack_trace(
  self : BufferOverflowException,
) -> @JniRuntime.JObjectArray[@JavaLang.StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn BufferOverflowException::set_stack_trace(
  self : BufferOverflowException,
  stack_trace : @JniRuntime.JObjectArray[@JavaLang.StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] BufferOverflowException::add_suppressed(
  self : BufferOverflowException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn BufferOverflowException::suppressed(
  self : BufferOverflowException,
) -> @JniRuntime.JObjectArray[@JavaLang.Throwable] {
  self.as_throwable().suppressed()
}
