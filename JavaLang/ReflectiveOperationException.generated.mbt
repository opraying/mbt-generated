///|
/// Common superclass of exceptions thrown by reflective operations in core reflection.
/// Docs: <https://developer.android.com/reference/java/lang/ReflectiveOperationException>
/// java: java.lang.ReflectiveOperationException
pub struct ReflectiveOperationException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ReflectiveOperationException with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ReflectiveOperationException with fn from_jobject(
  obj,
) {
  ReflectiveOperationException(obj)
}

///|
pub impl @JniRuntime.JavaObject for ReflectiveOperationException with fn static_class_name() {
  Some(b"java/lang/ReflectiveOperationException")
}

///|
pub impl Eq for ReflectiveOperationException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ReflectiveOperationException with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ReflectiveOperationException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ReflectiveOperationException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ReflectiveOperationException with Eq::{equal, not_equal}

///|
pub extend ReflectiveOperationException with Hash::{hash_combine, hash}

///|
pub extend ReflectiveOperationException with Show::{output, to_string}

///|
pub impl @debug.Debug for ReflectiveOperationException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ReflectiveOperationException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ReflectiveOperationException with @debug.Debug::{to_repr}

///|
pub(open) trait IsReflectiveOperationException {
  fn as_reflective_operation_exception(Self) -> ReflectiveOperationException
}

///|
pub impl IsReflectiveOperationException for ReflectiveOperationException with fn as_reflective_operation_exception(
  self,
) {
  self
}

///|
pub extend ReflectiveOperationException with IsReflectiveOperationException::{
  as_reflective_operation_exception,
}

///|
pub fn ReflectiveOperationException::as_serializable(
  self : ReflectiveOperationException,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub impl IsException for ReflectiveOperationException with fn as_exception(self) {
  Exception::from_jobject(self.0)
}

///|
pub extend ReflectiveOperationException with IsException::{as_exception}

///|
pub impl IsObject for ReflectiveOperationException with fn as_object(self) {
  Object::from_jobject(self.0)
}

///|
pub extend ReflectiveOperationException with IsObject::{as_object}

///|
pub impl IsThrowable for ReflectiveOperationException with fn as_throwable(self) {
  Throwable::from_jobject(self.0)
}

///|
pub extend ReflectiveOperationException with IsThrowable::{as_throwable}

///|
let m_reflective_operation_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/ReflectiveOperationException", b"<init>", b"()V", false,
)

///|
/// Constructs a new exception with `null` as its detail message.
/// Docs: <https://developer.android.com/reference/java/lang/ReflectiveOperationException#ReflectiveOperationException()>
pub fn ReflectiveOperationException::new() -> ReflectiveOperationException {
  let made = m_reflective_operation_exception__new.invoke_new_0()
  match made {
    Some(obj) => ReflectiveOperationException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ReflectiveOperationException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_reflective_operation_exception__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/ReflectiveOperationException", b"<init>", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Constructs a new exception with the specified detail message.
/// Docs: <https://developer.android.com/reference/java/lang/ReflectiveOperationException#ReflectiveOperationException(java.lang.String)>
pub fn ReflectiveOperationException::new_string(
  message : String,
) -> ReflectiveOperationException {
  let args = m_reflective_operation_exception__new_string.borrow_args(1)
  args.set_string(0, message)
  let made = m_reflective_operation_exception__new_string.invoke_new(args)
  args.drop_locals()
  m_reflective_operation_exception__new_string.release_args()
  match made {
    Some(obj) => ReflectiveOperationException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ReflectiveOperationException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_reflective_operation_exception__new_string_throwable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/ReflectiveOperationException", b"<init>", b"(Ljava/lang/String;Ljava/lang/Throwable;)V",
  false,
)

///|
/// Constructs a new exception with the specified detail message and cause.
/// Docs: <https://developer.android.com/reference/java/lang/ReflectiveOperationException#ReflectiveOperationException(java.lang.String,%20java.lang.Throwable)>
pub fn[T : IsThrowable] ReflectiveOperationException::new_string_throwable(
  message : String,
  cause : T,
) -> ReflectiveOperationException {
  let args = m_reflective_operation_exception__new_string_throwable.borrow_args(
    2,
  )
  args.set_string(0, message)
  let held1 = cause.as_throwable().as_jobject()
  args.set_obj(1, held1)
  let made = m_reflective_operation_exception__new_string_throwable.invoke_new(
    args,
  )
  args.drop_locals()
  m_reflective_operation_exception__new_string_throwable.release_args()
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => ReflectiveOperationException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ReflectiveOperationException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_reflective_operation_exception__new_throwable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/ReflectiveOperationException", b"<init>", b"(Ljava/lang/Throwable;)V",
  false,
)

///|
/// Constructs a new exception with the specified cause and a detail message of `(cause==null ? null : cause.toString())` (which typically contains the class and detail message of `cause`).
/// Docs: <https://developer.android.com/reference/java/lang/ReflectiveOperationException#ReflectiveOperationException(java.lang.Throwable)>
pub fn[T : IsThrowable] ReflectiveOperationException::new_throwable(
  cause : T,
) -> ReflectiveOperationException {
  let made = m_reflective_operation_exception__new_throwable.invoke_new_obj(
    cause.as_throwable().as_jobject(),
  )
  match made {
    Some(obj) => ReflectiveOperationException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ReflectiveOperationException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ReflectiveOperationException::cast(
  obj : T,
) -> ReflectiveOperationException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn ReflectiveOperationException::message(
  self : ReflectiveOperationException,
) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn ReflectiveOperationException::localized_message(
  self : ReflectiveOperationException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn ReflectiveOperationException::cause(
  self : ReflectiveOperationException,
) -> Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : IsThrowable] ReflectiveOperationException::init_cause(
  self : ReflectiveOperationException,
  cause : T?,
) -> Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn ReflectiveOperationException::to_string_(
  self : ReflectiveOperationException,
) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn ReflectiveOperationException::print_stack_trace(
  self : ReflectiveOperationException,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Prints this throwable and its backtrace to the specified print stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace(java.io.PrintStream)>
pub fn ReflectiveOperationException::print_stack_trace_print_stream(
  self : ReflectiveOperationException,
  s : @JniRuntime.JObject,
) -> Unit {
  self.as_throwable().print_stack_trace_print_stream(s)
}

///|
/// Prints this throwable and its backtrace to the specified print writer.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace(java.io.PrintWriter)>
pub fn ReflectiveOperationException::print_stack_trace_print_writer(
  self : ReflectiveOperationException,
  s : @JniRuntime.JObject,
) -> Unit {
  self.as_throwable().print_stack_trace_print_writer(s)
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn ReflectiveOperationException::fill_in_stack_trace(
  self : ReflectiveOperationException,
) -> Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn ReflectiveOperationException::stack_trace(
  self : ReflectiveOperationException,
) -> @JniRuntime.JObjectArray[StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn ReflectiveOperationException::set_stack_trace(
  self : ReflectiveOperationException,
  stack_trace : @JniRuntime.JObjectArray[StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : IsThrowable] ReflectiveOperationException::add_suppressed(
  self : ReflectiveOperationException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn ReflectiveOperationException::suppressed(
  self : ReflectiveOperationException,
) -> @JniRuntime.JObjectArray[Throwable] {
  self.as_throwable().suppressed()
}
