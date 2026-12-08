///|
/// Thrown to indicate that a method has been passed an illegal or inappropriate argument.
/// Docs: <https://developer.android.com/reference/java/lang/IllegalArgumentException>
/// java: java.lang.IllegalArgumentException
pub struct IllegalArgumentException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for IllegalArgumentException with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for IllegalArgumentException with fn from_jobject(
  obj,
) {
  IllegalArgumentException(obj)
}

///|
pub impl @JniRuntime.JavaObject for IllegalArgumentException with fn static_class_name() {
  Some(b"java/lang/IllegalArgumentException")
}

///|
pub impl Eq for IllegalArgumentException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for IllegalArgumentException with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for IllegalArgumentException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend IllegalArgumentException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend IllegalArgumentException with Eq::{equal, not_equal}

///|
pub extend IllegalArgumentException with Hash::{hash_combine, hash}

///|
pub extend IllegalArgumentException with Show::{output, to_string}

///|
pub impl @debug.Debug for IllegalArgumentException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "IllegalArgumentException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend IllegalArgumentException with @debug.Debug::{to_repr}

///|
pub(open) trait IsIllegalArgumentException {
  fn as_illegal_argument_exception(Self) -> IllegalArgumentException
}

///|
pub impl IsIllegalArgumentException for IllegalArgumentException with fn as_illegal_argument_exception(
  self,
) {
  self
}

///|
pub extend IllegalArgumentException with IsIllegalArgumentException::{
  as_illegal_argument_exception,
}

///|
pub fn IllegalArgumentException::as_serializable(
  self : IllegalArgumentException,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub impl IsException for IllegalArgumentException with fn as_exception(self) {
  Exception::from_jobject(self.0)
}

///|
pub extend IllegalArgumentException with IsException::{as_exception}

///|
pub impl IsObject for IllegalArgumentException with fn as_object(self) {
  Object::from_jobject(self.0)
}

///|
pub extend IllegalArgumentException with IsObject::{as_object}

///|
pub impl IsRuntimeException for IllegalArgumentException with fn as_runtime_exception(
  self,
) {
  RuntimeException::from_jobject(self.0)
}

///|
pub extend IllegalArgumentException with IsRuntimeException::{
  as_runtime_exception,
}

///|
pub impl IsThrowable for IllegalArgumentException with fn as_throwable(self) {
  Throwable::from_jobject(self.0)
}

///|
pub extend IllegalArgumentException with IsThrowable::{as_throwable}

///|
let m_illegal_argument_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/IllegalArgumentException", b"<init>", b"()V", false,
)

///|
/// Constructs an `IllegalArgumentException` with no detail message.
/// Docs: <https://developer.android.com/reference/java/lang/IllegalArgumentException#IllegalArgumentException()>
pub fn IllegalArgumentException::new() -> IllegalArgumentException {
  let made = m_illegal_argument_exception__new.invoke_new_0()
  match made {
    Some(obj) => IllegalArgumentException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      IllegalArgumentException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_illegal_argument_exception__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/IllegalArgumentException", b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Constructs an `IllegalArgumentException` with the specified detail message.
/// Docs: <https://developer.android.com/reference/java/lang/IllegalArgumentException#IllegalArgumentException(java.lang.String)>
pub fn IllegalArgumentException::new_string(
  s : String,
) -> IllegalArgumentException {
  let args = m_illegal_argument_exception__new_string.borrow_args(1)
  args.set_string(0, s)
  let made = m_illegal_argument_exception__new_string.invoke_new(args)
  args.drop_locals()
  m_illegal_argument_exception__new_string.release_args()
  match made {
    Some(obj) => IllegalArgumentException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      IllegalArgumentException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_illegal_argument_exception__new_string_throwable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/IllegalArgumentException", b"<init>", b"(Ljava/lang/String;Ljava/lang/Throwable;)V",
  false,
)

///|
/// Constructs a new exception with the specified detail message and cause.
/// Docs: <https://developer.android.com/reference/java/lang/IllegalArgumentException#IllegalArgumentException(java.lang.String,%20java.lang.Throwable)>
pub fn[T : IsThrowable] IllegalArgumentException::new_string_throwable(
  message : String,
  cause : T,
) -> IllegalArgumentException {
  let args = m_illegal_argument_exception__new_string_throwable.borrow_args(2)
  args.set_string(0, message)
  let held1 = cause.as_throwable().as_jobject()
  args.set_obj(1, held1)
  let made = m_illegal_argument_exception__new_string_throwable.invoke_new(args)
  args.drop_locals()
  m_illegal_argument_exception__new_string_throwable.release_args()
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => IllegalArgumentException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      IllegalArgumentException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_illegal_argument_exception__new_throwable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/IllegalArgumentException", b"<init>", b"(Ljava/lang/Throwable;)V",
  false,
)

///|
/// Constructs a new exception with the specified cause and a detail message of `(cause==null ? null : cause.toString())` (which typically contains the class and detail message of `cause`).
/// Docs: <https://developer.android.com/reference/java/lang/IllegalArgumentException#IllegalArgumentException(java.lang.Throwable)>
pub fn[T : IsThrowable] IllegalArgumentException::new_throwable(
  cause : T,
) -> IllegalArgumentException {
  let made = m_illegal_argument_exception__new_throwable.invoke_new_obj(
    cause.as_throwable().as_jobject(),
  )
  match made {
    Some(obj) => IllegalArgumentException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      IllegalArgumentException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] IllegalArgumentException::cast(
  obj : T,
) -> IllegalArgumentException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn IllegalArgumentException::message(
  self : IllegalArgumentException,
) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn IllegalArgumentException::localized_message(
  self : IllegalArgumentException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn IllegalArgumentException::cause(
  self : IllegalArgumentException,
) -> Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : IsThrowable] IllegalArgumentException::init_cause(
  self : IllegalArgumentException,
  cause : T?,
) -> Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn IllegalArgumentException::to_string_(
  self : IllegalArgumentException,
) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn IllegalArgumentException::print_stack_trace(
  self : IllegalArgumentException,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Prints this throwable and its backtrace to the specified print stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace(java.io.PrintStream)>
pub fn IllegalArgumentException::print_stack_trace_print_stream(
  self : IllegalArgumentException,
  s : @JniRuntime.JObject,
) -> Unit {
  self.as_throwable().print_stack_trace_print_stream(s)
}

///|
/// Prints this throwable and its backtrace to the specified print writer.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace(java.io.PrintWriter)>
pub fn IllegalArgumentException::print_stack_trace_print_writer(
  self : IllegalArgumentException,
  s : @JniRuntime.JObject,
) -> Unit {
  self.as_throwable().print_stack_trace_print_writer(s)
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn IllegalArgumentException::fill_in_stack_trace(
  self : IllegalArgumentException,
) -> Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn IllegalArgumentException::stack_trace(
  self : IllegalArgumentException,
) -> @JniRuntime.JObjectArray[StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn IllegalArgumentException::set_stack_trace(
  self : IllegalArgumentException,
  stack_trace : @JniRuntime.JObjectArray[StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : IsThrowable] IllegalArgumentException::add_suppressed(
  self : IllegalArgumentException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn IllegalArgumentException::suppressed(
  self : IllegalArgumentException,
) -> @JniRuntime.JObjectArray[Throwable] {
  self.as_throwable().suppressed()
}
