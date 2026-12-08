///|
/// Thrown when an incompatible class change has occurred to some class definition.
/// Docs: <https://developer.android.com/reference/java/lang/IncompatibleClassChangeError>
/// java: java.lang.IncompatibleClassChangeError
pub struct IncompatibleClassChangeError(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for IncompatibleClassChangeError with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for IncompatibleClassChangeError with fn from_jobject(
  obj,
) {
  IncompatibleClassChangeError(obj)
}

///|
pub impl @JniRuntime.JavaObject for IncompatibleClassChangeError with fn static_class_name() {
  Some(b"java/lang/IncompatibleClassChangeError")
}

///|
pub impl Eq for IncompatibleClassChangeError with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for IncompatibleClassChangeError with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for IncompatibleClassChangeError with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend IncompatibleClassChangeError with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend IncompatibleClassChangeError with Eq::{equal, not_equal}

///|
pub extend IncompatibleClassChangeError with Hash::{hash_combine, hash}

///|
pub extend IncompatibleClassChangeError with Show::{output, to_string}

///|
pub impl @debug.Debug for IncompatibleClassChangeError with fn to_repr(self) {
  @debug.Repr::opaque_(
    "IncompatibleClassChangeError",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend IncompatibleClassChangeError with @debug.Debug::{to_repr}

///|
pub(open) trait IsIncompatibleClassChangeError {
  fn as_incompatible_class_change_error(Self) -> IncompatibleClassChangeError
}

///|
pub impl IsIncompatibleClassChangeError for IncompatibleClassChangeError with fn as_incompatible_class_change_error(
  self,
) {
  self
}

///|
pub extend IncompatibleClassChangeError with IsIncompatibleClassChangeError::{
  as_incompatible_class_change_error,
}

///|
pub fn IncompatibleClassChangeError::as_serializable(
  self : IncompatibleClassChangeError,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub impl IsJError for IncompatibleClassChangeError with fn as_j_error(self) {
  JError::from_jobject(self.0)
}

///|
pub extend IncompatibleClassChangeError with IsJError::{as_j_error}

///|
pub impl IsLinkageError for IncompatibleClassChangeError with fn as_linkage_error(
  self,
) {
  LinkageError::from_jobject(self.0)
}

///|
pub extend IncompatibleClassChangeError with IsLinkageError::{as_linkage_error}

///|
pub impl IsObject for IncompatibleClassChangeError with fn as_object(self) {
  Object::from_jobject(self.0)
}

///|
pub extend IncompatibleClassChangeError with IsObject::{as_object}

///|
pub impl IsThrowable for IncompatibleClassChangeError with fn as_throwable(self) {
  Throwable::from_jobject(self.0)
}

///|
pub extend IncompatibleClassChangeError with IsThrowable::{as_throwable}

///|
let m_incompatible_class_change_error__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/IncompatibleClassChangeError", b"<init>", b"()V", false,
)

///|
/// Constructs an `IncompatibleClassChangeError` with no detail message.
/// Docs: <https://developer.android.com/reference/java/lang/IncompatibleClassChangeError#IncompatibleClassChangeError()>
pub fn IncompatibleClassChangeError::new() -> IncompatibleClassChangeError {
  let made = m_incompatible_class_change_error__new.invoke_new_0()
  match made {
    Some(obj) => IncompatibleClassChangeError::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      IncompatibleClassChangeError::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_incompatible_class_change_error__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/IncompatibleClassChangeError", b"<init>", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Constructs an `IncompatibleClassChangeError` with the specified detail message.
/// Docs: <https://developer.android.com/reference/java/lang/IncompatibleClassChangeError#IncompatibleClassChangeError(java.lang.String)>
pub fn IncompatibleClassChangeError::new_string(
  s : String,
) -> IncompatibleClassChangeError {
  let args = m_incompatible_class_change_error__new_string.borrow_args(1)
  args.set_string(0, s)
  let made = m_incompatible_class_change_error__new_string.invoke_new(args)
  args.drop_locals()
  m_incompatible_class_change_error__new_string.release_args()
  match made {
    Some(obj) => IncompatibleClassChangeError::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      IncompatibleClassChangeError::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] IncompatibleClassChangeError::cast(
  obj : T,
) -> IncompatibleClassChangeError? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn IncompatibleClassChangeError::message(
  self : IncompatibleClassChangeError,
) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn IncompatibleClassChangeError::localized_message(
  self : IncompatibleClassChangeError,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn IncompatibleClassChangeError::cause(
  self : IncompatibleClassChangeError,
) -> Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : IsThrowable] IncompatibleClassChangeError::init_cause(
  self : IncompatibleClassChangeError,
  cause : T?,
) -> Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn IncompatibleClassChangeError::to_string_(
  self : IncompatibleClassChangeError,
) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn IncompatibleClassChangeError::print_stack_trace(
  self : IncompatibleClassChangeError,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Prints this throwable and its backtrace to the specified print stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace(java.io.PrintStream)>
pub fn IncompatibleClassChangeError::print_stack_trace_print_stream(
  self : IncompatibleClassChangeError,
  s : @JniRuntime.JObject,
) -> Unit {
  self.as_throwable().print_stack_trace_print_stream(s)
}

///|
/// Prints this throwable and its backtrace to the specified print writer.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace(java.io.PrintWriter)>
pub fn IncompatibleClassChangeError::print_stack_trace_print_writer(
  self : IncompatibleClassChangeError,
  s : @JniRuntime.JObject,
) -> Unit {
  self.as_throwable().print_stack_trace_print_writer(s)
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn IncompatibleClassChangeError::fill_in_stack_trace(
  self : IncompatibleClassChangeError,
) -> Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn IncompatibleClassChangeError::stack_trace(
  self : IncompatibleClassChangeError,
) -> @JniRuntime.JObjectArray[StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn IncompatibleClassChangeError::set_stack_trace(
  self : IncompatibleClassChangeError,
  stack_trace : @JniRuntime.JObjectArray[StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : IsThrowable] IncompatibleClassChangeError::add_suppressed(
  self : IncompatibleClassChangeError,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn IncompatibleClassChangeError::suppressed(
  self : IncompatibleClassChangeError,
) -> @JniRuntime.JObjectArray[Throwable] {
  self.as_throwable().suppressed()
}
