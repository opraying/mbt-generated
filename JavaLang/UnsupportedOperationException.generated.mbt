///|
/// Thrown to indicate that the requested operation is not supported.
/// Docs: <https://developer.android.com/reference/java/lang/UnsupportedOperationException>
/// java: java.lang.UnsupportedOperationException
pub struct UnsupportedOperationException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for UnsupportedOperationException with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for UnsupportedOperationException with fn from_jobject(
  obj,
) {
  UnsupportedOperationException(obj)
}

///|
pub impl @JniRuntime.JavaObject for UnsupportedOperationException with fn static_class_name() {
  Some(b"java/lang/UnsupportedOperationException")
}

///|
pub impl Eq for UnsupportedOperationException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for UnsupportedOperationException with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for UnsupportedOperationException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend UnsupportedOperationException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend UnsupportedOperationException with Eq::{equal, not_equal}

///|
pub extend UnsupportedOperationException with Hash::{hash_combine, hash}

///|
pub extend UnsupportedOperationException with Show::{output, to_string}

///|
pub impl @debug.Debug for UnsupportedOperationException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "UnsupportedOperationException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend UnsupportedOperationException with @debug.Debug::{to_repr}

///|
pub(open) trait IsUnsupportedOperationException {
  fn as_unsupported_operation_exception(Self) -> UnsupportedOperationException
}

///|
pub impl IsUnsupportedOperationException for UnsupportedOperationException with fn as_unsupported_operation_exception(
  self,
) {
  self
}

///|
pub extend UnsupportedOperationException with IsUnsupportedOperationException::{
  as_unsupported_operation_exception,
}

///|
pub fn UnsupportedOperationException::as_serializable(
  self : UnsupportedOperationException,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub impl IsException for UnsupportedOperationException with fn as_exception(
  self,
) {
  Exception::from_jobject(self.0)
}

///|
pub extend UnsupportedOperationException with IsException::{as_exception}

///|
pub impl IsObject for UnsupportedOperationException with fn as_object(self) {
  Object::from_jobject(self.0)
}

///|
pub extend UnsupportedOperationException with IsObject::{as_object}

///|
pub impl IsRuntimeException for UnsupportedOperationException with fn as_runtime_exception(
  self,
) {
  RuntimeException::from_jobject(self.0)
}

///|
pub extend UnsupportedOperationException with IsRuntimeException::{
  as_runtime_exception,
}

///|
pub impl IsThrowable for UnsupportedOperationException with fn as_throwable(
  self,
) {
  Throwable::from_jobject(self.0)
}

///|
pub extend UnsupportedOperationException with IsThrowable::{as_throwable}

///|
let m_unsupported_operation_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/UnsupportedOperationException", b"<init>", b"()V", false,
)

///|
/// Constructs an UnsupportedOperationException with no detail message.
/// Docs: <https://developer.android.com/reference/java/lang/UnsupportedOperationException#UnsupportedOperationException()>
pub fn UnsupportedOperationException::new() -> UnsupportedOperationException {
  let made = m_unsupported_operation_exception__new.invoke_new_0()
  match made {
    Some(obj) => UnsupportedOperationException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      UnsupportedOperationException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_unsupported_operation_exception__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/UnsupportedOperationException", b"<init>", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Constructs an UnsupportedOperationException with the specified detail message.
/// Docs: <https://developer.android.com/reference/java/lang/UnsupportedOperationException#UnsupportedOperationException(java.lang.String)>
pub fn UnsupportedOperationException::new_string(
  message : String,
) -> UnsupportedOperationException {
  let args = m_unsupported_operation_exception__new_string.borrow_args(1)
  args.set_string(0, message)
  let made = m_unsupported_operation_exception__new_string.invoke_new(args)
  args.drop_locals()
  m_unsupported_operation_exception__new_string.release_args()
  match made {
    Some(obj) => UnsupportedOperationException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      UnsupportedOperationException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_unsupported_operation_exception__new_string_throwable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/UnsupportedOperationException", b"<init>", b"(Ljava/lang/String;Ljava/lang/Throwable;)V",
  false,
)

///|
/// Constructs a new exception with the specified detail message and cause.
/// Docs: <https://developer.android.com/reference/java/lang/UnsupportedOperationException#UnsupportedOperationException(java.lang.String,%20java.lang.Throwable)>
pub fn[T : IsThrowable] UnsupportedOperationException::new_string_throwable(
  message : String,
  cause : T,
) -> UnsupportedOperationException {
  let args = m_unsupported_operation_exception__new_string_throwable.borrow_args(
    2,
  )
  args.set_string(0, message)
  let held1 = cause.as_throwable().as_jobject()
  args.set_obj(1, held1)
  let made = m_unsupported_operation_exception__new_string_throwable.invoke_new(
    args,
  )
  args.drop_locals()
  m_unsupported_operation_exception__new_string_throwable.release_args()
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => UnsupportedOperationException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      UnsupportedOperationException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_unsupported_operation_exception__new_throwable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/UnsupportedOperationException", b"<init>", b"(Ljava/lang/Throwable;)V",
  false,
)

///|
/// Constructs a new exception with the specified cause and a detail message of `(cause==null ? null : cause.toString())` (which typically contains the class and detail message of `cause`).
/// Docs: <https://developer.android.com/reference/java/lang/UnsupportedOperationException#UnsupportedOperationException(java.lang.Throwable)>
pub fn[T : IsThrowable] UnsupportedOperationException::new_throwable(
  cause : T,
) -> UnsupportedOperationException {
  let made = m_unsupported_operation_exception__new_throwable.invoke_new_obj(
    cause.as_throwable().as_jobject(),
  )
  match made {
    Some(obj) => UnsupportedOperationException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      UnsupportedOperationException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] UnsupportedOperationException::cast(
  obj : T,
) -> UnsupportedOperationException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn UnsupportedOperationException::message(
  self : UnsupportedOperationException,
) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn UnsupportedOperationException::localized_message(
  self : UnsupportedOperationException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn UnsupportedOperationException::cause(
  self : UnsupportedOperationException,
) -> Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : IsThrowable] UnsupportedOperationException::init_cause(
  self : UnsupportedOperationException,
  cause : T?,
) -> Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn UnsupportedOperationException::to_string_(
  self : UnsupportedOperationException,
) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn UnsupportedOperationException::print_stack_trace(
  self : UnsupportedOperationException,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Prints this throwable and its backtrace to the specified print stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace(java.io.PrintStream)>
pub fn UnsupportedOperationException::print_stack_trace_print_stream(
  self : UnsupportedOperationException,
  s : @JniRuntime.JObject,
) -> Unit {
  self.as_throwable().print_stack_trace_print_stream(s)
}

///|
/// Prints this throwable and its backtrace to the specified print writer.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace(java.io.PrintWriter)>
pub fn UnsupportedOperationException::print_stack_trace_print_writer(
  self : UnsupportedOperationException,
  s : @JniRuntime.JObject,
) -> Unit {
  self.as_throwable().print_stack_trace_print_writer(s)
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn UnsupportedOperationException::fill_in_stack_trace(
  self : UnsupportedOperationException,
) -> Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn UnsupportedOperationException::stack_trace(
  self : UnsupportedOperationException,
) -> @JniRuntime.JObjectArray[StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn UnsupportedOperationException::set_stack_trace(
  self : UnsupportedOperationException,
  stack_trace : @JniRuntime.JObjectArray[StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : IsThrowable] UnsupportedOperationException::add_suppressed(
  self : UnsupportedOperationException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn UnsupportedOperationException::suppressed(
  self : UnsupportedOperationException,
) -> @JniRuntime.JObjectArray[Throwable] {
  self.as_throwable().suppressed()
}
