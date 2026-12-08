///|
/// Signals that an unexpected exception has occurred in a static initializer.
/// Docs: <https://developer.android.com/reference/java/lang/ExceptionInInitializerError>
/// java: java.lang.ExceptionInInitializerError
pub struct ExceptionInInitializerError(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ExceptionInInitializerError with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ExceptionInInitializerError with fn from_jobject(
  obj,
) {
  ExceptionInInitializerError(obj)
}

///|
pub impl @JniRuntime.JavaObject for ExceptionInInitializerError with fn static_class_name() {
  Some(b"java/lang/ExceptionInInitializerError")
}

///|
pub impl Eq for ExceptionInInitializerError with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ExceptionInInitializerError with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ExceptionInInitializerError with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ExceptionInInitializerError with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ExceptionInInitializerError with Eq::{equal, not_equal}

///|
pub extend ExceptionInInitializerError with Hash::{hash_combine, hash}

///|
pub extend ExceptionInInitializerError with Show::{output, to_string}

///|
pub impl @debug.Debug for ExceptionInInitializerError with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ExceptionInInitializerError",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ExceptionInInitializerError with @debug.Debug::{to_repr}

///|
pub(open) trait IsExceptionInInitializerError {
  fn as_exception_in_initializer_error(Self) -> ExceptionInInitializerError
}

///|
pub impl IsExceptionInInitializerError for ExceptionInInitializerError with fn as_exception_in_initializer_error(
  self,
) {
  self
}

///|
pub extend ExceptionInInitializerError with IsExceptionInInitializerError::{
  as_exception_in_initializer_error,
}

///|
pub fn ExceptionInInitializerError::as_serializable(
  self : ExceptionInInitializerError,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub impl IsJError for ExceptionInInitializerError with fn as_j_error(self) {
  JError::from_jobject(self.0)
}

///|
pub extend ExceptionInInitializerError with IsJError::{as_j_error}

///|
pub impl IsLinkageError for ExceptionInInitializerError with fn as_linkage_error(
  self,
) {
  LinkageError::from_jobject(self.0)
}

///|
pub extend ExceptionInInitializerError with IsLinkageError::{as_linkage_error}

///|
pub impl IsObject for ExceptionInInitializerError with fn as_object(self) {
  Object::from_jobject(self.0)
}

///|
pub extend ExceptionInInitializerError with IsObject::{as_object}

///|
pub impl IsThrowable for ExceptionInInitializerError with fn as_throwable(self) {
  Throwable::from_jobject(self.0)
}

///|
pub extend ExceptionInInitializerError with IsThrowable::{as_throwable}

///|
let m_exception_in_initializer_error__exception : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/ExceptionInInitializerError", b"getException", b"()Ljava/lang/Throwable;",
  false,
)

///|
/// Returns the exception that occurred during a static initialization that caused this error to be created.
/// Docs: <https://developer.android.com/reference/java/lang/ExceptionInInitializerError#getException()>
pub fn ExceptionInInitializerError::exception(
  self : ExceptionInInitializerError,
) -> Throwable? {
  let value = m_exception_in_initializer_error__exception.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Throwable::from_jobject(obj))
  }
}

///|
let m_exception_in_initializer_error__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/ExceptionInInitializerError", b"<init>", b"()V", false,
)

///|
/// Constructs an `ExceptionInInitializerError` with `null` as its detail message string and with no saved throwable object.
/// Docs: <https://developer.android.com/reference/java/lang/ExceptionInInitializerError#ExceptionInInitializerError()>
pub fn ExceptionInInitializerError::new() -> ExceptionInInitializerError {
  let made = m_exception_in_initializer_error__new.invoke_new_0()
  match made {
    Some(obj) => ExceptionInInitializerError::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ExceptionInInitializerError::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_exception_in_initializer_error__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/ExceptionInInitializerError", b"<init>", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Constructs an `ExceptionInInitializerError` with the specified detail message string.
/// Docs: <https://developer.android.com/reference/java/lang/ExceptionInInitializerError#ExceptionInInitializerError(java.lang.String)>
pub fn ExceptionInInitializerError::new_string(
  s : String,
) -> ExceptionInInitializerError {
  let args = m_exception_in_initializer_error__new_string.borrow_args(1)
  args.set_string(0, s)
  let made = m_exception_in_initializer_error__new_string.invoke_new(args)
  args.drop_locals()
  m_exception_in_initializer_error__new_string.release_args()
  match made {
    Some(obj) => ExceptionInInitializerError::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ExceptionInInitializerError::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_exception_in_initializer_error__new_throwable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/ExceptionInInitializerError", b"<init>", b"(Ljava/lang/Throwable;)V",
  false,
)

///|
/// Constructs a new `ExceptionInInitializerError` class by saving a reference to the `Throwable` object thrown for later retrieval by the `#getException()` method.
/// Docs: <https://developer.android.com/reference/java/lang/ExceptionInInitializerError#ExceptionInInitializerError(java.lang.Throwable)>
pub fn[T : IsThrowable] ExceptionInInitializerError::new_throwable(
  thrown : T,
) -> ExceptionInInitializerError {
  let made = m_exception_in_initializer_error__new_throwable.invoke_new_obj(
    thrown.as_throwable().as_jobject(),
  )
  match made {
    Some(obj) => ExceptionInInitializerError::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ExceptionInInitializerError::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ExceptionInInitializerError::cast(
  obj : T,
) -> ExceptionInInitializerError? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn ExceptionInInitializerError::message(
  self : ExceptionInInitializerError,
) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn ExceptionInInitializerError::localized_message(
  self : ExceptionInInitializerError,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn ExceptionInInitializerError::cause(
  self : ExceptionInInitializerError,
) -> Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : IsThrowable] ExceptionInInitializerError::init_cause(
  self : ExceptionInInitializerError,
  cause : T?,
) -> Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn ExceptionInInitializerError::to_string_(
  self : ExceptionInInitializerError,
) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn ExceptionInInitializerError::print_stack_trace(
  self : ExceptionInInitializerError,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Prints this throwable and its backtrace to the specified print stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace(java.io.PrintStream)>
pub fn ExceptionInInitializerError::print_stack_trace_print_stream(
  self : ExceptionInInitializerError,
  s : @JniRuntime.JObject,
) -> Unit {
  self.as_throwable().print_stack_trace_print_stream(s)
}

///|
/// Prints this throwable and its backtrace to the specified print writer.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace(java.io.PrintWriter)>
pub fn ExceptionInInitializerError::print_stack_trace_print_writer(
  self : ExceptionInInitializerError,
  s : @JniRuntime.JObject,
) -> Unit {
  self.as_throwable().print_stack_trace_print_writer(s)
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn ExceptionInInitializerError::fill_in_stack_trace(
  self : ExceptionInInitializerError,
) -> Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn ExceptionInInitializerError::stack_trace(
  self : ExceptionInInitializerError,
) -> @JniRuntime.JObjectArray[StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn ExceptionInInitializerError::set_stack_trace(
  self : ExceptionInInitializerError,
  stack_trace : @JniRuntime.JObjectArray[StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : IsThrowable] ExceptionInInitializerError::add_suppressed(
  self : ExceptionInInitializerError,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn ExceptionInInitializerError::suppressed(
  self : ExceptionInInitializerError,
) -> @JniRuntime.JObjectArray[Throwable] {
  self.as_throwable().suppressed()
}
