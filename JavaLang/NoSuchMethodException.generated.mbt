///|
/// Thrown when a particular method cannot be found.
/// Docs: <https://developer.android.com/reference/java/lang/NoSuchMethodException>
/// java: java.lang.NoSuchMethodException
pub struct NoSuchMethodException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for NoSuchMethodException with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for NoSuchMethodException with fn from_jobject(
  obj,
) {
  NoSuchMethodException(obj)
}

///|
pub impl @JniRuntime.JavaObject for NoSuchMethodException with fn static_class_name() {
  Some(b"java/lang/NoSuchMethodException")
}

///|
pub impl Eq for NoSuchMethodException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for NoSuchMethodException with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for NoSuchMethodException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend NoSuchMethodException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend NoSuchMethodException with Eq::{equal, not_equal}

///|
pub extend NoSuchMethodException with Hash::{hash_combine, hash}

///|
pub extend NoSuchMethodException with Show::{output, to_string}

///|
pub impl @debug.Debug for NoSuchMethodException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "NoSuchMethodException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend NoSuchMethodException with @debug.Debug::{to_repr}

///|
pub(open) trait IsNoSuchMethodException {
  fn as_no_such_method_exception(Self) -> NoSuchMethodException
}

///|
pub impl IsNoSuchMethodException for NoSuchMethodException with fn as_no_such_method_exception(
  self,
) {
  self
}

///|
pub extend NoSuchMethodException with IsNoSuchMethodException::{
  as_no_such_method_exception,
}

///|
pub fn NoSuchMethodException::as_serializable(
  self : NoSuchMethodException,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub impl IsException for NoSuchMethodException with fn as_exception(self) {
  Exception::from_jobject(self.0)
}

///|
pub extend NoSuchMethodException with IsException::{as_exception}

///|
pub impl IsObject for NoSuchMethodException with fn as_object(self) {
  Object::from_jobject(self.0)
}

///|
pub extend NoSuchMethodException with IsObject::{as_object}

///|
pub impl IsReflectiveOperationException for NoSuchMethodException with fn as_reflective_operation_exception(
  self,
) {
  ReflectiveOperationException::from_jobject(self.0)
}

///|
pub extend NoSuchMethodException with IsReflectiveOperationException::{
  as_reflective_operation_exception,
}

///|
pub impl IsThrowable for NoSuchMethodException with fn as_throwable(self) {
  Throwable::from_jobject(self.0)
}

///|
pub extend NoSuchMethodException with IsThrowable::{as_throwable}

///|
let m_no_such_method_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/NoSuchMethodException", b"<init>", b"()V", false,
)

///|
/// Constructs a `NoSuchMethodException` without a detail message.
/// Docs: <https://developer.android.com/reference/java/lang/NoSuchMethodException#NoSuchMethodException()>
pub fn NoSuchMethodException::new() -> NoSuchMethodException {
  let made = m_no_such_method_exception__new.invoke_new_0()
  match made {
    Some(obj) => NoSuchMethodException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      NoSuchMethodException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_no_such_method_exception__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/NoSuchMethodException", b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Constructs a `NoSuchMethodException` with a detail message.
/// Docs: <https://developer.android.com/reference/java/lang/NoSuchMethodException#NoSuchMethodException(java.lang.String)>
pub fn NoSuchMethodException::new_string(s : String) -> NoSuchMethodException {
  let args = m_no_such_method_exception__new_string.borrow_args(1)
  args.set_string(0, s)
  let made = m_no_such_method_exception__new_string.invoke_new(args)
  args.drop_locals()
  m_no_such_method_exception__new_string.release_args()
  match made {
    Some(obj) => NoSuchMethodException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      NoSuchMethodException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] NoSuchMethodException::cast(
  obj : T,
) -> NoSuchMethodException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn NoSuchMethodException::message(self : NoSuchMethodException) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn NoSuchMethodException::localized_message(
  self : NoSuchMethodException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn NoSuchMethodException::cause(self : NoSuchMethodException) -> Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : IsThrowable] NoSuchMethodException::init_cause(
  self : NoSuchMethodException,
  cause : T?,
) -> Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn NoSuchMethodException::to_string_(
  self : NoSuchMethodException,
) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn NoSuchMethodException::print_stack_trace(
  self : NoSuchMethodException,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Prints this throwable and its backtrace to the specified print stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace(java.io.PrintStream)>
pub fn NoSuchMethodException::print_stack_trace_print_stream(
  self : NoSuchMethodException,
  s : @JniRuntime.JObject,
) -> Unit {
  self.as_throwable().print_stack_trace_print_stream(s)
}

///|
/// Prints this throwable and its backtrace to the specified print writer.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace(java.io.PrintWriter)>
pub fn NoSuchMethodException::print_stack_trace_print_writer(
  self : NoSuchMethodException,
  s : @JniRuntime.JObject,
) -> Unit {
  self.as_throwable().print_stack_trace_print_writer(s)
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn NoSuchMethodException::fill_in_stack_trace(
  self : NoSuchMethodException,
) -> Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn NoSuchMethodException::stack_trace(
  self : NoSuchMethodException,
) -> @JniRuntime.JObjectArray[StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn NoSuchMethodException::set_stack_trace(
  self : NoSuchMethodException,
  stack_trace : @JniRuntime.JObjectArray[StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : IsThrowable] NoSuchMethodException::add_suppressed(
  self : NoSuchMethodException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn NoSuchMethodException::suppressed(
  self : NoSuchMethodException,
) -> @JniRuntime.JObjectArray[Throwable] {
  self.as_throwable().suppressed()
}
