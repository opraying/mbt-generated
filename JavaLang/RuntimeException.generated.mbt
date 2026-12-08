///|
/// `RuntimeException` is the superclass of those exceptions that can be thrown during the normal operation of the Java Virtual Machine.
/// Docs: <https://developer.android.com/reference/java/lang/RuntimeException>
/// java: java.lang.RuntimeException
pub struct RuntimeException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for RuntimeException with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for RuntimeException with fn from_jobject(obj) {
  RuntimeException(obj)
}

///|
pub impl @JniRuntime.JavaObject for RuntimeException with fn static_class_name() {
  Some(b"java/lang/RuntimeException")
}

///|
pub impl Eq for RuntimeException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for RuntimeException with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for RuntimeException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend RuntimeException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend RuntimeException with Eq::{equal, not_equal}

///|
pub extend RuntimeException with Hash::{hash_combine, hash}

///|
pub extend RuntimeException with Show::{output, to_string}

///|
pub impl @debug.Debug for RuntimeException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "RuntimeException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend RuntimeException with @debug.Debug::{to_repr}

///|
pub(open) trait IsRuntimeException {
  fn as_runtime_exception(Self) -> RuntimeException
}

///|
pub impl IsRuntimeException for RuntimeException with fn as_runtime_exception(
  self,
) {
  self
}

///|
pub extend RuntimeException with IsRuntimeException::{as_runtime_exception}

///|
pub fn RuntimeException::as_serializable(
  self : RuntimeException,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub impl IsException for RuntimeException with fn as_exception(self) {
  Exception::from_jobject(self.0)
}

///|
pub extend RuntimeException with IsException::{as_exception}

///|
pub impl IsObject for RuntimeException with fn as_object(self) {
  Object::from_jobject(self.0)
}

///|
pub extend RuntimeException with IsObject::{as_object}

///|
pub impl IsThrowable for RuntimeException with fn as_throwable(self) {
  Throwable::from_jobject(self.0)
}

///|
pub extend RuntimeException with IsThrowable::{as_throwable}

///|
let m_runtime_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/RuntimeException", b"<init>", b"()V", false,
)

///|
/// Constructs a new runtime exception with `null` as its detail message.
/// Docs: <https://developer.android.com/reference/java/lang/RuntimeException#RuntimeException()>
pub fn RuntimeException::new() -> RuntimeException {
  let made = m_runtime_exception__new.invoke_new_0()
  match made {
    Some(obj) => RuntimeException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      RuntimeException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_runtime_exception__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/RuntimeException", b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Constructs a new runtime exception with the specified detail message.
/// Docs: <https://developer.android.com/reference/java/lang/RuntimeException#RuntimeException(java.lang.String)>
pub fn RuntimeException::new_string(message : String) -> RuntimeException {
  let args = m_runtime_exception__new_string.borrow_args(1)
  args.set_string(0, message)
  let made = m_runtime_exception__new_string.invoke_new(args)
  args.drop_locals()
  m_runtime_exception__new_string.release_args()
  match made {
    Some(obj) => RuntimeException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      RuntimeException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_runtime_exception__new_string_throwable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/RuntimeException", b"<init>", b"(Ljava/lang/String;Ljava/lang/Throwable;)V",
  false,
)

///|
/// Constructs a new runtime exception with the specified detail message and cause.
/// Docs: <https://developer.android.com/reference/java/lang/RuntimeException#RuntimeException(java.lang.String,%20java.lang.Throwable)>
pub fn[T : IsThrowable] RuntimeException::new_string_throwable(
  message : String,
  cause : T,
) -> RuntimeException {
  let args = m_runtime_exception__new_string_throwable.borrow_args(2)
  args.set_string(0, message)
  let held1 = cause.as_throwable().as_jobject()
  args.set_obj(1, held1)
  let made = m_runtime_exception__new_string_throwable.invoke_new(args)
  args.drop_locals()
  m_runtime_exception__new_string_throwable.release_args()
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => RuntimeException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      RuntimeException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_runtime_exception__new_string_throwable_bool_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/RuntimeException", b"<init>", b"(Ljava/lang/String;Ljava/lang/Throwable;ZZ)V",
  false,
)

///|
/// Constructs a new runtime exception with the specified detail message, cause, suppression enabled or disabled, and writable stack trace enabled or disabled.
/// Docs: <https://developer.android.com/reference/java/lang/RuntimeException#RuntimeException(java.lang.String,%20java.lang.Throwable,%20boolean,%20boolean)>
pub fn[T : IsThrowable] RuntimeException::new_string_throwable_bool_bool(
  message : String,
  cause : T,
  enable_suppression : Bool,
  writable_stack_trace : Bool,
) -> RuntimeException {
  let args = m_runtime_exception__new_string_throwable_bool_bool.borrow_args(4)
  args.set_string(0, message)
  let held1 = cause.as_throwable().as_jobject()
  args.set_obj(1, held1)
  args.set_bool(2, enable_suppression)
  args.set_bool(3, writable_stack_trace)
  let made = m_runtime_exception__new_string_throwable_bool_bool.invoke_new(
    args,
  )
  args.drop_locals()
  m_runtime_exception__new_string_throwable_bool_bool.release_args()
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => RuntimeException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      RuntimeException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_runtime_exception__new_throwable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/RuntimeException", b"<init>", b"(Ljava/lang/Throwable;)V", false,
)

///|
/// Constructs a new runtime exception with the specified cause and a detail message of `(cause==null ? null : cause.toString())` (which typically contains the class and detail message
/// Docs: <https://developer.android.com/reference/java/lang/RuntimeException#RuntimeException(java.lang.Throwable)>
pub fn[T : IsThrowable] RuntimeException::new_throwable(
  cause : T,
) -> RuntimeException {
  let made = m_runtime_exception__new_throwable.invoke_new_obj(
    cause.as_throwable().as_jobject(),
  )
  match made {
    Some(obj) => RuntimeException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      RuntimeException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] RuntimeException::cast(
  obj : T,
) -> RuntimeException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn RuntimeException::message(self : RuntimeException) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn RuntimeException::localized_message(self : RuntimeException) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn RuntimeException::cause(self : RuntimeException) -> Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : IsThrowable] RuntimeException::init_cause(
  self : RuntimeException,
  cause : T?,
) -> Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn RuntimeException::to_string_(self : RuntimeException) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn RuntimeException::print_stack_trace(self : RuntimeException) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Prints this throwable and its backtrace to the specified print stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace(java.io.PrintStream)>
pub fn RuntimeException::print_stack_trace_print_stream(
  self : RuntimeException,
  s : @JniRuntime.JObject,
) -> Unit {
  self.as_throwable().print_stack_trace_print_stream(s)
}

///|
/// Prints this throwable and its backtrace to the specified print writer.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace(java.io.PrintWriter)>
pub fn RuntimeException::print_stack_trace_print_writer(
  self : RuntimeException,
  s : @JniRuntime.JObject,
) -> Unit {
  self.as_throwable().print_stack_trace_print_writer(s)
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn RuntimeException::fill_in_stack_trace(
  self : RuntimeException,
) -> Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn RuntimeException::stack_trace(
  self : RuntimeException,
) -> @JniRuntime.JObjectArray[StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn RuntimeException::set_stack_trace(
  self : RuntimeException,
  stack_trace : @JniRuntime.JObjectArray[StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : IsThrowable] RuntimeException::add_suppressed(
  self : RuntimeException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn RuntimeException::suppressed(
  self : RuntimeException,
) -> @JniRuntime.JObjectArray[Throwable] {
  self.as_throwable().suppressed()
}
