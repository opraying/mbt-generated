///|
/// Thrown when an application tries to create an instance of a class using the `newInstance` method in class `Class`, but the specified class object cannot be instantiated.
/// Docs: <https://developer.android.com/reference/java/lang/InstantiationException>
/// java: java.lang.InstantiationException
pub struct InstantiationException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for InstantiationException with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for InstantiationException with fn from_jobject(
  obj,
) {
  InstantiationException(obj)
}

///|
pub impl @JniRuntime.JavaObject for InstantiationException with fn static_class_name() {
  Some(b"java/lang/InstantiationException")
}

///|
pub impl Eq for InstantiationException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for InstantiationException with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for InstantiationException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend InstantiationException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend InstantiationException with Eq::{equal, not_equal}

///|
pub extend InstantiationException with Hash::{hash_combine, hash}

///|
pub extend InstantiationException with Show::{output, to_string}

///|
pub impl @debug.Debug for InstantiationException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "InstantiationException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend InstantiationException with @debug.Debug::{to_repr}

///|
pub(open) trait IsInstantiationException {
  fn as_instantiation_exception(Self) -> InstantiationException
}

///|
pub impl IsInstantiationException for InstantiationException with fn as_instantiation_exception(
  self,
) {
  self
}

///|
pub extend InstantiationException with IsInstantiationException::{
  as_instantiation_exception,
}

///|
pub fn InstantiationException::as_serializable(
  self : InstantiationException,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub impl IsException for InstantiationException with fn as_exception(self) {
  Exception::from_jobject(self.0)
}

///|
pub extend InstantiationException with IsException::{as_exception}

///|
pub impl IsObject for InstantiationException with fn as_object(self) {
  Object::from_jobject(self.0)
}

///|
pub extend InstantiationException with IsObject::{as_object}

///|
pub impl IsReflectiveOperationException for InstantiationException with fn as_reflective_operation_exception(
  self,
) {
  ReflectiveOperationException::from_jobject(self.0)
}

///|
pub extend InstantiationException with IsReflectiveOperationException::{
  as_reflective_operation_exception,
}

///|
pub impl IsThrowable for InstantiationException with fn as_throwable(self) {
  Throwable::from_jobject(self.0)
}

///|
pub extend InstantiationException with IsThrowable::{as_throwable}

///|
let m_instantiation_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/InstantiationException", b"<init>", b"()V", false,
)

///|
/// Constructs an `InstantiationException` with no detail message.
/// Docs: <https://developer.android.com/reference/java/lang/InstantiationException#InstantiationException()>
pub fn InstantiationException::new() -> InstantiationException {
  let made = m_instantiation_exception__new.invoke_new_0()
  match made {
    Some(obj) => InstantiationException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      InstantiationException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_instantiation_exception__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/InstantiationException", b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Constructs an `InstantiationException` with the specified detail message.
/// Docs: <https://developer.android.com/reference/java/lang/InstantiationException#InstantiationException(java.lang.String)>
pub fn InstantiationException::new_string(s : String) -> InstantiationException {
  let args = m_instantiation_exception__new_string.borrow_args(1)
  args.set_string(0, s)
  let made = m_instantiation_exception__new_string.invoke_new(args)
  args.drop_locals()
  m_instantiation_exception__new_string.release_args()
  match made {
    Some(obj) => InstantiationException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      InstantiationException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] InstantiationException::cast(
  obj : T,
) -> InstantiationException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn InstantiationException::message(
  self : InstantiationException,
) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn InstantiationException::localized_message(
  self : InstantiationException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn InstantiationException::cause(
  self : InstantiationException,
) -> Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : IsThrowable] InstantiationException::init_cause(
  self : InstantiationException,
  cause : T?,
) -> Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn InstantiationException::to_string_(
  self : InstantiationException,
) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn InstantiationException::print_stack_trace(
  self : InstantiationException,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Prints this throwable and its backtrace to the specified print stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace(java.io.PrintStream)>
pub fn InstantiationException::print_stack_trace_print_stream(
  self : InstantiationException,
  s : @JniRuntime.JObject,
) -> Unit {
  self.as_throwable().print_stack_trace_print_stream(s)
}

///|
/// Prints this throwable and its backtrace to the specified print writer.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace(java.io.PrintWriter)>
pub fn InstantiationException::print_stack_trace_print_writer(
  self : InstantiationException,
  s : @JniRuntime.JObject,
) -> Unit {
  self.as_throwable().print_stack_trace_print_writer(s)
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn InstantiationException::fill_in_stack_trace(
  self : InstantiationException,
) -> Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn InstantiationException::stack_trace(
  self : InstantiationException,
) -> @JniRuntime.JObjectArray[StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn InstantiationException::set_stack_trace(
  self : InstantiationException,
  stack_trace : @JniRuntime.JObjectArray[StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : IsThrowable] InstantiationException::add_suppressed(
  self : InstantiationException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn InstantiationException::suppressed(
  self : InstantiationException,
) -> @JniRuntime.JObjectArray[Throwable] {
  self.as_throwable().suppressed()
}
