///|
/// Thrown when a stack overflow occurs because an application recurses too deeply.
/// Docs: <https://developer.android.com/reference/java/lang/StackOverflowError>
/// java: java.lang.StackOverflowError
pub struct StackOverflowError(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for StackOverflowError with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for StackOverflowError with fn from_jobject(obj) {
  StackOverflowError(obj)
}

///|
pub impl @JniRuntime.JavaObject for StackOverflowError with fn static_class_name() {
  Some(b"java/lang/StackOverflowError")
}

///|
pub impl Eq for StackOverflowError with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for StackOverflowError with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for StackOverflowError with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend StackOverflowError with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend StackOverflowError with Eq::{equal, not_equal}

///|
pub extend StackOverflowError with Hash::{hash_combine, hash}

///|
pub extend StackOverflowError with Show::{output, to_string}

///|
pub impl @debug.Debug for StackOverflowError with fn to_repr(self) {
  @debug.Repr::opaque_(
    "StackOverflowError",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend StackOverflowError with @debug.Debug::{to_repr}

///|
pub(open) trait IsStackOverflowError {
  fn as_stack_overflow_error(Self) -> StackOverflowError
}

///|
pub impl IsStackOverflowError for StackOverflowError with fn as_stack_overflow_error(
  self,
) {
  self
}

///|
pub extend StackOverflowError with IsStackOverflowError::{
  as_stack_overflow_error,
}

///|
pub fn StackOverflowError::as_serializable(
  self : StackOverflowError,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub impl IsJError for StackOverflowError with fn as_j_error(self) {
  JError::from_jobject(self.0)
}

///|
pub extend StackOverflowError with IsJError::{as_j_error}

///|
pub impl IsObject for StackOverflowError with fn as_object(self) {
  Object::from_jobject(self.0)
}

///|
pub extend StackOverflowError with IsObject::{as_object}

///|
pub impl IsThrowable for StackOverflowError with fn as_throwable(self) {
  Throwable::from_jobject(self.0)
}

///|
pub extend StackOverflowError with IsThrowable::{as_throwable}

///|
pub impl IsVirtualMachineError for StackOverflowError with fn as_virtual_machine_error(
  self,
) {
  VirtualMachineError::from_jobject(self.0)
}

///|
pub extend StackOverflowError with IsVirtualMachineError::{
  as_virtual_machine_error,
}

///|
let m_stack_overflow_error__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StackOverflowError", b"<init>", b"()V", false,
)

///|
/// Constructs a `StackOverflowError` with no detail message.
/// Docs: <https://developer.android.com/reference/java/lang/StackOverflowError#StackOverflowError()>
pub fn StackOverflowError::new() -> StackOverflowError {
  let made = m_stack_overflow_error__new.invoke_new_0()
  match made {
    Some(obj) => StackOverflowError::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      StackOverflowError::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_stack_overflow_error__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StackOverflowError", b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Constructs a `StackOverflowError` with the specified detail message.
/// Docs: <https://developer.android.com/reference/java/lang/StackOverflowError#StackOverflowError(java.lang.String)>
pub fn StackOverflowError::new_string(s : String) -> StackOverflowError {
  let args = m_stack_overflow_error__new_string.borrow_args(1)
  args.set_string(0, s)
  let made = m_stack_overflow_error__new_string.invoke_new(args)
  args.drop_locals()
  m_stack_overflow_error__new_string.release_args()
  match made {
    Some(obj) => StackOverflowError::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      StackOverflowError::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] StackOverflowError::cast(
  obj : T,
) -> StackOverflowError? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn StackOverflowError::message(self : StackOverflowError) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn StackOverflowError::localized_message(
  self : StackOverflowError,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn StackOverflowError::cause(self : StackOverflowError) -> Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : IsThrowable] StackOverflowError::init_cause(
  self : StackOverflowError,
  cause : T?,
) -> Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn StackOverflowError::to_string_(self : StackOverflowError) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn StackOverflowError::print_stack_trace(self : StackOverflowError) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Prints this throwable and its backtrace to the specified print stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace(java.io.PrintStream)>
pub fn StackOverflowError::print_stack_trace_print_stream(
  self : StackOverflowError,
  s : @JniRuntime.JObject,
) -> Unit {
  self.as_throwable().print_stack_trace_print_stream(s)
}

///|
/// Prints this throwable and its backtrace to the specified print writer.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace(java.io.PrintWriter)>
pub fn StackOverflowError::print_stack_trace_print_writer(
  self : StackOverflowError,
  s : @JniRuntime.JObject,
) -> Unit {
  self.as_throwable().print_stack_trace_print_writer(s)
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn StackOverflowError::fill_in_stack_trace(
  self : StackOverflowError,
) -> Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn StackOverflowError::stack_trace(
  self : StackOverflowError,
) -> @JniRuntime.JObjectArray[StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn StackOverflowError::set_stack_trace(
  self : StackOverflowError,
  stack_trace : @JniRuntime.JObjectArray[StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : IsThrowable] StackOverflowError::add_suppressed(
  self : StackOverflowError,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn StackOverflowError::suppressed(
  self : StackOverflowError,
) -> @JniRuntime.JObjectArray[Throwable] {
  self.as_throwable().suppressed()
}
