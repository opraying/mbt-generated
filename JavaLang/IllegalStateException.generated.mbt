///|
/// Signals that a method has been invoked at an illegal or inappropriate time.
/// Docs: <https://developer.android.com/reference/java/lang/IllegalStateException>
/// java: java.lang.IllegalStateException
pub struct IllegalStateException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for IllegalStateException with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for IllegalStateException with fn from_jobject(
  obj,
) {
  IllegalStateException(obj)
}

///|
pub impl @JniRuntime.JavaObject for IllegalStateException with fn static_class_name() {
  Some(b"java/lang/IllegalStateException")
}

///|
pub impl Eq for IllegalStateException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for IllegalStateException with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for IllegalStateException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend IllegalStateException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend IllegalStateException with Eq::{equal, not_equal}

///|
pub extend IllegalStateException with Hash::{hash_combine, hash}

///|
pub extend IllegalStateException with Show::{output, to_string}

///|
pub impl @debug.Debug for IllegalStateException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "IllegalStateException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend IllegalStateException with @debug.Debug::{to_repr}

///|
pub(open) trait IsIllegalStateException {
  fn as_illegal_state_exception(Self) -> IllegalStateException
}

///|
pub impl IsIllegalStateException for IllegalStateException with fn as_illegal_state_exception(
  self,
) {
  self
}

///|
pub extend IllegalStateException with IsIllegalStateException::{
  as_illegal_state_exception,
}

///|
pub fn IllegalStateException::as_serializable(
  self : IllegalStateException,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub impl IsException for IllegalStateException with fn as_exception(self) {
  Exception::from_jobject(self.0)
}

///|
pub extend IllegalStateException with IsException::{as_exception}

///|
pub impl IsObject for IllegalStateException with fn as_object(self) {
  Object::from_jobject(self.0)
}

///|
pub extend IllegalStateException with IsObject::{as_object}

///|
pub impl IsRuntimeException for IllegalStateException with fn as_runtime_exception(
  self,
) {
  RuntimeException::from_jobject(self.0)
}

///|
pub extend IllegalStateException with IsRuntimeException::{as_runtime_exception}

///|
pub impl IsThrowable for IllegalStateException with fn as_throwable(self) {
  Throwable::from_jobject(self.0)
}

///|
pub extend IllegalStateException with IsThrowable::{as_throwable}

///|
let m_illegal_state_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/IllegalStateException", b"<init>", b"()V", false,
)

///|
/// Constructs an IllegalStateException with no detail message.
/// Docs: <https://developer.android.com/reference/java/lang/IllegalStateException#IllegalStateException()>
pub fn IllegalStateException::new() -> IllegalStateException {
  let made = m_illegal_state_exception__new.invoke_new_0()
  match made {
    Some(obj) => IllegalStateException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      IllegalStateException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_illegal_state_exception__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/IllegalStateException", b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Constructs an IllegalStateException with the specified detail message.
/// Docs: <https://developer.android.com/reference/java/lang/IllegalStateException#IllegalStateException(java.lang.String)>
pub fn IllegalStateException::new_string(s : String) -> IllegalStateException {
  let args = m_illegal_state_exception__new_string.borrow_args(1)
  args.set_string(0, s)
  let made = m_illegal_state_exception__new_string.invoke_new(args)
  args.drop_locals()
  m_illegal_state_exception__new_string.release_args()
  match made {
    Some(obj) => IllegalStateException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      IllegalStateException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_illegal_state_exception__new_string_throwable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/IllegalStateException", b"<init>", b"(Ljava/lang/String;Ljava/lang/Throwable;)V",
  false,
)

///|
/// Constructs a new exception with the specified detail message and cause.
/// Docs: <https://developer.android.com/reference/java/lang/IllegalStateException#IllegalStateException(java.lang.String,%20java.lang.Throwable)>
pub fn[T : IsThrowable] IllegalStateException::new_string_throwable(
  message : String,
  cause : T,
) -> IllegalStateException {
  let args = m_illegal_state_exception__new_string_throwable.borrow_args(2)
  args.set_string(0, message)
  let held1 = cause.as_throwable().as_jobject()
  args.set_obj(1, held1)
  let made = m_illegal_state_exception__new_string_throwable.invoke_new(args)
  args.drop_locals()
  m_illegal_state_exception__new_string_throwable.release_args()
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => IllegalStateException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      IllegalStateException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_illegal_state_exception__new_throwable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/IllegalStateException", b"<init>", b"(Ljava/lang/Throwable;)V", false,
)

///|
/// Constructs a new exception with the specified cause and a detail message of `(cause==null ? null : cause.toString())` (which typically contains the class and detail message of `cause`).
/// Docs: <https://developer.android.com/reference/java/lang/IllegalStateException#IllegalStateException(java.lang.Throwable)>
pub fn[T : IsThrowable] IllegalStateException::new_throwable(
  cause : T,
) -> IllegalStateException {
  let made = m_illegal_state_exception__new_throwable.invoke_new_obj(
    cause.as_throwable().as_jobject(),
  )
  match made {
    Some(obj) => IllegalStateException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      IllegalStateException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] IllegalStateException::cast(
  obj : T,
) -> IllegalStateException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn IllegalStateException::message(self : IllegalStateException) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn IllegalStateException::localized_message(
  self : IllegalStateException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn IllegalStateException::cause(self : IllegalStateException) -> Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : IsThrowable] IllegalStateException::init_cause(
  self : IllegalStateException,
  cause : T?,
) -> Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn IllegalStateException::to_string_(
  self : IllegalStateException,
) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn IllegalStateException::print_stack_trace(
  self : IllegalStateException,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Prints this throwable and its backtrace to the specified print stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace(java.io.PrintStream)>
pub fn IllegalStateException::print_stack_trace_print_stream(
  self : IllegalStateException,
  s : @JniRuntime.JObject,
) -> Unit {
  self.as_throwable().print_stack_trace_print_stream(s)
}

///|
/// Prints this throwable and its backtrace to the specified print writer.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace(java.io.PrintWriter)>
pub fn IllegalStateException::print_stack_trace_print_writer(
  self : IllegalStateException,
  s : @JniRuntime.JObject,
) -> Unit {
  self.as_throwable().print_stack_trace_print_writer(s)
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn IllegalStateException::fill_in_stack_trace(
  self : IllegalStateException,
) -> Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn IllegalStateException::stack_trace(
  self : IllegalStateException,
) -> @JniRuntime.JObjectArray[StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn IllegalStateException::set_stack_trace(
  self : IllegalStateException,
  stack_trace : @JniRuntime.JObjectArray[StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : IsThrowable] IllegalStateException::add_suppressed(
  self : IllegalStateException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn IllegalStateException::suppressed(
  self : IllegalStateException,
) -> @JniRuntime.JObjectArray[Throwable] {
  self.as_throwable().suppressed()
}
