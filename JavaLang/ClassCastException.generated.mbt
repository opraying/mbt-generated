///|
/// Thrown to indicate that the code has attempted to cast an object to a subclass of which it is not an instance.
/// Docs: <https://developer.android.com/reference/java/lang/ClassCastException>
/// java: java.lang.ClassCastException
pub struct ClassCastException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ClassCastException with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ClassCastException with fn from_jobject(obj) {
  ClassCastException(obj)
}

///|
pub impl @JniRuntime.JavaObject for ClassCastException with fn static_class_name() {
  Some(b"java/lang/ClassCastException")
}

///|
pub impl Eq for ClassCastException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ClassCastException with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ClassCastException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ClassCastException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ClassCastException with Eq::{equal, not_equal}

///|
pub extend ClassCastException with Hash::{hash_combine, hash}

///|
pub extend ClassCastException with Show::{output, to_string}

///|
pub impl @debug.Debug for ClassCastException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ClassCastException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ClassCastException with @debug.Debug::{to_repr}

///|
pub(open) trait IsClassCastException {
  fn as_class_cast_exception(Self) -> ClassCastException
}

///|
pub impl IsClassCastException for ClassCastException with fn as_class_cast_exception(
  self,
) {
  self
}

///|
pub extend ClassCastException with IsClassCastException::{
  as_class_cast_exception,
}

///|
pub fn ClassCastException::as_serializable(
  self : ClassCastException,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub impl IsException for ClassCastException with fn as_exception(self) {
  Exception::from_jobject(self.0)
}

///|
pub extend ClassCastException with IsException::{as_exception}

///|
pub impl IsObject for ClassCastException with fn as_object(self) {
  Object::from_jobject(self.0)
}

///|
pub extend ClassCastException with IsObject::{as_object}

///|
pub impl IsRuntimeException for ClassCastException with fn as_runtime_exception(
  self,
) {
  RuntimeException::from_jobject(self.0)
}

///|
pub extend ClassCastException with IsRuntimeException::{as_runtime_exception}

///|
pub impl IsThrowable for ClassCastException with fn as_throwable(self) {
  Throwable::from_jobject(self.0)
}

///|
pub extend ClassCastException with IsThrowable::{as_throwable}

///|
let m_class_cast_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/ClassCastException", b"<init>", b"()V", false,
)

///|
/// Constructs a `ClassCastException` with no detail message.
/// Docs: <https://developer.android.com/reference/java/lang/ClassCastException#ClassCastException()>
pub fn ClassCastException::new() -> ClassCastException {
  let made = m_class_cast_exception__new.invoke_new_0()
  match made {
    Some(obj) => ClassCastException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ClassCastException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_class_cast_exception__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/ClassCastException", b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Constructs a `ClassCastException` with the specified detail message.
/// Docs: <https://developer.android.com/reference/java/lang/ClassCastException#ClassCastException(java.lang.String)>
pub fn ClassCastException::new_string(s : String) -> ClassCastException {
  let args = m_class_cast_exception__new_string.borrow_args(1)
  args.set_string(0, s)
  let made = m_class_cast_exception__new_string.invoke_new(args)
  args.drop_locals()
  m_class_cast_exception__new_string.release_args()
  match made {
    Some(obj) => ClassCastException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ClassCastException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ClassCastException::cast(
  obj : T,
) -> ClassCastException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn ClassCastException::message(self : ClassCastException) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn ClassCastException::localized_message(
  self : ClassCastException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn ClassCastException::cause(self : ClassCastException) -> Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : IsThrowable] ClassCastException::init_cause(
  self : ClassCastException,
  cause : T?,
) -> Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn ClassCastException::to_string_(self : ClassCastException) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn ClassCastException::print_stack_trace(self : ClassCastException) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Prints this throwable and its backtrace to the specified print stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace(java.io.PrintStream)>
pub fn ClassCastException::print_stack_trace_print_stream(
  self : ClassCastException,
  s : @JniRuntime.JObject,
) -> Unit {
  self.as_throwable().print_stack_trace_print_stream(s)
}

///|
/// Prints this throwable and its backtrace to the specified print writer.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace(java.io.PrintWriter)>
pub fn ClassCastException::print_stack_trace_print_writer(
  self : ClassCastException,
  s : @JniRuntime.JObject,
) -> Unit {
  self.as_throwable().print_stack_trace_print_writer(s)
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn ClassCastException::fill_in_stack_trace(
  self : ClassCastException,
) -> Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn ClassCastException::stack_trace(
  self : ClassCastException,
) -> @JniRuntime.JObjectArray[StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn ClassCastException::set_stack_trace(
  self : ClassCastException,
  stack_trace : @JniRuntime.JObjectArray[StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : IsThrowable] ClassCastException::add_suppressed(
  self : ClassCastException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn ClassCastException::suppressed(
  self : ClassCastException,
) -> @JniRuntime.JObjectArray[Throwable] {
  self.as_throwable().suppressed()
}
