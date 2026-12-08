///|
/// Thrown when the Java Virtual Machine cannot allocate an object because it is out of memory, and no more memory could be made available by the garbage collector.
/// Docs: <https://developer.android.com/reference/java/lang/OutOfMemoryError>
/// java: java.lang.OutOfMemoryError
pub struct OutOfMemoryError(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for OutOfMemoryError with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for OutOfMemoryError with fn from_jobject(obj) {
  OutOfMemoryError(obj)
}

///|
pub impl @JniRuntime.JavaObject for OutOfMemoryError with fn static_class_name() {
  Some(b"java/lang/OutOfMemoryError")
}

///|
pub impl Eq for OutOfMemoryError with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for OutOfMemoryError with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for OutOfMemoryError with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend OutOfMemoryError with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend OutOfMemoryError with Eq::{equal, not_equal}

///|
pub extend OutOfMemoryError with Hash::{hash_combine, hash}

///|
pub extend OutOfMemoryError with Show::{output, to_string}

///|
pub impl @debug.Debug for OutOfMemoryError with fn to_repr(self) {
  @debug.Repr::opaque_(
    "OutOfMemoryError",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend OutOfMemoryError with @debug.Debug::{to_repr}

///|
pub(open) trait IsOutOfMemoryError {
  fn as_out_of_memory_error(Self) -> OutOfMemoryError
}

///|
pub impl IsOutOfMemoryError for OutOfMemoryError with fn as_out_of_memory_error(
  self,
) {
  self
}

///|
pub extend OutOfMemoryError with IsOutOfMemoryError::{as_out_of_memory_error}

///|
pub fn OutOfMemoryError::as_serializable(
  self : OutOfMemoryError,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub impl IsJError for OutOfMemoryError with fn as_j_error(self) {
  JError::from_jobject(self.0)
}

///|
pub extend OutOfMemoryError with IsJError::{as_j_error}

///|
pub impl IsObject for OutOfMemoryError with fn as_object(self) {
  Object::from_jobject(self.0)
}

///|
pub extend OutOfMemoryError with IsObject::{as_object}

///|
pub impl IsThrowable for OutOfMemoryError with fn as_throwable(self) {
  Throwable::from_jobject(self.0)
}

///|
pub extend OutOfMemoryError with IsThrowable::{as_throwable}

///|
pub impl IsVirtualMachineError for OutOfMemoryError with fn as_virtual_machine_error(
  self,
) {
  VirtualMachineError::from_jobject(self.0)
}

///|
pub extend OutOfMemoryError with IsVirtualMachineError::{
  as_virtual_machine_error,
}

///|
let m_out_of_memory_error__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/OutOfMemoryError", b"<init>", b"()V", false,
)

///|
/// Constructs an `OutOfMemoryError` with no detail message.
/// Docs: <https://developer.android.com/reference/java/lang/OutOfMemoryError#OutOfMemoryError()>
pub fn OutOfMemoryError::new() -> OutOfMemoryError {
  let made = m_out_of_memory_error__new.invoke_new_0()
  match made {
    Some(obj) => OutOfMemoryError::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      OutOfMemoryError::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_out_of_memory_error__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/OutOfMemoryError", b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Constructs an `OutOfMemoryError` with the specified detail message.
/// Docs: <https://developer.android.com/reference/java/lang/OutOfMemoryError#OutOfMemoryError(java.lang.String)>
pub fn OutOfMemoryError::new_string(s : String) -> OutOfMemoryError {
  let args = m_out_of_memory_error__new_string.borrow_args(1)
  args.set_string(0, s)
  let made = m_out_of_memory_error__new_string.invoke_new(args)
  args.drop_locals()
  m_out_of_memory_error__new_string.release_args()
  match made {
    Some(obj) => OutOfMemoryError::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      OutOfMemoryError::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] OutOfMemoryError::cast(
  obj : T,
) -> OutOfMemoryError? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn OutOfMemoryError::message(self : OutOfMemoryError) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn OutOfMemoryError::localized_message(self : OutOfMemoryError) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn OutOfMemoryError::cause(self : OutOfMemoryError) -> Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : IsThrowable] OutOfMemoryError::init_cause(
  self : OutOfMemoryError,
  cause : T?,
) -> Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn OutOfMemoryError::to_string_(self : OutOfMemoryError) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn OutOfMemoryError::print_stack_trace(self : OutOfMemoryError) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Prints this throwable and its backtrace to the specified print stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace(java.io.PrintStream)>
pub fn OutOfMemoryError::print_stack_trace_print_stream(
  self : OutOfMemoryError,
  s : @JniRuntime.JObject,
) -> Unit {
  self.as_throwable().print_stack_trace_print_stream(s)
}

///|
/// Prints this throwable and its backtrace to the specified print writer.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace(java.io.PrintWriter)>
pub fn OutOfMemoryError::print_stack_trace_print_writer(
  self : OutOfMemoryError,
  s : @JniRuntime.JObject,
) -> Unit {
  self.as_throwable().print_stack_trace_print_writer(s)
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn OutOfMemoryError::fill_in_stack_trace(
  self : OutOfMemoryError,
) -> Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn OutOfMemoryError::stack_trace(
  self : OutOfMemoryError,
) -> @JniRuntime.JObjectArray[StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn OutOfMemoryError::set_stack_trace(
  self : OutOfMemoryError,
  stack_trace : @JniRuntime.JObjectArray[StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : IsThrowable] OutOfMemoryError::add_suppressed(
  self : OutOfMemoryError,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn OutOfMemoryError::suppressed(
  self : OutOfMemoryError,
) -> @JniRuntime.JObjectArray[Throwable] {
  self.as_throwable().suppressed()
}
