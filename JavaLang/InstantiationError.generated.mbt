///|
/// Thrown when an application tries to use the Java `new` construct to instantiate an abstract class or an interface.
/// Docs: <https://developer.android.com/reference/java/lang/InstantiationError>
/// java: java.lang.InstantiationError
pub struct InstantiationError(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for InstantiationError with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for InstantiationError with fn from_jobject(obj) {
  InstantiationError(obj)
}

///|
pub impl @JniRuntime.JavaObject for InstantiationError with fn static_class_name() {
  Some(b"java/lang/InstantiationError")
}

///|
pub impl Eq for InstantiationError with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for InstantiationError with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for InstantiationError with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend InstantiationError with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend InstantiationError with Eq::{equal, not_equal}

///|
pub extend InstantiationError with Hash::{hash_combine, hash}

///|
pub extend InstantiationError with Show::{output, to_string}

///|
pub impl @debug.Debug for InstantiationError with fn to_repr(self) {
  @debug.Repr::opaque_(
    "InstantiationError",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend InstantiationError with @debug.Debug::{to_repr}

///|
pub(open) trait IsInstantiationError {
  fn as_instantiation_error(Self) -> InstantiationError
}

///|
pub impl IsInstantiationError for InstantiationError with fn as_instantiation_error(
  self,
) {
  self
}

///|
pub extend InstantiationError with IsInstantiationError::{
  as_instantiation_error,
}

///|
pub fn InstantiationError::as_serializable(
  self : InstantiationError,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub impl IsJError for InstantiationError with fn as_j_error(self) {
  JError::from_jobject(self.0)
}

///|
pub extend InstantiationError with IsJError::{as_j_error}

///|
pub impl IsIncompatibleClassChangeError for InstantiationError with fn as_incompatible_class_change_error(
  self,
) {
  IncompatibleClassChangeError::from_jobject(self.0)
}

///|
pub extend InstantiationError with IsIncompatibleClassChangeError::{
  as_incompatible_class_change_error,
}

///|
pub impl IsLinkageError for InstantiationError with fn as_linkage_error(self) {
  LinkageError::from_jobject(self.0)
}

///|
pub extend InstantiationError with IsLinkageError::{as_linkage_error}

///|
pub impl IsObject for InstantiationError with fn as_object(self) {
  Object::from_jobject(self.0)
}

///|
pub extend InstantiationError with IsObject::{as_object}

///|
pub impl IsThrowable for InstantiationError with fn as_throwable(self) {
  Throwable::from_jobject(self.0)
}

///|
pub extend InstantiationError with IsThrowable::{as_throwable}

///|
let m_instantiation_error__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/InstantiationError", b"<init>", b"()V", false,
)

///|
/// Constructs an `InstantiationError` with no detail message.
/// Docs: <https://developer.android.com/reference/java/lang/InstantiationError#InstantiationError()>
pub fn InstantiationError::new() -> InstantiationError {
  let made = m_instantiation_error__new.invoke_new_0()
  match made {
    Some(obj) => InstantiationError::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      InstantiationError::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_instantiation_error__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/InstantiationError", b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Constructs an `InstantiationError` with the specified detail message.
/// Docs: <https://developer.android.com/reference/java/lang/InstantiationError#InstantiationError(java.lang.String)>
pub fn InstantiationError::new_string(s : String) -> InstantiationError {
  let args = m_instantiation_error__new_string.borrow_args(1)
  args.set_string(0, s)
  let made = m_instantiation_error__new_string.invoke_new(args)
  args.drop_locals()
  m_instantiation_error__new_string.release_args()
  match made {
    Some(obj) => InstantiationError::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      InstantiationError::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] InstantiationError::cast(
  obj : T,
) -> InstantiationError? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn InstantiationError::message(self : InstantiationError) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn InstantiationError::localized_message(
  self : InstantiationError,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn InstantiationError::cause(self : InstantiationError) -> Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : IsThrowable] InstantiationError::init_cause(
  self : InstantiationError,
  cause : T?,
) -> Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn InstantiationError::to_string_(self : InstantiationError) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn InstantiationError::print_stack_trace(self : InstantiationError) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Prints this throwable and its backtrace to the specified print stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace(java.io.PrintStream)>
pub fn InstantiationError::print_stack_trace_print_stream(
  self : InstantiationError,
  s : @JniRuntime.JObject,
) -> Unit {
  self.as_throwable().print_stack_trace_print_stream(s)
}

///|
/// Prints this throwable and its backtrace to the specified print writer.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace(java.io.PrintWriter)>
pub fn InstantiationError::print_stack_trace_print_writer(
  self : InstantiationError,
  s : @JniRuntime.JObject,
) -> Unit {
  self.as_throwable().print_stack_trace_print_writer(s)
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn InstantiationError::fill_in_stack_trace(
  self : InstantiationError,
) -> Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn InstantiationError::stack_trace(
  self : InstantiationError,
) -> @JniRuntime.JObjectArray[StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn InstantiationError::set_stack_trace(
  self : InstantiationError,
  stack_trace : @JniRuntime.JObjectArray[StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : IsThrowable] InstantiationError::add_suppressed(
  self : InstantiationError,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn InstantiationError::suppressed(
  self : InstantiationError,
) -> @JniRuntime.JObjectArray[Throwable] {
  self.as_throwable().suppressed()
}
