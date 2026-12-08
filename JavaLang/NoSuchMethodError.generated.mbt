///|
/// Thrown if an application tries to call a specified method of a class (either static or instance), and that class no longer has a definition of that method.
/// Docs: <https://developer.android.com/reference/java/lang/NoSuchMethodError>
/// java: java.lang.NoSuchMethodError
pub struct NoSuchMethodError(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for NoSuchMethodError with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for NoSuchMethodError with fn from_jobject(obj) {
  NoSuchMethodError(obj)
}

///|
pub impl @JniRuntime.JavaObject for NoSuchMethodError with fn static_class_name() {
  Some(b"java/lang/NoSuchMethodError")
}

///|
pub impl Eq for NoSuchMethodError with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for NoSuchMethodError with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for NoSuchMethodError with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend NoSuchMethodError with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend NoSuchMethodError with Eq::{equal, not_equal}

///|
pub extend NoSuchMethodError with Hash::{hash_combine, hash}

///|
pub extend NoSuchMethodError with Show::{output, to_string}

///|
pub impl @debug.Debug for NoSuchMethodError with fn to_repr(self) {
  @debug.Repr::opaque_(
    "NoSuchMethodError",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend NoSuchMethodError with @debug.Debug::{to_repr}

///|
pub(open) trait IsNoSuchMethodError {
  fn as_no_such_method_error(Self) -> NoSuchMethodError
}

///|
pub impl IsNoSuchMethodError for NoSuchMethodError with fn as_no_such_method_error(
  self,
) {
  self
}

///|
pub extend NoSuchMethodError with IsNoSuchMethodError::{as_no_such_method_error}

///|
pub fn NoSuchMethodError::as_serializable(
  self : NoSuchMethodError,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub impl IsJError for NoSuchMethodError with fn as_j_error(self) {
  JError::from_jobject(self.0)
}

///|
pub extend NoSuchMethodError with IsJError::{as_j_error}

///|
pub impl IsIncompatibleClassChangeError for NoSuchMethodError with fn as_incompatible_class_change_error(
  self,
) {
  IncompatibleClassChangeError::from_jobject(self.0)
}

///|
pub extend NoSuchMethodError with IsIncompatibleClassChangeError::{
  as_incompatible_class_change_error,
}

///|
pub impl IsLinkageError for NoSuchMethodError with fn as_linkage_error(self) {
  LinkageError::from_jobject(self.0)
}

///|
pub extend NoSuchMethodError with IsLinkageError::{as_linkage_error}

///|
pub impl IsObject for NoSuchMethodError with fn as_object(self) {
  Object::from_jobject(self.0)
}

///|
pub extend NoSuchMethodError with IsObject::{as_object}

///|
pub impl IsThrowable for NoSuchMethodError with fn as_throwable(self) {
  Throwable::from_jobject(self.0)
}

///|
pub extend NoSuchMethodError with IsThrowable::{as_throwable}

///|
let m_no_such_method_error__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/NoSuchMethodError", b"<init>", b"()V", false,
)

///|
/// Constructs a `NoSuchMethodError` with no detail message.
/// Docs: <https://developer.android.com/reference/java/lang/NoSuchMethodError#NoSuchMethodError()>
pub fn NoSuchMethodError::new() -> NoSuchMethodError {
  let made = m_no_such_method_error__new.invoke_new_0()
  match made {
    Some(obj) => NoSuchMethodError::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      NoSuchMethodError::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_no_such_method_error__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/NoSuchMethodError", b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Constructs a `NoSuchMethodError` with the specified detail message.
/// Docs: <https://developer.android.com/reference/java/lang/NoSuchMethodError#NoSuchMethodError(java.lang.String)>
pub fn NoSuchMethodError::new_string(s : String) -> NoSuchMethodError {
  let args = m_no_such_method_error__new_string.borrow_args(1)
  args.set_string(0, s)
  let made = m_no_such_method_error__new_string.invoke_new(args)
  args.drop_locals()
  m_no_such_method_error__new_string.release_args()
  match made {
    Some(obj) => NoSuchMethodError::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      NoSuchMethodError::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] NoSuchMethodError::cast(
  obj : T,
) -> NoSuchMethodError? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn NoSuchMethodError::message(self : NoSuchMethodError) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn NoSuchMethodError::localized_message(
  self : NoSuchMethodError,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn NoSuchMethodError::cause(self : NoSuchMethodError) -> Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : IsThrowable] NoSuchMethodError::init_cause(
  self : NoSuchMethodError,
  cause : T?,
) -> Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn NoSuchMethodError::to_string_(self : NoSuchMethodError) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn NoSuchMethodError::print_stack_trace(self : NoSuchMethodError) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Prints this throwable and its backtrace to the specified print stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace(java.io.PrintStream)>
pub fn NoSuchMethodError::print_stack_trace_print_stream(
  self : NoSuchMethodError,
  s : @JniRuntime.JObject,
) -> Unit {
  self.as_throwable().print_stack_trace_print_stream(s)
}

///|
/// Prints this throwable and its backtrace to the specified print writer.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace(java.io.PrintWriter)>
pub fn NoSuchMethodError::print_stack_trace_print_writer(
  self : NoSuchMethodError,
  s : @JniRuntime.JObject,
) -> Unit {
  self.as_throwable().print_stack_trace_print_writer(s)
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn NoSuchMethodError::fill_in_stack_trace(
  self : NoSuchMethodError,
) -> Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn NoSuchMethodError::stack_trace(
  self : NoSuchMethodError,
) -> @JniRuntime.JObjectArray[StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn NoSuchMethodError::set_stack_trace(
  self : NoSuchMethodError,
  stack_trace : @JniRuntime.JObjectArray[StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : IsThrowable] NoSuchMethodError::add_suppressed(
  self : NoSuchMethodError,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn NoSuchMethodError::suppressed(
  self : NoSuchMethodError,
) -> @JniRuntime.JObjectArray[Throwable] {
  self.as_throwable().suppressed()
}
