///|
/// Thrown if an application attempts to access or modify a field, or to call a method that it does not have access to.
/// Docs: <https://developer.android.com/reference/java/lang/IllegalAccessError>
/// java: java.lang.IllegalAccessError
pub struct IllegalAccessError(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for IllegalAccessError with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for IllegalAccessError with fn from_jobject(obj) {
  IllegalAccessError(obj)
}

///|
pub impl @JniRuntime.JavaObject for IllegalAccessError with fn static_class_name() {
  Some(b"java/lang/IllegalAccessError")
}

///|
pub impl Eq for IllegalAccessError with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for IllegalAccessError with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for IllegalAccessError with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend IllegalAccessError with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend IllegalAccessError with Eq::{equal, not_equal}

///|
pub extend IllegalAccessError with Hash::{hash_combine, hash}

///|
pub extend IllegalAccessError with Show::{output, to_string}

///|
pub impl @debug.Debug for IllegalAccessError with fn to_repr(self) {
  @debug.Repr::opaque_(
    "IllegalAccessError",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend IllegalAccessError with @debug.Debug::{to_repr}

///|
pub(open) trait IsIllegalAccessError {
  fn as_illegal_access_error(Self) -> IllegalAccessError
}

///|
pub impl IsIllegalAccessError for IllegalAccessError with fn as_illegal_access_error(
  self,
) {
  self
}

///|
pub extend IllegalAccessError with IsIllegalAccessError::{
  as_illegal_access_error,
}

///|
pub fn IllegalAccessError::as_serializable(
  self : IllegalAccessError,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub impl IsJError for IllegalAccessError with fn as_j_error(self) {
  JError::from_jobject(self.0)
}

///|
pub extend IllegalAccessError with IsJError::{as_j_error}

///|
pub impl IsIncompatibleClassChangeError for IllegalAccessError with fn as_incompatible_class_change_error(
  self,
) {
  IncompatibleClassChangeError::from_jobject(self.0)
}

///|
pub extend IllegalAccessError with IsIncompatibleClassChangeError::{
  as_incompatible_class_change_error,
}

///|
pub impl IsLinkageError for IllegalAccessError with fn as_linkage_error(self) {
  LinkageError::from_jobject(self.0)
}

///|
pub extend IllegalAccessError with IsLinkageError::{as_linkage_error}

///|
pub impl IsObject for IllegalAccessError with fn as_object(self) {
  Object::from_jobject(self.0)
}

///|
pub extend IllegalAccessError with IsObject::{as_object}

///|
pub impl IsThrowable for IllegalAccessError with fn as_throwable(self) {
  Throwable::from_jobject(self.0)
}

///|
pub extend IllegalAccessError with IsThrowable::{as_throwable}

///|
let m_illegal_access_error__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/IllegalAccessError", b"<init>", b"()V", false,
)

///|
/// Constructs an `IllegalAccessError` with no detail message.
/// Docs: <https://developer.android.com/reference/java/lang/IllegalAccessError#IllegalAccessError()>
pub fn IllegalAccessError::new() -> IllegalAccessError {
  let made = m_illegal_access_error__new.invoke_new_0()
  match made {
    Some(obj) => IllegalAccessError::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      IllegalAccessError::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_illegal_access_error__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/IllegalAccessError", b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Constructs an `IllegalAccessError` with the specified detail message.
/// Docs: <https://developer.android.com/reference/java/lang/IllegalAccessError#IllegalAccessError(java.lang.String)>
pub fn IllegalAccessError::new_string(s : String) -> IllegalAccessError {
  let args = m_illegal_access_error__new_string.borrow_args(1)
  args.set_string(0, s)
  let made = m_illegal_access_error__new_string.invoke_new(args)
  args.drop_locals()
  m_illegal_access_error__new_string.release_args()
  match made {
    Some(obj) => IllegalAccessError::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      IllegalAccessError::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] IllegalAccessError::cast(
  obj : T,
) -> IllegalAccessError? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn IllegalAccessError::message(self : IllegalAccessError) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn IllegalAccessError::localized_message(
  self : IllegalAccessError,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn IllegalAccessError::cause(self : IllegalAccessError) -> Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : IsThrowable] IllegalAccessError::init_cause(
  self : IllegalAccessError,
  cause : T?,
) -> Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn IllegalAccessError::to_string_(self : IllegalAccessError) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn IllegalAccessError::print_stack_trace(self : IllegalAccessError) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Prints this throwable and its backtrace to the specified print stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace(java.io.PrintStream)>
pub fn IllegalAccessError::print_stack_trace_print_stream(
  self : IllegalAccessError,
  s : @JniRuntime.JObject,
) -> Unit {
  self.as_throwable().print_stack_trace_print_stream(s)
}

///|
/// Prints this throwable and its backtrace to the specified print writer.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace(java.io.PrintWriter)>
pub fn IllegalAccessError::print_stack_trace_print_writer(
  self : IllegalAccessError,
  s : @JniRuntime.JObject,
) -> Unit {
  self.as_throwable().print_stack_trace_print_writer(s)
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn IllegalAccessError::fill_in_stack_trace(
  self : IllegalAccessError,
) -> Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn IllegalAccessError::stack_trace(
  self : IllegalAccessError,
) -> @JniRuntime.JObjectArray[StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn IllegalAccessError::set_stack_trace(
  self : IllegalAccessError,
  stack_trace : @JniRuntime.JObjectArray[StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : IsThrowable] IllegalAccessError::add_suppressed(
  self : IllegalAccessError,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn IllegalAccessError::suppressed(
  self : IllegalAccessError,
) -> @JniRuntime.JObjectArray[Throwable] {
  self.as_throwable().suppressed()
}
