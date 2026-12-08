///|
/// Thrown to indicate that an `invokedynamic` instruction or a dynamic constant failed to resolve its bootstrap method and arguments, or for `invokedynamic` instruction the bootstrap method
/// Docs: <https://developer.android.com/reference/java/lang/BootstrapMethodError>
/// java: java.lang.BootstrapMethodError
pub struct BootstrapMethodError(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for BootstrapMethodError with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for BootstrapMethodError with fn from_jobject(
  obj,
) {
  BootstrapMethodError(obj)
}

///|
pub impl @JniRuntime.JavaObject for BootstrapMethodError with fn static_class_name() {
  Some(b"java/lang/BootstrapMethodError")
}

///|
pub impl Eq for BootstrapMethodError with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for BootstrapMethodError with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for BootstrapMethodError with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend BootstrapMethodError with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend BootstrapMethodError with Eq::{equal, not_equal}

///|
pub extend BootstrapMethodError with Hash::{hash_combine, hash}

///|
pub extend BootstrapMethodError with Show::{output, to_string}

///|
pub impl @debug.Debug for BootstrapMethodError with fn to_repr(self) {
  @debug.Repr::opaque_(
    "BootstrapMethodError",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend BootstrapMethodError with @debug.Debug::{to_repr}

///|
pub(open) trait IsBootstrapMethodError {
  fn as_bootstrap_method_error(Self) -> BootstrapMethodError
}

///|
pub impl IsBootstrapMethodError for BootstrapMethodError with fn as_bootstrap_method_error(
  self,
) {
  self
}

///|
pub extend BootstrapMethodError with IsBootstrapMethodError::{
  as_bootstrap_method_error,
}

///|
pub fn BootstrapMethodError::as_serializable(
  self : BootstrapMethodError,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub impl IsJError for BootstrapMethodError with fn as_j_error(self) {
  JError::from_jobject(self.0)
}

///|
pub extend BootstrapMethodError with IsJError::{as_j_error}

///|
pub impl IsLinkageError for BootstrapMethodError with fn as_linkage_error(self) {
  LinkageError::from_jobject(self.0)
}

///|
pub extend BootstrapMethodError with IsLinkageError::{as_linkage_error}

///|
pub impl IsObject for BootstrapMethodError with fn as_object(self) {
  Object::from_jobject(self.0)
}

///|
pub extend BootstrapMethodError with IsObject::{as_object}

///|
pub impl IsThrowable for BootstrapMethodError with fn as_throwable(self) {
  Throwable::from_jobject(self.0)
}

///|
pub extend BootstrapMethodError with IsThrowable::{as_throwable}

///|
let m_bootstrap_method_error__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/BootstrapMethodError", b"<init>", b"()V", false,
)

///|
/// Constructs a `BootstrapMethodError` with no detail message.
/// Docs: <https://developer.android.com/reference/java/lang/BootstrapMethodError#BootstrapMethodError()>
pub fn BootstrapMethodError::new() -> BootstrapMethodError {
  let made = m_bootstrap_method_error__new.invoke_new_0()
  match made {
    Some(obj) => BootstrapMethodError::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      BootstrapMethodError::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_bootstrap_method_error__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/BootstrapMethodError", b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Constructs a `BootstrapMethodError` with the specified detail message.
/// Docs: <https://developer.android.com/reference/java/lang/BootstrapMethodError#BootstrapMethodError(java.lang.String)>
pub fn BootstrapMethodError::new_string(s : String) -> BootstrapMethodError {
  let args = m_bootstrap_method_error__new_string.borrow_args(1)
  args.set_string(0, s)
  let made = m_bootstrap_method_error__new_string.invoke_new(args)
  args.drop_locals()
  m_bootstrap_method_error__new_string.release_args()
  match made {
    Some(obj) => BootstrapMethodError::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      BootstrapMethodError::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_bootstrap_method_error__new_string_throwable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/BootstrapMethodError", b"<init>", b"(Ljava/lang/String;Ljava/lang/Throwable;)V",
  false,
)

///|
/// Constructs a `BootstrapMethodError` with the specified detail message and cause.
/// Docs: <https://developer.android.com/reference/java/lang/BootstrapMethodError#BootstrapMethodError(java.lang.String,%20java.lang.Throwable)>
pub fn[T : IsThrowable] BootstrapMethodError::new_string_throwable(
  s : String,
  cause : T,
) -> BootstrapMethodError {
  let args = m_bootstrap_method_error__new_string_throwable.borrow_args(2)
  args.set_string(0, s)
  let held1 = cause.as_throwable().as_jobject()
  args.set_obj(1, held1)
  let made = m_bootstrap_method_error__new_string_throwable.invoke_new(args)
  args.drop_locals()
  m_bootstrap_method_error__new_string_throwable.release_args()
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => BootstrapMethodError::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      BootstrapMethodError::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_bootstrap_method_error__new_throwable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/BootstrapMethodError", b"<init>", b"(Ljava/lang/Throwable;)V", false,
)

///|
/// Constructs a `BootstrapMethodError` with the specified cause.
/// Docs: <https://developer.android.com/reference/java/lang/BootstrapMethodError#BootstrapMethodError(java.lang.Throwable)>
pub fn[T : IsThrowable] BootstrapMethodError::new_throwable(
  cause : T,
) -> BootstrapMethodError {
  let made = m_bootstrap_method_error__new_throwable.invoke_new_obj(
    cause.as_throwable().as_jobject(),
  )
  match made {
    Some(obj) => BootstrapMethodError::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      BootstrapMethodError::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] BootstrapMethodError::cast(
  obj : T,
) -> BootstrapMethodError? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn BootstrapMethodError::message(self : BootstrapMethodError) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn BootstrapMethodError::localized_message(
  self : BootstrapMethodError,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn BootstrapMethodError::cause(self : BootstrapMethodError) -> Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : IsThrowable] BootstrapMethodError::init_cause(
  self : BootstrapMethodError,
  cause : T?,
) -> Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn BootstrapMethodError::to_string_(self : BootstrapMethodError) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn BootstrapMethodError::print_stack_trace(
  self : BootstrapMethodError,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Prints this throwable and its backtrace to the specified print stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace(java.io.PrintStream)>
pub fn BootstrapMethodError::print_stack_trace_print_stream(
  self : BootstrapMethodError,
  s : @JniRuntime.JObject,
) -> Unit {
  self.as_throwable().print_stack_trace_print_stream(s)
}

///|
/// Prints this throwable and its backtrace to the specified print writer.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace(java.io.PrintWriter)>
pub fn BootstrapMethodError::print_stack_trace_print_writer(
  self : BootstrapMethodError,
  s : @JniRuntime.JObject,
) -> Unit {
  self.as_throwable().print_stack_trace_print_writer(s)
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn BootstrapMethodError::fill_in_stack_trace(
  self : BootstrapMethodError,
) -> Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn BootstrapMethodError::stack_trace(
  self : BootstrapMethodError,
) -> @JniRuntime.JObjectArray[StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn BootstrapMethodError::set_stack_trace(
  self : BootstrapMethodError,
  stack_trace : @JniRuntime.JObjectArray[StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : IsThrowable] BootstrapMethodError::add_suppressed(
  self : BootstrapMethodError,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn BootstrapMethodError::suppressed(
  self : BootstrapMethodError,
) -> @JniRuntime.JObjectArray[Throwable] {
  self.as_throwable().suppressed()
}
