///|
/// An IllegalAccessException is thrown when an application tries to reflectively create an instance (other than an array), set or get a field, or invoke a method, but the currently executing
/// Docs: <https://developer.android.com/reference/java/lang/IllegalAccessException>
/// java: java.lang.IllegalAccessException
pub struct IllegalAccessException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for IllegalAccessException with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for IllegalAccessException with fn from_jobject(
  obj,
) {
  IllegalAccessException(obj)
}

///|
pub impl @JniRuntime.JavaObject for IllegalAccessException with fn static_class_name() {
  Some(b"java/lang/IllegalAccessException")
}

///|
pub impl Eq for IllegalAccessException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for IllegalAccessException with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for IllegalAccessException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend IllegalAccessException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend IllegalAccessException with Eq::{equal, not_equal}

///|
pub extend IllegalAccessException with Hash::{hash_combine, hash}

///|
pub extend IllegalAccessException with Show::{output, to_string}

///|
pub impl @debug.Debug for IllegalAccessException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "IllegalAccessException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend IllegalAccessException with @debug.Debug::{to_repr}

///|
pub(open) trait IsIllegalAccessException {
  fn as_illegal_access_exception(Self) -> IllegalAccessException
}

///|
pub impl IsIllegalAccessException for IllegalAccessException with fn as_illegal_access_exception(
  self,
) {
  self
}

///|
pub extend IllegalAccessException with IsIllegalAccessException::{
  as_illegal_access_exception,
}

///|
pub fn IllegalAccessException::as_serializable(
  self : IllegalAccessException,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub impl IsException for IllegalAccessException with fn as_exception(self) {
  Exception::from_jobject(self.0)
}

///|
pub extend IllegalAccessException with IsException::{as_exception}

///|
pub impl IsObject for IllegalAccessException with fn as_object(self) {
  Object::from_jobject(self.0)
}

///|
pub extend IllegalAccessException with IsObject::{as_object}

///|
pub impl IsReflectiveOperationException for IllegalAccessException with fn as_reflective_operation_exception(
  self,
) {
  ReflectiveOperationException::from_jobject(self.0)
}

///|
pub extend IllegalAccessException with IsReflectiveOperationException::{
  as_reflective_operation_exception,
}

///|
pub impl IsThrowable for IllegalAccessException with fn as_throwable(self) {
  Throwable::from_jobject(self.0)
}

///|
pub extend IllegalAccessException with IsThrowable::{as_throwable}

///|
let m_illegal_access_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/IllegalAccessException", b"<init>", b"()V", false,
)

///|
/// Constructs an `IllegalAccessException` without a detail message.
/// Docs: <https://developer.android.com/reference/java/lang/IllegalAccessException#IllegalAccessException()>
pub fn IllegalAccessException::new() -> IllegalAccessException {
  let made = m_illegal_access_exception__new.invoke_new_0()
  match made {
    Some(obj) => IllegalAccessException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      IllegalAccessException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_illegal_access_exception__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/IllegalAccessException", b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Constructs an `IllegalAccessException` with a detail message.
/// Docs: <https://developer.android.com/reference/java/lang/IllegalAccessException#IllegalAccessException(java.lang.String)>
pub fn IllegalAccessException::new_string(s : String) -> IllegalAccessException {
  let args = m_illegal_access_exception__new_string.borrow_args(1)
  args.set_string(0, s)
  let made = m_illegal_access_exception__new_string.invoke_new(args)
  args.drop_locals()
  m_illegal_access_exception__new_string.release_args()
  match made {
    Some(obj) => IllegalAccessException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      IllegalAccessException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] IllegalAccessException::cast(
  obj : T,
) -> IllegalAccessException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn IllegalAccessException::message(
  self : IllegalAccessException,
) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn IllegalAccessException::localized_message(
  self : IllegalAccessException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn IllegalAccessException::cause(
  self : IllegalAccessException,
) -> Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : IsThrowable] IllegalAccessException::init_cause(
  self : IllegalAccessException,
  cause : T?,
) -> Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn IllegalAccessException::to_string_(
  self : IllegalAccessException,
) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn IllegalAccessException::print_stack_trace(
  self : IllegalAccessException,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Prints this throwable and its backtrace to the specified print stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace(java.io.PrintStream)>
pub fn IllegalAccessException::print_stack_trace_print_stream(
  self : IllegalAccessException,
  s : @JniRuntime.JObject,
) -> Unit {
  self.as_throwable().print_stack_trace_print_stream(s)
}

///|
/// Prints this throwable and its backtrace to the specified print writer.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace(java.io.PrintWriter)>
pub fn IllegalAccessException::print_stack_trace_print_writer(
  self : IllegalAccessException,
  s : @JniRuntime.JObject,
) -> Unit {
  self.as_throwable().print_stack_trace_print_writer(s)
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn IllegalAccessException::fill_in_stack_trace(
  self : IllegalAccessException,
) -> Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn IllegalAccessException::stack_trace(
  self : IllegalAccessException,
) -> @JniRuntime.JObjectArray[StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn IllegalAccessException::set_stack_trace(
  self : IllegalAccessException,
  stack_trace : @JniRuntime.JObjectArray[StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : IsThrowable] IllegalAccessException::add_suppressed(
  self : IllegalAccessException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn IllegalAccessException::suppressed(
  self : IllegalAccessException,
) -> @JniRuntime.JObjectArray[Throwable] {
  self.as_throwable().suppressed()
}
