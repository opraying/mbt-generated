///|
/// Thrown by the security manager to indicate a security violation.
/// Docs: <https://developer.android.com/reference/java/lang/SecurityException>
/// java: java.lang.SecurityException
pub struct SecurityException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SecurityException with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SecurityException with fn from_jobject(obj) {
  SecurityException(obj)
}

///|
pub impl @JniRuntime.JavaObject for SecurityException with fn static_class_name() {
  Some(b"java/lang/SecurityException")
}

///|
pub impl Eq for SecurityException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SecurityException with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SecurityException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SecurityException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SecurityException with Eq::{equal, not_equal}

///|
pub extend SecurityException with Hash::{hash_combine, hash}

///|
pub extend SecurityException with Show::{output, to_string}

///|
pub impl @debug.Debug for SecurityException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SecurityException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SecurityException with @debug.Debug::{to_repr}

///|
pub(open) trait IsSecurityException {
  fn as_security_exception(Self) -> SecurityException
}

///|
pub impl IsSecurityException for SecurityException with fn as_security_exception(
  self,
) {
  self
}

///|
pub extend SecurityException with IsSecurityException::{as_security_exception}

///|
pub fn SecurityException::as_serializable(
  self : SecurityException,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub impl IsException for SecurityException with fn as_exception(self) {
  Exception::from_jobject(self.0)
}

///|
pub extend SecurityException with IsException::{as_exception}

///|
pub impl IsObject for SecurityException with fn as_object(self) {
  Object::from_jobject(self.0)
}

///|
pub extend SecurityException with IsObject::{as_object}

///|
pub impl IsRuntimeException for SecurityException with fn as_runtime_exception(
  self,
) {
  RuntimeException::from_jobject(self.0)
}

///|
pub extend SecurityException with IsRuntimeException::{as_runtime_exception}

///|
pub impl IsThrowable for SecurityException with fn as_throwable(self) {
  Throwable::from_jobject(self.0)
}

///|
pub extend SecurityException with IsThrowable::{as_throwable}

///|
let m_security_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/SecurityException", b"<init>", b"()V", false,
)

///|
/// Constructs a `SecurityException` with no detail message.
/// Docs: <https://developer.android.com/reference/java/lang/SecurityException#SecurityException()>
pub fn SecurityException::new() -> SecurityException {
  let made = m_security_exception__new.invoke_new_0()
  match made {
    Some(obj) => SecurityException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SecurityException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_security_exception__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/SecurityException", b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Constructs a `SecurityException` with the specified detail message.
/// Docs: <https://developer.android.com/reference/java/lang/SecurityException#SecurityException(java.lang.String)>
pub fn SecurityException::new_string(s : String) -> SecurityException {
  let args = m_security_exception__new_string.borrow_args(1)
  args.set_string(0, s)
  let made = m_security_exception__new_string.invoke_new(args)
  args.drop_locals()
  m_security_exception__new_string.release_args()
  match made {
    Some(obj) => SecurityException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SecurityException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_security_exception__new_string_throwable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/SecurityException", b"<init>", b"(Ljava/lang/String;Ljava/lang/Throwable;)V",
  false,
)

///|
/// Creates a `SecurityException` with the specified detail message and cause.
/// Docs: <https://developer.android.com/reference/java/lang/SecurityException#SecurityException(java.lang.String,%20java.lang.Throwable)>
pub fn[T : IsThrowable] SecurityException::new_string_throwable(
  message : String,
  cause : T,
) -> SecurityException {
  let args = m_security_exception__new_string_throwable.borrow_args(2)
  args.set_string(0, message)
  let held1 = cause.as_throwable().as_jobject()
  args.set_obj(1, held1)
  let made = m_security_exception__new_string_throwable.invoke_new(args)
  args.drop_locals()
  m_security_exception__new_string_throwable.release_args()
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => SecurityException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SecurityException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_security_exception__new_throwable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/SecurityException", b"<init>", b"(Ljava/lang/Throwable;)V", false,
)

///|
/// Creates a `SecurityException` with the specified cause and a detail message of `(cause==null ? null : cause.toString())` (which typically contains the class and detail message of `cause`).
/// Docs: <https://developer.android.com/reference/java/lang/SecurityException#SecurityException(java.lang.Throwable)>
pub fn[T : IsThrowable] SecurityException::new_throwable(
  cause : T,
) -> SecurityException {
  let made = m_security_exception__new_throwable.invoke_new_obj(
    cause.as_throwable().as_jobject(),
  )
  match made {
    Some(obj) => SecurityException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SecurityException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] SecurityException::cast(
  obj : T,
) -> SecurityException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn SecurityException::message(self : SecurityException) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn SecurityException::localized_message(
  self : SecurityException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn SecurityException::cause(self : SecurityException) -> Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : IsThrowable] SecurityException::init_cause(
  self : SecurityException,
  cause : T?,
) -> Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn SecurityException::to_string_(self : SecurityException) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn SecurityException::print_stack_trace(self : SecurityException) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Prints this throwable and its backtrace to the specified print stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace(java.io.PrintStream)>
pub fn SecurityException::print_stack_trace_print_stream(
  self : SecurityException,
  s : @JniRuntime.JObject,
) -> Unit {
  self.as_throwable().print_stack_trace_print_stream(s)
}

///|
/// Prints this throwable and its backtrace to the specified print writer.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace(java.io.PrintWriter)>
pub fn SecurityException::print_stack_trace_print_writer(
  self : SecurityException,
  s : @JniRuntime.JObject,
) -> Unit {
  self.as_throwable().print_stack_trace_print_writer(s)
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn SecurityException::fill_in_stack_trace(
  self : SecurityException,
) -> Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn SecurityException::stack_trace(
  self : SecurityException,
) -> @JniRuntime.JObjectArray[StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn SecurityException::set_stack_trace(
  self : SecurityException,
  stack_trace : @JniRuntime.JObjectArray[StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : IsThrowable] SecurityException::add_suppressed(
  self : SecurityException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn SecurityException::suppressed(
  self : SecurityException,
) -> @JniRuntime.JObjectArray[Throwable] {
  self.as_throwable().suppressed()
}
