///|
/// Thrown if an application tries to access or modify a specified field of an object, and that object no longer has that field.
/// Docs: <https://developer.android.com/reference/java/lang/NoSuchFieldError>
/// java: java.lang.NoSuchFieldError
pub struct NoSuchFieldError(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for NoSuchFieldError with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for NoSuchFieldError with fn from_jobject(obj) {
  NoSuchFieldError(obj)
}

///|
pub impl @JniRuntime.JavaObject for NoSuchFieldError with fn static_class_name() {
  Some(b"java/lang/NoSuchFieldError")
}

///|
pub impl Eq for NoSuchFieldError with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for NoSuchFieldError with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for NoSuchFieldError with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend NoSuchFieldError with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend NoSuchFieldError with Eq::{equal, not_equal}

///|
pub extend NoSuchFieldError with Hash::{hash_combine, hash}

///|
pub extend NoSuchFieldError with Show::{output, to_string}

///|
pub impl @debug.Debug for NoSuchFieldError with fn to_repr(self) {
  @debug.Repr::opaque_(
    "NoSuchFieldError",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend NoSuchFieldError with @debug.Debug::{to_repr}

///|
pub(open) trait IsNoSuchFieldError {
  fn as_no_such_field_error(Self) -> NoSuchFieldError
}

///|
pub impl IsNoSuchFieldError for NoSuchFieldError with fn as_no_such_field_error(
  self,
) {
  self
}

///|
pub extend NoSuchFieldError with IsNoSuchFieldError::{as_no_such_field_error}

///|
pub fn NoSuchFieldError::as_serializable(
  self : NoSuchFieldError,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub impl IsJError for NoSuchFieldError with fn as_j_error(self) {
  JError::from_jobject(self.0)
}

///|
pub extend NoSuchFieldError with IsJError::{as_j_error}

///|
pub impl IsIncompatibleClassChangeError for NoSuchFieldError with fn as_incompatible_class_change_error(
  self,
) {
  IncompatibleClassChangeError::from_jobject(self.0)
}

///|
pub extend NoSuchFieldError with IsIncompatibleClassChangeError::{
  as_incompatible_class_change_error,
}

///|
pub impl IsLinkageError for NoSuchFieldError with fn as_linkage_error(self) {
  LinkageError::from_jobject(self.0)
}

///|
pub extend NoSuchFieldError with IsLinkageError::{as_linkage_error}

///|
pub impl IsObject for NoSuchFieldError with fn as_object(self) {
  Object::from_jobject(self.0)
}

///|
pub extend NoSuchFieldError with IsObject::{as_object}

///|
pub impl IsThrowable for NoSuchFieldError with fn as_throwable(self) {
  Throwable::from_jobject(self.0)
}

///|
pub extend NoSuchFieldError with IsThrowable::{as_throwable}

///|
let m_no_such_field_error__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/NoSuchFieldError", b"<init>", b"()V", false,
)

///|
/// Constructs a `NoSuchFieldError` with no detail message.
/// Docs: <https://developer.android.com/reference/java/lang/NoSuchFieldError#NoSuchFieldError()>
pub fn NoSuchFieldError::new() -> NoSuchFieldError {
  let made = m_no_such_field_error__new.invoke_new_0()
  match made {
    Some(obj) => NoSuchFieldError::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      NoSuchFieldError::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_no_such_field_error__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/NoSuchFieldError", b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Constructs a `NoSuchFieldError` with the specified detail message.
/// Docs: <https://developer.android.com/reference/java/lang/NoSuchFieldError#NoSuchFieldError(java.lang.String)>
pub fn NoSuchFieldError::new_string(s : String) -> NoSuchFieldError {
  let args = m_no_such_field_error__new_string.borrow_args(1)
  args.set_string(0, s)
  let made = m_no_such_field_error__new_string.invoke_new(args)
  args.drop_locals()
  m_no_such_field_error__new_string.release_args()
  match made {
    Some(obj) => NoSuchFieldError::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      NoSuchFieldError::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] NoSuchFieldError::cast(
  obj : T,
) -> NoSuchFieldError? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn NoSuchFieldError::message(self : NoSuchFieldError) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn NoSuchFieldError::localized_message(self : NoSuchFieldError) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn NoSuchFieldError::cause(self : NoSuchFieldError) -> Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : IsThrowable] NoSuchFieldError::init_cause(
  self : NoSuchFieldError,
  cause : T?,
) -> Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn NoSuchFieldError::to_string_(self : NoSuchFieldError) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn NoSuchFieldError::print_stack_trace(self : NoSuchFieldError) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Prints this throwable and its backtrace to the specified print stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace(java.io.PrintStream)>
pub fn NoSuchFieldError::print_stack_trace_print_stream(
  self : NoSuchFieldError,
  s : @JniRuntime.JObject,
) -> Unit {
  self.as_throwable().print_stack_trace_print_stream(s)
}

///|
/// Prints this throwable and its backtrace to the specified print writer.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace(java.io.PrintWriter)>
pub fn NoSuchFieldError::print_stack_trace_print_writer(
  self : NoSuchFieldError,
  s : @JniRuntime.JObject,
) -> Unit {
  self.as_throwable().print_stack_trace_print_writer(s)
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn NoSuchFieldError::fill_in_stack_trace(
  self : NoSuchFieldError,
) -> Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn NoSuchFieldError::stack_trace(
  self : NoSuchFieldError,
) -> @JniRuntime.JObjectArray[StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn NoSuchFieldError::set_stack_trace(
  self : NoSuchFieldError,
  stack_trace : @JniRuntime.JObjectArray[StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : IsThrowable] NoSuchFieldError::add_suppressed(
  self : NoSuchFieldError,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn NoSuchFieldError::suppressed(
  self : NoSuchFieldError,
) -> @JniRuntime.JObjectArray[Throwable] {
  self.as_throwable().suppressed()
}
