///|
/// Thrown to indicate that the Java Virtual Machine is broken or has run out of resources necessary for it to continue operating.
/// Docs: <https://developer.android.com/reference/java/lang/VirtualMachineError>
/// java: java.lang.VirtualMachineError
pub struct VirtualMachineError(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for VirtualMachineError with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for VirtualMachineError with fn from_jobject(
  obj,
) {
  VirtualMachineError(obj)
}

///|
pub impl @JniRuntime.JavaObject for VirtualMachineError with fn static_class_name() {
  Some(b"java/lang/VirtualMachineError")
}

///|
pub impl Eq for VirtualMachineError with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for VirtualMachineError with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for VirtualMachineError with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend VirtualMachineError with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend VirtualMachineError with Eq::{equal, not_equal}

///|
pub extend VirtualMachineError with Hash::{hash_combine, hash}

///|
pub extend VirtualMachineError with Show::{output, to_string}

///|
pub impl @debug.Debug for VirtualMachineError with fn to_repr(self) {
  @debug.Repr::opaque_(
    "VirtualMachineError",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend VirtualMachineError with @debug.Debug::{to_repr}

///|
pub(open) trait IsVirtualMachineError {
  fn as_virtual_machine_error(Self) -> VirtualMachineError
}

///|
pub impl IsVirtualMachineError for VirtualMachineError with fn as_virtual_machine_error(
  self,
) {
  self
}

///|
pub extend VirtualMachineError with IsVirtualMachineError::{
  as_virtual_machine_error,
}

///|
pub fn VirtualMachineError::as_serializable(
  self : VirtualMachineError,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub impl IsJError for VirtualMachineError with fn as_j_error(self) {
  JError::from_jobject(self.0)
}

///|
pub extend VirtualMachineError with IsJError::{as_j_error}

///|
pub impl IsObject for VirtualMachineError with fn as_object(self) {
  Object::from_jobject(self.0)
}

///|
pub extend VirtualMachineError with IsObject::{as_object}

///|
pub impl IsThrowable for VirtualMachineError with fn as_throwable(self) {
  Throwable::from_jobject(self.0)
}

///|
pub extend VirtualMachineError with IsThrowable::{as_throwable}

///|
let m_virtual_machine_error__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/VirtualMachineError", b"<init>", b"()V", false,
)

///|
/// Constructs a `VirtualMachineError` with no detail message.
/// Docs: <https://developer.android.com/reference/java/lang/VirtualMachineError#VirtualMachineError()>
pub fn VirtualMachineError::new() -> VirtualMachineError {
  let made = m_virtual_machine_error__new.invoke_new_0()
  match made {
    Some(obj) => VirtualMachineError::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      VirtualMachineError::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_virtual_machine_error__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/VirtualMachineError", b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Constructs a `VirtualMachineError` with the specified detail message.
/// Docs: <https://developer.android.com/reference/java/lang/VirtualMachineError#VirtualMachineError(java.lang.String)>
pub fn VirtualMachineError::new_string(message : String) -> VirtualMachineError {
  let args = m_virtual_machine_error__new_string.borrow_args(1)
  args.set_string(0, message)
  let made = m_virtual_machine_error__new_string.invoke_new(args)
  args.drop_locals()
  m_virtual_machine_error__new_string.release_args()
  match made {
    Some(obj) => VirtualMachineError::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      VirtualMachineError::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_virtual_machine_error__new_string_throwable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/VirtualMachineError", b"<init>", b"(Ljava/lang/String;Ljava/lang/Throwable;)V",
  false,
)

///|
/// Constructs a `VirtualMachineError` with the specified detail message and cause.
/// Docs: <https://developer.android.com/reference/java/lang/VirtualMachineError#VirtualMachineError(java.lang.String,%20java.lang.Throwable)>
pub fn[T : IsThrowable] VirtualMachineError::new_string_throwable(
  message : String,
  cause : T,
) -> VirtualMachineError {
  let args = m_virtual_machine_error__new_string_throwable.borrow_args(2)
  args.set_string(0, message)
  let held1 = cause.as_throwable().as_jobject()
  args.set_obj(1, held1)
  let made = m_virtual_machine_error__new_string_throwable.invoke_new(args)
  args.drop_locals()
  m_virtual_machine_error__new_string_throwable.release_args()
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => VirtualMachineError::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      VirtualMachineError::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_virtual_machine_error__new_throwable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/VirtualMachineError", b"<init>", b"(Ljava/lang/Throwable;)V", false,
)

///|
/// Constructs an a `VirtualMachineError` with the specified cause and a detail message of `(cause==null ? null :` cause.toString())} (which typically contains the class and detail message
/// Docs: <https://developer.android.com/reference/java/lang/VirtualMachineError#VirtualMachineError(java.lang.Throwable)>
pub fn[T : IsThrowable] VirtualMachineError::new_throwable(
  cause : T,
) -> VirtualMachineError {
  let made = m_virtual_machine_error__new_throwable.invoke_new_obj(
    cause.as_throwable().as_jobject(),
  )
  match made {
    Some(obj) => VirtualMachineError::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      VirtualMachineError::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] VirtualMachineError::cast(
  obj : T,
) -> VirtualMachineError? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn VirtualMachineError::message(self : VirtualMachineError) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn VirtualMachineError::localized_message(
  self : VirtualMachineError,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn VirtualMachineError::cause(self : VirtualMachineError) -> Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : IsThrowable] VirtualMachineError::init_cause(
  self : VirtualMachineError,
  cause : T?,
) -> Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn VirtualMachineError::to_string_(self : VirtualMachineError) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn VirtualMachineError::print_stack_trace(
  self : VirtualMachineError,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Prints this throwable and its backtrace to the specified print stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace(java.io.PrintStream)>
pub fn VirtualMachineError::print_stack_trace_print_stream(
  self : VirtualMachineError,
  s : @JniRuntime.JObject,
) -> Unit {
  self.as_throwable().print_stack_trace_print_stream(s)
}

///|
/// Prints this throwable and its backtrace to the specified print writer.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace(java.io.PrintWriter)>
pub fn VirtualMachineError::print_stack_trace_print_writer(
  self : VirtualMachineError,
  s : @JniRuntime.JObject,
) -> Unit {
  self.as_throwable().print_stack_trace_print_writer(s)
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn VirtualMachineError::fill_in_stack_trace(
  self : VirtualMachineError,
) -> Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn VirtualMachineError::stack_trace(
  self : VirtualMachineError,
) -> @JniRuntime.JObjectArray[StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn VirtualMachineError::set_stack_trace(
  self : VirtualMachineError,
  stack_trace : @JniRuntime.JObjectArray[StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : IsThrowable] VirtualMachineError::add_suppressed(
  self : VirtualMachineError,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn VirtualMachineError::suppressed(
  self : VirtualMachineError,
) -> @JniRuntime.JObjectArray[Throwable] {
  self.as_throwable().suppressed()
}
