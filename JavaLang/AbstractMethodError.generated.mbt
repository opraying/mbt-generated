///|
/// Thrown when an application tries to call an abstract method.
/// Docs: <https://developer.android.com/reference/java/lang/AbstractMethodError>
/// java: java.lang.AbstractMethodError
pub struct AbstractMethodError(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AbstractMethodError with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AbstractMethodError with fn from_jobject(
  obj,
) {
  AbstractMethodError(obj)
}

///|
pub impl @JniRuntime.JavaObject for AbstractMethodError with fn static_class_name() {
  Some(b"java/lang/AbstractMethodError")
}

///|
pub impl Eq for AbstractMethodError with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AbstractMethodError with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AbstractMethodError with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AbstractMethodError with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AbstractMethodError with Eq::{equal, not_equal}

///|
pub extend AbstractMethodError with Hash::{hash_combine, hash}

///|
pub extend AbstractMethodError with Show::{output, to_string}

///|
pub impl @debug.Debug for AbstractMethodError with fn to_repr(self) {
  @debug.Repr::opaque_(
    "AbstractMethodError",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AbstractMethodError with @debug.Debug::{to_repr}

///|
pub(open) trait IsAbstractMethodError {
  fn as_abstract_method_error(Self) -> AbstractMethodError
}

///|
pub impl IsAbstractMethodError for AbstractMethodError with fn as_abstract_method_error(
  self,
) {
  self
}

///|
pub extend AbstractMethodError with IsAbstractMethodError::{
  as_abstract_method_error,
}

///|
pub fn AbstractMethodError::as_serializable(
  self : AbstractMethodError,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub impl IsJError for AbstractMethodError with fn as_j_error(self) {
  JError::from_jobject(self.0)
}

///|
pub extend AbstractMethodError with IsJError::{as_j_error}

///|
pub impl IsIncompatibleClassChangeError for AbstractMethodError with fn as_incompatible_class_change_error(
  self,
) {
  IncompatibleClassChangeError::from_jobject(self.0)
}

///|
pub extend AbstractMethodError with IsIncompatibleClassChangeError::{
  as_incompatible_class_change_error,
}

///|
pub impl IsLinkageError for AbstractMethodError with fn as_linkage_error(self) {
  LinkageError::from_jobject(self.0)
}

///|
pub extend AbstractMethodError with IsLinkageError::{as_linkage_error}

///|
pub impl IsObject for AbstractMethodError with fn as_object(self) {
  Object::from_jobject(self.0)
}

///|
pub extend AbstractMethodError with IsObject::{as_object}

///|
pub impl IsThrowable for AbstractMethodError with fn as_throwable(self) {
  Throwable::from_jobject(self.0)
}

///|
pub extend AbstractMethodError with IsThrowable::{as_throwable}

///|
let m_abstract_method_error__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/AbstractMethodError", b"<init>", b"()V", false,
)

///|
/// Constructs an `AbstractMethodError` with no detail message.
/// Docs: <https://developer.android.com/reference/java/lang/AbstractMethodError#AbstractMethodError()>
pub fn AbstractMethodError::new() -> AbstractMethodError {
  let made = m_abstract_method_error__new.invoke_new_0()
  match made {
    Some(obj) => AbstractMethodError::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AbstractMethodError::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_abstract_method_error__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/AbstractMethodError", b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Constructs an `AbstractMethodError` with the specified detail message.
/// Docs: <https://developer.android.com/reference/java/lang/AbstractMethodError#AbstractMethodError(java.lang.String)>
pub fn AbstractMethodError::new_string(s : String) -> AbstractMethodError {
  let args = m_abstract_method_error__new_string.borrow_args(1)
  args.set_string(0, s)
  let made = m_abstract_method_error__new_string.invoke_new(args)
  args.drop_locals()
  m_abstract_method_error__new_string.release_args()
  match made {
    Some(obj) => AbstractMethodError::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AbstractMethodError::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] AbstractMethodError::cast(
  obj : T,
) -> AbstractMethodError? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn AbstractMethodError::message(self : AbstractMethodError) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn AbstractMethodError::localized_message(
  self : AbstractMethodError,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn AbstractMethodError::cause(self : AbstractMethodError) -> Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : IsThrowable] AbstractMethodError::init_cause(
  self : AbstractMethodError,
  cause : T?,
) -> Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn AbstractMethodError::to_string_(self : AbstractMethodError) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn AbstractMethodError::print_stack_trace(
  self : AbstractMethodError,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Prints this throwable and its backtrace to the specified print stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace(java.io.PrintStream)>
pub fn AbstractMethodError::print_stack_trace_print_stream(
  self : AbstractMethodError,
  s : @JniRuntime.JObject,
) -> Unit {
  self.as_throwable().print_stack_trace_print_stream(s)
}

///|
/// Prints this throwable and its backtrace to the specified print writer.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace(java.io.PrintWriter)>
pub fn AbstractMethodError::print_stack_trace_print_writer(
  self : AbstractMethodError,
  s : @JniRuntime.JObject,
) -> Unit {
  self.as_throwable().print_stack_trace_print_writer(s)
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn AbstractMethodError::fill_in_stack_trace(
  self : AbstractMethodError,
) -> Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn AbstractMethodError::stack_trace(
  self : AbstractMethodError,
) -> @JniRuntime.JObjectArray[StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn AbstractMethodError::set_stack_trace(
  self : AbstractMethodError,
  stack_trace : @JniRuntime.JObjectArray[StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : IsThrowable] AbstractMethodError::add_suppressed(
  self : AbstractMethodError,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn AbstractMethodError::suppressed(
  self : AbstractMethodError,
) -> @JniRuntime.JObjectArray[Throwable] {
  self.as_throwable().suppressed()
}
