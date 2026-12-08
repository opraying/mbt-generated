///|
/// Thrown to indicate that a thread has attempted to wait on an object's monitor or to notify other threads waiting on an object's monitor without owning the specified monitor.
/// Docs: <https://developer.android.com/reference/java/lang/IllegalMonitorStateException>
/// java: java.lang.IllegalMonitorStateException
pub struct IllegalMonitorStateException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for IllegalMonitorStateException with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for IllegalMonitorStateException with fn from_jobject(
  obj,
) {
  IllegalMonitorStateException(obj)
}

///|
pub impl @JniRuntime.JavaObject for IllegalMonitorStateException with fn static_class_name() {
  Some(b"java/lang/IllegalMonitorStateException")
}

///|
pub impl Eq for IllegalMonitorStateException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for IllegalMonitorStateException with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for IllegalMonitorStateException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend IllegalMonitorStateException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend IllegalMonitorStateException with Eq::{equal, not_equal}

///|
pub extend IllegalMonitorStateException with Hash::{hash_combine, hash}

///|
pub extend IllegalMonitorStateException with Show::{output, to_string}

///|
pub impl @debug.Debug for IllegalMonitorStateException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "IllegalMonitorStateException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend IllegalMonitorStateException with @debug.Debug::{to_repr}

///|
pub(open) trait IsIllegalMonitorStateException {
  fn as_illegal_monitor_state_exception(Self) -> IllegalMonitorStateException
}

///|
pub impl IsIllegalMonitorStateException for IllegalMonitorStateException with fn as_illegal_monitor_state_exception(
  self,
) {
  self
}

///|
pub extend IllegalMonitorStateException with IsIllegalMonitorStateException::{
  as_illegal_monitor_state_exception,
}

///|
pub fn IllegalMonitorStateException::as_serializable(
  self : IllegalMonitorStateException,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub impl IsException for IllegalMonitorStateException with fn as_exception(self) {
  Exception::from_jobject(self.0)
}

///|
pub extend IllegalMonitorStateException with IsException::{as_exception}

///|
pub impl IsObject for IllegalMonitorStateException with fn as_object(self) {
  Object::from_jobject(self.0)
}

///|
pub extend IllegalMonitorStateException with IsObject::{as_object}

///|
pub impl IsRuntimeException for IllegalMonitorStateException with fn as_runtime_exception(
  self,
) {
  RuntimeException::from_jobject(self.0)
}

///|
pub extend IllegalMonitorStateException with IsRuntimeException::{
  as_runtime_exception,
}

///|
pub impl IsThrowable for IllegalMonitorStateException with fn as_throwable(self) {
  Throwable::from_jobject(self.0)
}

///|
pub extend IllegalMonitorStateException with IsThrowable::{as_throwable}

///|
let m_illegal_monitor_state_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/IllegalMonitorStateException", b"<init>", b"()V", false,
)

///|
/// Constructs an `IllegalMonitorStateException` with no detail message.
/// Docs: <https://developer.android.com/reference/java/lang/IllegalMonitorStateException#IllegalMonitorStateException()>
pub fn IllegalMonitorStateException::new() -> IllegalMonitorStateException {
  let made = m_illegal_monitor_state_exception__new.invoke_new_0()
  match made {
    Some(obj) => IllegalMonitorStateException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      IllegalMonitorStateException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_illegal_monitor_state_exception__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/IllegalMonitorStateException", b"<init>", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Constructs an `IllegalMonitorStateException` with the specified detail message.
/// Docs: <https://developer.android.com/reference/java/lang/IllegalMonitorStateException#IllegalMonitorStateException(java.lang.String)>
pub fn IllegalMonitorStateException::new_string(
  s : String,
) -> IllegalMonitorStateException {
  let args = m_illegal_monitor_state_exception__new_string.borrow_args(1)
  args.set_string(0, s)
  let made = m_illegal_monitor_state_exception__new_string.invoke_new(args)
  args.drop_locals()
  m_illegal_monitor_state_exception__new_string.release_args()
  match made {
    Some(obj) => IllegalMonitorStateException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      IllegalMonitorStateException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] IllegalMonitorStateException::cast(
  obj : T,
) -> IllegalMonitorStateException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn IllegalMonitorStateException::message(
  self : IllegalMonitorStateException,
) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn IllegalMonitorStateException::localized_message(
  self : IllegalMonitorStateException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn IllegalMonitorStateException::cause(
  self : IllegalMonitorStateException,
) -> Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : IsThrowable] IllegalMonitorStateException::init_cause(
  self : IllegalMonitorStateException,
  cause : T?,
) -> Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn IllegalMonitorStateException::to_string_(
  self : IllegalMonitorStateException,
) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn IllegalMonitorStateException::print_stack_trace(
  self : IllegalMonitorStateException,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Prints this throwable and its backtrace to the specified print stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace(java.io.PrintStream)>
pub fn IllegalMonitorStateException::print_stack_trace_print_stream(
  self : IllegalMonitorStateException,
  s : @JniRuntime.JObject,
) -> Unit {
  self.as_throwable().print_stack_trace_print_stream(s)
}

///|
/// Prints this throwable and its backtrace to the specified print writer.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace(java.io.PrintWriter)>
pub fn IllegalMonitorStateException::print_stack_trace_print_writer(
  self : IllegalMonitorStateException,
  s : @JniRuntime.JObject,
) -> Unit {
  self.as_throwable().print_stack_trace_print_writer(s)
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn IllegalMonitorStateException::fill_in_stack_trace(
  self : IllegalMonitorStateException,
) -> Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn IllegalMonitorStateException::stack_trace(
  self : IllegalMonitorStateException,
) -> @JniRuntime.JObjectArray[StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn IllegalMonitorStateException::set_stack_trace(
  self : IllegalMonitorStateException,
  stack_trace : @JniRuntime.JObjectArray[StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : IsThrowable] IllegalMonitorStateException::add_suppressed(
  self : IllegalMonitorStateException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn IllegalMonitorStateException::suppressed(
  self : IllegalMonitorStateException,
) -> @JniRuntime.JObjectArray[Throwable] {
  self.as_throwable().suppressed()
}
