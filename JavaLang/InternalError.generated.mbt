///|
/// Thrown to indicate some unexpected internal error has occurred in the Java Virtual Machine.
/// Docs: <https://developer.android.com/reference/java/lang/InternalError>
/// java: java.lang.InternalError
pub struct InternalError(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for InternalError with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for InternalError with fn from_jobject(obj) {
  InternalError(obj)
}

///|
pub impl @JniRuntime.JavaObject for InternalError with fn static_class_name() {
  Some(b"java/lang/InternalError")
}

///|
pub impl Eq for InternalError with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for InternalError with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for InternalError with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend InternalError with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend InternalError with Eq::{equal, not_equal}

///|
pub extend InternalError with Hash::{hash_combine, hash}

///|
pub extend InternalError with Show::{output, to_string}

///|
pub impl @debug.Debug for InternalError with fn to_repr(self) {
  @debug.Repr::opaque_(
    "InternalError",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend InternalError with @debug.Debug::{to_repr}

///|
pub(open) trait IsInternalError {
  fn as_internal_error(Self) -> InternalError
}

///|
pub impl IsInternalError for InternalError with fn as_internal_error(self) {
  self
}

///|
pub extend InternalError with IsInternalError::{as_internal_error}

///|
pub fn InternalError::as_serializable(
  self : InternalError,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub impl IsJError for InternalError with fn as_j_error(self) {
  JError::from_jobject(self.0)
}

///|
pub extend InternalError with IsJError::{as_j_error}

///|
pub impl IsObject for InternalError with fn as_object(self) {
  Object::from_jobject(self.0)
}

///|
pub extend InternalError with IsObject::{as_object}

///|
pub impl IsThrowable for InternalError with fn as_throwable(self) {
  Throwable::from_jobject(self.0)
}

///|
pub extend InternalError with IsThrowable::{as_throwable}

///|
pub impl IsVirtualMachineError for InternalError with fn as_virtual_machine_error(
  self,
) {
  VirtualMachineError::from_jobject(self.0)
}

///|
pub extend InternalError with IsVirtualMachineError::{as_virtual_machine_error}

///|
let m_internal_error__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/InternalError", b"<init>", b"()V", false,
)

///|
/// Constructs an `InternalError` with no detail message.
/// Docs: <https://developer.android.com/reference/java/lang/InternalError#InternalError()>
pub fn InternalError::new() -> InternalError {
  let made = m_internal_error__new.invoke_new_0()
  match made {
    Some(obj) => InternalError::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      InternalError::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_internal_error__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/InternalError", b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Constructs an `InternalError` with the specified detail message.
/// Docs: <https://developer.android.com/reference/java/lang/InternalError#InternalError(java.lang.String)>
pub fn InternalError::new_string(message : String) -> InternalError {
  let args = m_internal_error__new_string.borrow_args(1)
  args.set_string(0, message)
  let made = m_internal_error__new_string.invoke_new(args)
  args.drop_locals()
  m_internal_error__new_string.release_args()
  match made {
    Some(obj) => InternalError::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      InternalError::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_internal_error__new_string_throwable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/InternalError", b"<init>", b"(Ljava/lang/String;Ljava/lang/Throwable;)V",
  false,
)

///|
/// Constructs an `InternalError` with the specified detail message and cause.
/// Docs: <https://developer.android.com/reference/java/lang/InternalError#InternalError(java.lang.String,%20java.lang.Throwable)>
pub fn[T : IsThrowable] InternalError::new_string_throwable(
  message : String,
  cause : T,
) -> InternalError {
  let args = m_internal_error__new_string_throwable.borrow_args(2)
  args.set_string(0, message)
  let held1 = cause.as_throwable().as_jobject()
  args.set_obj(1, held1)
  let made = m_internal_error__new_string_throwable.invoke_new(args)
  args.drop_locals()
  m_internal_error__new_string_throwable.release_args()
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => InternalError::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      InternalError::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_internal_error__new_throwable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/InternalError", b"<init>", b"(Ljava/lang/Throwable;)V", false,
)

///|
/// Constructs an `InternalError` with the specified cause and a detail message of `(cause==null ? null :` cause.toString())} (which typically contains the class and detail message of `cause`).
/// Docs: <https://developer.android.com/reference/java/lang/InternalError#InternalError(java.lang.Throwable)>
pub fn[T : IsThrowable] InternalError::new_throwable(
  cause : T,
) -> InternalError {
  let made = m_internal_error__new_throwable.invoke_new_obj(
    cause.as_throwable().as_jobject(),
  )
  match made {
    Some(obj) => InternalError::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      InternalError::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] InternalError::cast(
  obj : T,
) -> InternalError? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn InternalError::message(self : InternalError) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn InternalError::localized_message(self : InternalError) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn InternalError::cause(self : InternalError) -> Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : IsThrowable] InternalError::init_cause(
  self : InternalError,
  cause : T?,
) -> Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn InternalError::to_string_(self : InternalError) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn InternalError::print_stack_trace(self : InternalError) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Prints this throwable and its backtrace to the specified print stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace(java.io.PrintStream)>
pub fn InternalError::print_stack_trace_print_stream(
  self : InternalError,
  s : @JniRuntime.JObject,
) -> Unit {
  self.as_throwable().print_stack_trace_print_stream(s)
}

///|
/// Prints this throwable and its backtrace to the specified print writer.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace(java.io.PrintWriter)>
pub fn InternalError::print_stack_trace_print_writer(
  self : InternalError,
  s : @JniRuntime.JObject,
) -> Unit {
  self.as_throwable().print_stack_trace_print_writer(s)
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn InternalError::fill_in_stack_trace(self : InternalError) -> Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn InternalError::stack_trace(
  self : InternalError,
) -> @JniRuntime.JObjectArray[StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn InternalError::set_stack_trace(
  self : InternalError,
  stack_trace : @JniRuntime.JObjectArray[StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : IsThrowable] InternalError::add_suppressed(
  self : InternalError,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn InternalError::suppressed(
  self : InternalError,
) -> @JniRuntime.JObjectArray[Throwable] {
  self.as_throwable().suppressed()
}
