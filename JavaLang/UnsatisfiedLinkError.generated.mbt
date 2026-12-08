///|
/// Thrown if the Java Virtual Machine cannot find an appropriate native-language definition of a method declared `native`.
/// Docs: <https://developer.android.com/reference/java/lang/UnsatisfiedLinkError>
/// java: java.lang.UnsatisfiedLinkError
pub struct UnsatisfiedLinkError(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for UnsatisfiedLinkError with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for UnsatisfiedLinkError with fn from_jobject(
  obj,
) {
  UnsatisfiedLinkError(obj)
}

///|
pub impl @JniRuntime.JavaObject for UnsatisfiedLinkError with fn static_class_name() {
  Some(b"java/lang/UnsatisfiedLinkError")
}

///|
pub impl Eq for UnsatisfiedLinkError with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for UnsatisfiedLinkError with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for UnsatisfiedLinkError with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend UnsatisfiedLinkError with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend UnsatisfiedLinkError with Eq::{equal, not_equal}

///|
pub extend UnsatisfiedLinkError with Hash::{hash_combine, hash}

///|
pub extend UnsatisfiedLinkError with Show::{output, to_string}

///|
pub impl @debug.Debug for UnsatisfiedLinkError with fn to_repr(self) {
  @debug.Repr::opaque_(
    "UnsatisfiedLinkError",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend UnsatisfiedLinkError with @debug.Debug::{to_repr}

///|
pub(open) trait IsUnsatisfiedLinkError {
  fn as_unsatisfied_link_error(Self) -> UnsatisfiedLinkError
}

///|
pub impl IsUnsatisfiedLinkError for UnsatisfiedLinkError with fn as_unsatisfied_link_error(
  self,
) {
  self
}

///|
pub extend UnsatisfiedLinkError with IsUnsatisfiedLinkError::{
  as_unsatisfied_link_error,
}

///|
pub fn UnsatisfiedLinkError::as_serializable(
  self : UnsatisfiedLinkError,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub impl IsJError for UnsatisfiedLinkError with fn as_j_error(self) {
  JError::from_jobject(self.0)
}

///|
pub extend UnsatisfiedLinkError with IsJError::{as_j_error}

///|
pub impl IsLinkageError for UnsatisfiedLinkError with fn as_linkage_error(self) {
  LinkageError::from_jobject(self.0)
}

///|
pub extend UnsatisfiedLinkError with IsLinkageError::{as_linkage_error}

///|
pub impl IsObject for UnsatisfiedLinkError with fn as_object(self) {
  Object::from_jobject(self.0)
}

///|
pub extend UnsatisfiedLinkError with IsObject::{as_object}

///|
pub impl IsThrowable for UnsatisfiedLinkError with fn as_throwable(self) {
  Throwable::from_jobject(self.0)
}

///|
pub extend UnsatisfiedLinkError with IsThrowable::{as_throwable}

///|
let m_unsatisfied_link_error__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/UnsatisfiedLinkError", b"<init>", b"()V", false,
)

///|
/// Constructs an `UnsatisfiedLinkError` with no detail message.
/// Docs: <https://developer.android.com/reference/java/lang/UnsatisfiedLinkError#UnsatisfiedLinkError()>
pub fn UnsatisfiedLinkError::new() -> UnsatisfiedLinkError {
  let made = m_unsatisfied_link_error__new.invoke_new_0()
  match made {
    Some(obj) => UnsatisfiedLinkError::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      UnsatisfiedLinkError::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_unsatisfied_link_error__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/UnsatisfiedLinkError", b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Constructs an `UnsatisfiedLinkError` with the specified detail message.
/// Docs: <https://developer.android.com/reference/java/lang/UnsatisfiedLinkError#UnsatisfiedLinkError(java.lang.String)>
pub fn UnsatisfiedLinkError::new_string(s : String) -> UnsatisfiedLinkError {
  let args = m_unsatisfied_link_error__new_string.borrow_args(1)
  args.set_string(0, s)
  let made = m_unsatisfied_link_error__new_string.invoke_new(args)
  args.drop_locals()
  m_unsatisfied_link_error__new_string.release_args()
  match made {
    Some(obj) => UnsatisfiedLinkError::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      UnsatisfiedLinkError::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] UnsatisfiedLinkError::cast(
  obj : T,
) -> UnsatisfiedLinkError? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn UnsatisfiedLinkError::message(self : UnsatisfiedLinkError) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn UnsatisfiedLinkError::localized_message(
  self : UnsatisfiedLinkError,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn UnsatisfiedLinkError::cause(self : UnsatisfiedLinkError) -> Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : IsThrowable] UnsatisfiedLinkError::init_cause(
  self : UnsatisfiedLinkError,
  cause : T?,
) -> Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn UnsatisfiedLinkError::to_string_(self : UnsatisfiedLinkError) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn UnsatisfiedLinkError::print_stack_trace(
  self : UnsatisfiedLinkError,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Prints this throwable and its backtrace to the specified print stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace(java.io.PrintStream)>
pub fn UnsatisfiedLinkError::print_stack_trace_print_stream(
  self : UnsatisfiedLinkError,
  s : @JniRuntime.JObject,
) -> Unit {
  self.as_throwable().print_stack_trace_print_stream(s)
}

///|
/// Prints this throwable and its backtrace to the specified print writer.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace(java.io.PrintWriter)>
pub fn UnsatisfiedLinkError::print_stack_trace_print_writer(
  self : UnsatisfiedLinkError,
  s : @JniRuntime.JObject,
) -> Unit {
  self.as_throwable().print_stack_trace_print_writer(s)
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn UnsatisfiedLinkError::fill_in_stack_trace(
  self : UnsatisfiedLinkError,
) -> Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn UnsatisfiedLinkError::stack_trace(
  self : UnsatisfiedLinkError,
) -> @JniRuntime.JObjectArray[StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn UnsatisfiedLinkError::set_stack_trace(
  self : UnsatisfiedLinkError,
  stack_trace : @JniRuntime.JObjectArray[StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : IsThrowable] UnsatisfiedLinkError::add_suppressed(
  self : UnsatisfiedLinkError,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn UnsatisfiedLinkError::suppressed(
  self : UnsatisfiedLinkError,
) -> @JniRuntime.JObjectArray[Throwable] {
  self.as_throwable().suppressed()
}
