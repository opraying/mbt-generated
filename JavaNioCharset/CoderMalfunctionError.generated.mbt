///|
/// Docs: <https://developer.android.com/reference/java/nio/charset/CoderMalfunctionError>
/// java: java.nio.charset.CoderMalfunctionError
pub struct CoderMalfunctionError(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CoderMalfunctionError with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CoderMalfunctionError with fn from_jobject(
  obj,
) {
  CoderMalfunctionError(obj)
}

///|
pub impl @JniRuntime.JavaObject for CoderMalfunctionError with fn static_class_name() {
  Some(b"java/nio/charset/CoderMalfunctionError")
}

///|
pub impl Eq for CoderMalfunctionError with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CoderMalfunctionError with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CoderMalfunctionError with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CoderMalfunctionError with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CoderMalfunctionError with Eq::{equal, not_equal}

///|
pub extend CoderMalfunctionError with Hash::{hash_combine, hash}

///|
pub extend CoderMalfunctionError with Show::{output, to_string}

///|
pub impl @debug.Debug for CoderMalfunctionError with fn to_repr(self) {
  @debug.Repr::opaque_(
    "CoderMalfunctionError",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CoderMalfunctionError with @debug.Debug::{to_repr}

///|
pub(open) trait IsCoderMalfunctionError {
  fn as_coder_malfunction_error(Self) -> CoderMalfunctionError
}

///|
pub impl IsCoderMalfunctionError for CoderMalfunctionError with fn as_coder_malfunction_error(
  self,
) {
  self
}

///|
pub extend CoderMalfunctionError with IsCoderMalfunctionError::{
  as_coder_malfunction_error,
}

///|
pub fn CoderMalfunctionError::as_serializable(
  self : CoderMalfunctionError,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub impl @JavaLang.IsJError for CoderMalfunctionError with fn as_j_error(self) {
  @JavaLang.JError::from_jobject(self.0)
}

///|
pub extend CoderMalfunctionError with @JavaLang.IsJError::{as_j_error}

///|
pub impl @JavaLang.IsObject for CoderMalfunctionError with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CoderMalfunctionError with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsThrowable for CoderMalfunctionError with fn as_throwable(
  self,
) {
  @JavaLang.Throwable::from_jobject(self.0)
}

///|
pub extend CoderMalfunctionError with @JavaLang.IsThrowable::{as_throwable}

///|
let m_coder_malfunction_error__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/charset/CoderMalfunctionError", b"<init>", b"(Ljava/lang/Exception;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/charset/CoderMalfunctionError#CoderMalfunctionError(java.lang.Exception)>
pub fn[T : @JavaLang.IsException] CoderMalfunctionError::new(
  cause : T,
) -> CoderMalfunctionError {
  let made = m_coder_malfunction_error__new.invoke_new_obj(
    cause.as_exception().as_jobject(),
  )
  match made {
    Some(obj) => CoderMalfunctionError::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      CoderMalfunctionError::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] CoderMalfunctionError::cast(
  obj : T,
) -> CoderMalfunctionError? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn CoderMalfunctionError::message(self : CoderMalfunctionError) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn CoderMalfunctionError::localized_message(
  self : CoderMalfunctionError,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn CoderMalfunctionError::cause(
  self : CoderMalfunctionError,
) -> @JavaLang.Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] CoderMalfunctionError::init_cause(
  self : CoderMalfunctionError,
  cause : T?,
) -> @JavaLang.Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn CoderMalfunctionError::to_string_(
  self : CoderMalfunctionError,
) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn CoderMalfunctionError::print_stack_trace(
  self : CoderMalfunctionError,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Prints this throwable and its backtrace to the specified print stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace(java.io.PrintStream)>
pub fn CoderMalfunctionError::print_stack_trace_print_stream(
  self : CoderMalfunctionError,
  s : @JniRuntime.JObject,
) -> Unit {
  self.as_throwable().print_stack_trace_print_stream(s)
}

///|
/// Prints this throwable and its backtrace to the specified print writer.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace(java.io.PrintWriter)>
pub fn CoderMalfunctionError::print_stack_trace_print_writer(
  self : CoderMalfunctionError,
  s : @JniRuntime.JObject,
) -> Unit {
  self.as_throwable().print_stack_trace_print_writer(s)
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn CoderMalfunctionError::fill_in_stack_trace(
  self : CoderMalfunctionError,
) -> @JavaLang.Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn CoderMalfunctionError::stack_trace(
  self : CoderMalfunctionError,
) -> @JniRuntime.JObjectArray[@JavaLang.StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn CoderMalfunctionError::set_stack_trace(
  self : CoderMalfunctionError,
  stack_trace : @JniRuntime.JObjectArray[@JavaLang.StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] CoderMalfunctionError::add_suppressed(
  self : CoderMalfunctionError,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn CoderMalfunctionError::suppressed(
  self : CoderMalfunctionError,
) -> @JniRuntime.JObjectArray[@JavaLang.Throwable] {
  self.as_throwable().suppressed()
}
