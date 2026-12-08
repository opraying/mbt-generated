///|
/// Docs: <https://developer.android.com/reference/java/nio/ReadOnlyBufferException>
/// java: java.nio.ReadOnlyBufferException
pub struct ReadOnlyBufferException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ReadOnlyBufferException with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ReadOnlyBufferException with fn from_jobject(
  obj,
) {
  ReadOnlyBufferException(obj)
}

///|
pub impl @JniRuntime.JavaObject for ReadOnlyBufferException with fn static_class_name() {
  Some(b"java/nio/ReadOnlyBufferException")
}

///|
pub impl Eq for ReadOnlyBufferException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ReadOnlyBufferException with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ReadOnlyBufferException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ReadOnlyBufferException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ReadOnlyBufferException with Eq::{equal, not_equal}

///|
pub extend ReadOnlyBufferException with Hash::{hash_combine, hash}

///|
pub extend ReadOnlyBufferException with Show::{output, to_string}

///|
pub impl @debug.Debug for ReadOnlyBufferException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ReadOnlyBufferException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ReadOnlyBufferException with @debug.Debug::{to_repr}

///|
pub(open) trait IsReadOnlyBufferException {
  fn as_read_only_buffer_exception(Self) -> ReadOnlyBufferException
}

///|
pub impl IsReadOnlyBufferException for ReadOnlyBufferException with fn as_read_only_buffer_exception(
  self,
) {
  self
}

///|
pub extend ReadOnlyBufferException with IsReadOnlyBufferException::{
  as_read_only_buffer_exception,
}

///|
pub fn ReadOnlyBufferException::as_serializable(
  self : ReadOnlyBufferException,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub impl @JavaLang.IsException for ReadOnlyBufferException with fn as_exception(
  self,
) {
  @JavaLang.Exception::from_jobject(self.0)
}

///|
pub extend ReadOnlyBufferException with @JavaLang.IsException::{as_exception}

///|
pub impl @JavaLang.IsObject for ReadOnlyBufferException with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ReadOnlyBufferException with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsRuntimeException for ReadOnlyBufferException with fn as_runtime_exception(
  self,
) {
  @JavaLang.RuntimeException::from_jobject(self.0)
}

///|
pub extend ReadOnlyBufferException with @JavaLang.IsRuntimeException::{
  as_runtime_exception,
}

///|
pub impl @JavaLang.IsThrowable for ReadOnlyBufferException with fn as_throwable(
  self,
) {
  @JavaLang.Throwable::from_jobject(self.0)
}

///|
pub extend ReadOnlyBufferException with @JavaLang.IsThrowable::{as_throwable}

///|
pub impl @JavaLang.IsUnsupportedOperationException for ReadOnlyBufferException with fn as_unsupported_operation_exception(
  self,
) {
  @JavaLang.UnsupportedOperationException::from_jobject(self.0)
}

///|
pub extend ReadOnlyBufferException with @JavaLang.IsUnsupportedOperationException::{
  as_unsupported_operation_exception,
}

///|
let m_read_only_buffer_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/ReadOnlyBufferException", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/ReadOnlyBufferException#ReadOnlyBufferException()>
pub fn ReadOnlyBufferException::new() -> ReadOnlyBufferException {
  let made = m_read_only_buffer_exception__new.invoke_new_0()
  match made {
    Some(obj) => ReadOnlyBufferException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ReadOnlyBufferException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ReadOnlyBufferException::cast(
  obj : T,
) -> ReadOnlyBufferException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn ReadOnlyBufferException::message(
  self : ReadOnlyBufferException,
) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn ReadOnlyBufferException::localized_message(
  self : ReadOnlyBufferException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn ReadOnlyBufferException::cause(
  self : ReadOnlyBufferException,
) -> @JavaLang.Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] ReadOnlyBufferException::init_cause(
  self : ReadOnlyBufferException,
  cause : T?,
) -> @JavaLang.Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn ReadOnlyBufferException::to_string_(
  self : ReadOnlyBufferException,
) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn ReadOnlyBufferException::print_stack_trace(
  self : ReadOnlyBufferException,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Prints this throwable and its backtrace to the specified print stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace(java.io.PrintStream)>
pub fn ReadOnlyBufferException::print_stack_trace_print_stream(
  self : ReadOnlyBufferException,
  s : @JniRuntime.JObject,
) -> Unit {
  self.as_throwable().print_stack_trace_print_stream(s)
}

///|
/// Prints this throwable and its backtrace to the specified print writer.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace(java.io.PrintWriter)>
pub fn ReadOnlyBufferException::print_stack_trace_print_writer(
  self : ReadOnlyBufferException,
  s : @JniRuntime.JObject,
) -> Unit {
  self.as_throwable().print_stack_trace_print_writer(s)
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn ReadOnlyBufferException::fill_in_stack_trace(
  self : ReadOnlyBufferException,
) -> @JavaLang.Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn ReadOnlyBufferException::stack_trace(
  self : ReadOnlyBufferException,
) -> @JniRuntime.JObjectArray[@JavaLang.StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn ReadOnlyBufferException::set_stack_trace(
  self : ReadOnlyBufferException,
  stack_trace : @JniRuntime.JObjectArray[@JavaLang.StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] ReadOnlyBufferException::add_suppressed(
  self : ReadOnlyBufferException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn ReadOnlyBufferException::suppressed(
  self : ReadOnlyBufferException,
) -> @JniRuntime.JObjectArray[@JavaLang.Throwable] {
  self.as_throwable().suppressed()
}
