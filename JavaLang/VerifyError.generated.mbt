///|
/// Thrown when the "verifier" detects that a class file, though well formed, contains some sort of internal inconsistency or security problem.
/// Docs: <https://developer.android.com/reference/java/lang/VerifyError>
/// java: java.lang.VerifyError
pub struct VerifyError(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for VerifyError with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for VerifyError with fn from_jobject(obj) {
  VerifyError(obj)
}

///|
pub impl @JniRuntime.JavaObject for VerifyError with fn static_class_name() {
  Some(b"java/lang/VerifyError")
}

///|
pub impl Eq for VerifyError with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for VerifyError with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for VerifyError with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend VerifyError with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend VerifyError with Eq::{equal, not_equal}

///|
pub extend VerifyError with Hash::{hash_combine, hash}

///|
pub extend VerifyError with Show::{output, to_string}

///|
pub impl @debug.Debug for VerifyError with fn to_repr(self) {
  @debug.Repr::opaque_("VerifyError", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend VerifyError with @debug.Debug::{to_repr}

///|
pub(open) trait IsVerifyError {
  fn as_verify_error(Self) -> VerifyError
}

///|
pub impl IsVerifyError for VerifyError with fn as_verify_error(self) {
  self
}

///|
pub extend VerifyError with IsVerifyError::{as_verify_error}

///|
pub fn VerifyError::as_serializable(self : VerifyError) -> @JniRuntime.JObject {
  self.0
}

///|
pub impl IsJError for VerifyError with fn as_j_error(self) {
  JError::from_jobject(self.0)
}

///|
pub extend VerifyError with IsJError::{as_j_error}

///|
pub impl IsLinkageError for VerifyError with fn as_linkage_error(self) {
  LinkageError::from_jobject(self.0)
}

///|
pub extend VerifyError with IsLinkageError::{as_linkage_error}

///|
pub impl IsObject for VerifyError with fn as_object(self) {
  Object::from_jobject(self.0)
}

///|
pub extend VerifyError with IsObject::{as_object}

///|
pub impl IsThrowable for VerifyError with fn as_throwable(self) {
  Throwable::from_jobject(self.0)
}

///|
pub extend VerifyError with IsThrowable::{as_throwable}

///|
let m_verify_error__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/VerifyError", b"<init>", b"()V", false,
)

///|
/// Constructs an `VerifyError` with no detail message.
/// Docs: <https://developer.android.com/reference/java/lang/VerifyError#VerifyError()>
pub fn VerifyError::new() -> VerifyError {
  let made = m_verify_error__new.invoke_new_0()
  match made {
    Some(obj) => VerifyError::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      VerifyError::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_verify_error__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/VerifyError", b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Constructs an `VerifyError` with the specified detail message.
/// Docs: <https://developer.android.com/reference/java/lang/VerifyError#VerifyError(java.lang.String)>
pub fn VerifyError::new_string(s : String) -> VerifyError {
  let args = m_verify_error__new_string.borrow_args(1)
  args.set_string(0, s)
  let made = m_verify_error__new_string.invoke_new(args)
  args.drop_locals()
  m_verify_error__new_string.release_args()
  match made {
    Some(obj) => VerifyError::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      VerifyError::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] VerifyError::cast(obj : T) -> VerifyError? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn VerifyError::message(self : VerifyError) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn VerifyError::localized_message(self : VerifyError) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn VerifyError::cause(self : VerifyError) -> Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : IsThrowable] VerifyError::init_cause(
  self : VerifyError,
  cause : T?,
) -> Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn VerifyError::to_string_(self : VerifyError) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn VerifyError::print_stack_trace(self : VerifyError) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Prints this throwable and its backtrace to the specified print stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace(java.io.PrintStream)>
pub fn VerifyError::print_stack_trace_print_stream(
  self : VerifyError,
  s : @JniRuntime.JObject,
) -> Unit {
  self.as_throwable().print_stack_trace_print_stream(s)
}

///|
/// Prints this throwable and its backtrace to the specified print writer.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace(java.io.PrintWriter)>
pub fn VerifyError::print_stack_trace_print_writer(
  self : VerifyError,
  s : @JniRuntime.JObject,
) -> Unit {
  self.as_throwable().print_stack_trace_print_writer(s)
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn VerifyError::fill_in_stack_trace(self : VerifyError) -> Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn VerifyError::stack_trace(
  self : VerifyError,
) -> @JniRuntime.JObjectArray[StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn VerifyError::set_stack_trace(
  self : VerifyError,
  stack_trace : @JniRuntime.JObjectArray[StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : IsThrowable] VerifyError::add_suppressed(
  self : VerifyError,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn VerifyError::suppressed(
  self : VerifyError,
) -> @JniRuntime.JObjectArray[Throwable] {
  self.as_throwable().suppressed()
}
