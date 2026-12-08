///|
/// Thrown when an exceptional arithmetic condition has occurred.
/// Docs: <https://developer.android.com/reference/java/lang/ArithmeticException>
/// java: java.lang.ArithmeticException
pub struct ArithmeticException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ArithmeticException with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ArithmeticException with fn from_jobject(
  obj,
) {
  ArithmeticException(obj)
}

///|
pub impl @JniRuntime.JavaObject for ArithmeticException with fn static_class_name() {
  Some(b"java/lang/ArithmeticException")
}

///|
pub impl Eq for ArithmeticException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ArithmeticException with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ArithmeticException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ArithmeticException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ArithmeticException with Eq::{equal, not_equal}

///|
pub extend ArithmeticException with Hash::{hash_combine, hash}

///|
pub extend ArithmeticException with Show::{output, to_string}

///|
pub impl @debug.Debug for ArithmeticException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ArithmeticException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ArithmeticException with @debug.Debug::{to_repr}

///|
pub(open) trait IsArithmeticException {
  fn as_arithmetic_exception(Self) -> ArithmeticException
}

///|
pub impl IsArithmeticException for ArithmeticException with fn as_arithmetic_exception(
  self,
) {
  self
}

///|
pub extend ArithmeticException with IsArithmeticException::{
  as_arithmetic_exception,
}

///|
pub fn ArithmeticException::as_serializable(
  self : ArithmeticException,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub impl IsException for ArithmeticException with fn as_exception(self) {
  Exception::from_jobject(self.0)
}

///|
pub extend ArithmeticException with IsException::{as_exception}

///|
pub impl IsObject for ArithmeticException with fn as_object(self) {
  Object::from_jobject(self.0)
}

///|
pub extend ArithmeticException with IsObject::{as_object}

///|
pub impl IsRuntimeException for ArithmeticException with fn as_runtime_exception(
  self,
) {
  RuntimeException::from_jobject(self.0)
}

///|
pub extend ArithmeticException with IsRuntimeException::{as_runtime_exception}

///|
pub impl IsThrowable for ArithmeticException with fn as_throwable(self) {
  Throwable::from_jobject(self.0)
}

///|
pub extend ArithmeticException with IsThrowable::{as_throwable}

///|
let m_arithmetic_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/ArithmeticException", b"<init>", b"()V", false,
)

///|
/// Constructs an `ArithmeticException` with no detail message.
/// Docs: <https://developer.android.com/reference/java/lang/ArithmeticException#ArithmeticException()>
pub fn ArithmeticException::new() -> ArithmeticException {
  let made = m_arithmetic_exception__new.invoke_new_0()
  match made {
    Some(obj) => ArithmeticException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ArithmeticException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_arithmetic_exception__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/ArithmeticException", b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Constructs an `ArithmeticException` with the specified detail message.
/// Docs: <https://developer.android.com/reference/java/lang/ArithmeticException#ArithmeticException(java.lang.String)>
pub fn ArithmeticException::new_string(s : String) -> ArithmeticException {
  let args = m_arithmetic_exception__new_string.borrow_args(1)
  args.set_string(0, s)
  let made = m_arithmetic_exception__new_string.invoke_new(args)
  args.drop_locals()
  m_arithmetic_exception__new_string.release_args()
  match made {
    Some(obj) => ArithmeticException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ArithmeticException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ArithmeticException::cast(
  obj : T,
) -> ArithmeticException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn ArithmeticException::message(self : ArithmeticException) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn ArithmeticException::localized_message(
  self : ArithmeticException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn ArithmeticException::cause(self : ArithmeticException) -> Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : IsThrowable] ArithmeticException::init_cause(
  self : ArithmeticException,
  cause : T?,
) -> Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn ArithmeticException::to_string_(self : ArithmeticException) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn ArithmeticException::print_stack_trace(
  self : ArithmeticException,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Prints this throwable and its backtrace to the specified print stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace(java.io.PrintStream)>
pub fn ArithmeticException::print_stack_trace_print_stream(
  self : ArithmeticException,
  s : @JniRuntime.JObject,
) -> Unit {
  self.as_throwable().print_stack_trace_print_stream(s)
}

///|
/// Prints this throwable and its backtrace to the specified print writer.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace(java.io.PrintWriter)>
pub fn ArithmeticException::print_stack_trace_print_writer(
  self : ArithmeticException,
  s : @JniRuntime.JObject,
) -> Unit {
  self.as_throwable().print_stack_trace_print_writer(s)
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn ArithmeticException::fill_in_stack_trace(
  self : ArithmeticException,
) -> Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn ArithmeticException::stack_trace(
  self : ArithmeticException,
) -> @JniRuntime.JObjectArray[StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn ArithmeticException::set_stack_trace(
  self : ArithmeticException,
  stack_trace : @JniRuntime.JObjectArray[StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : IsThrowable] ArithmeticException::add_suppressed(
  self : ArithmeticException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn ArithmeticException::suppressed(
  self : ArithmeticException,
) -> @JniRuntime.JObjectArray[Throwable] {
  self.as_throwable().suppressed()
}
