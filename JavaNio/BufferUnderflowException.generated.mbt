///|
/// Docs: <https://developer.android.com/reference/java/nio/BufferUnderflowException>
/// java: java.nio.BufferUnderflowException
pub struct BufferUnderflowException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for BufferUnderflowException with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for BufferUnderflowException with fn from_jobject(
  obj,
) {
  BufferUnderflowException(obj)
}

///|
pub impl @JniRuntime.JavaObject for BufferUnderflowException with fn static_class_name() {
  Some(b"java/nio/BufferUnderflowException")
}

///|
pub impl Eq for BufferUnderflowException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for BufferUnderflowException with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for BufferUnderflowException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend BufferUnderflowException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend BufferUnderflowException with Eq::{equal, not_equal}

///|
pub extend BufferUnderflowException with Hash::{hash_combine, hash}

///|
pub extend BufferUnderflowException with Show::{output, to_string}

///|
pub impl @debug.Debug for BufferUnderflowException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "BufferUnderflowException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend BufferUnderflowException with @debug.Debug::{to_repr}

///|
pub(open) trait IsBufferUnderflowException {
  fn as_buffer_underflow_exception(Self) -> BufferUnderflowException
}

///|
pub impl IsBufferUnderflowException for BufferUnderflowException with fn as_buffer_underflow_exception(
  self,
) {
  self
}

///|
pub extend BufferUnderflowException with IsBufferUnderflowException::{
  as_buffer_underflow_exception,
}

///|
pub fn BufferUnderflowException::as_serializable(
  self : BufferUnderflowException,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub impl @JavaLang.IsException for BufferUnderflowException with fn as_exception(
  self,
) {
  @JavaLang.Exception::from_jobject(self.0)
}

///|
pub extend BufferUnderflowException with @JavaLang.IsException::{as_exception}

///|
pub impl @JavaLang.IsObject for BufferUnderflowException with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend BufferUnderflowException with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsRuntimeException for BufferUnderflowException with fn as_runtime_exception(
  self,
) {
  @JavaLang.RuntimeException::from_jobject(self.0)
}

///|
pub extend BufferUnderflowException with @JavaLang.IsRuntimeException::{
  as_runtime_exception,
}

///|
pub impl @JavaLang.IsThrowable for BufferUnderflowException with fn as_throwable(
  self,
) {
  @JavaLang.Throwable::from_jobject(self.0)
}

///|
pub extend BufferUnderflowException with @JavaLang.IsThrowable::{as_throwable}

///|
let m_buffer_underflow_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/BufferUnderflowException", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/BufferUnderflowException#BufferUnderflowException()>
pub fn BufferUnderflowException::new() -> BufferUnderflowException {
  let made = m_buffer_underflow_exception__new.invoke_new_0()
  match made {
    Some(obj) => BufferUnderflowException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      BufferUnderflowException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] BufferUnderflowException::cast(
  obj : T,
) -> BufferUnderflowException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn BufferUnderflowException::message(
  self : BufferUnderflowException,
) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn BufferUnderflowException::localized_message(
  self : BufferUnderflowException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn BufferUnderflowException::cause(
  self : BufferUnderflowException,
) -> @JavaLang.Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] BufferUnderflowException::init_cause(
  self : BufferUnderflowException,
  cause : T?,
) -> @JavaLang.Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn BufferUnderflowException::to_string_(
  self : BufferUnderflowException,
) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn BufferUnderflowException::print_stack_trace(
  self : BufferUnderflowException,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Prints this throwable and its backtrace to the specified print stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace(java.io.PrintStream)>
pub fn BufferUnderflowException::print_stack_trace_print_stream(
  self : BufferUnderflowException,
  s : @JniRuntime.JObject,
) -> Unit {
  self.as_throwable().print_stack_trace_print_stream(s)
}

///|
/// Prints this throwable and its backtrace to the specified print writer.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace(java.io.PrintWriter)>
pub fn BufferUnderflowException::print_stack_trace_print_writer(
  self : BufferUnderflowException,
  s : @JniRuntime.JObject,
) -> Unit {
  self.as_throwable().print_stack_trace_print_writer(s)
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn BufferUnderflowException::fill_in_stack_trace(
  self : BufferUnderflowException,
) -> @JavaLang.Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn BufferUnderflowException::stack_trace(
  self : BufferUnderflowException,
) -> @JniRuntime.JObjectArray[@JavaLang.StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn BufferUnderflowException::set_stack_trace(
  self : BufferUnderflowException,
  stack_trace : @JniRuntime.JObjectArray[@JavaLang.StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] BufferUnderflowException::add_suppressed(
  self : BufferUnderflowException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn BufferUnderflowException::suppressed(
  self : BufferUnderflowException,
) -> @JniRuntime.JObjectArray[@JavaLang.Throwable] {
  self.as_throwable().suppressed()
}
