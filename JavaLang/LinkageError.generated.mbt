///|
/// Subclasses of `LinkageError` indicate that a class has some dependency on another class; however, the latter class has incompatibly changed after the compilation of the former class.
/// Docs: <https://developer.android.com/reference/java/lang/LinkageError>
/// java: java.lang.LinkageError
pub struct LinkageError(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LinkageError with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LinkageError with fn from_jobject(obj) {
  LinkageError(obj)
}

///|
pub impl @JniRuntime.JavaObject for LinkageError with fn static_class_name() {
  Some(b"java/lang/LinkageError")
}

///|
pub impl Eq for LinkageError with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LinkageError with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LinkageError with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LinkageError with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LinkageError with Eq::{equal, not_equal}

///|
pub extend LinkageError with Hash::{hash_combine, hash}

///|
pub extend LinkageError with Show::{output, to_string}

///|
pub impl @debug.Debug for LinkageError with fn to_repr(self) {
  @debug.Repr::opaque_("LinkageError", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend LinkageError with @debug.Debug::{to_repr}

///|
pub(open) trait IsLinkageError {
  fn as_linkage_error(Self) -> LinkageError
}

///|
pub impl IsLinkageError for LinkageError with fn as_linkage_error(self) {
  self
}

///|
pub extend LinkageError with IsLinkageError::{as_linkage_error}

///|
pub fn LinkageError::as_serializable(
  self : LinkageError,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub impl IsJError for LinkageError with fn as_j_error(self) {
  JError::from_jobject(self.0)
}

///|
pub extend LinkageError with IsJError::{as_j_error}

///|
pub impl IsObject for LinkageError with fn as_object(self) {
  Object::from_jobject(self.0)
}

///|
pub extend LinkageError with IsObject::{as_object}

///|
pub impl IsThrowable for LinkageError with fn as_throwable(self) {
  Throwable::from_jobject(self.0)
}

///|
pub extend LinkageError with IsThrowable::{as_throwable}

///|
let m_linkage_error__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/LinkageError", b"<init>", b"()V", false,
)

///|
/// Constructs a `LinkageError` with no detail message.
/// Docs: <https://developer.android.com/reference/java/lang/LinkageError#LinkageError()>
pub fn LinkageError::new() -> LinkageError {
  let made = m_linkage_error__new.invoke_new_0()
  match made {
    Some(obj) => LinkageError::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      LinkageError::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_linkage_error__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/LinkageError", b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Constructs a `LinkageError` with the specified detail message.
/// Docs: <https://developer.android.com/reference/java/lang/LinkageError#LinkageError(java.lang.String)>
pub fn LinkageError::new_string(s : String) -> LinkageError {
  let args = m_linkage_error__new_string.borrow_args(1)
  args.set_string(0, s)
  let made = m_linkage_error__new_string.invoke_new(args)
  args.drop_locals()
  m_linkage_error__new_string.release_args()
  match made {
    Some(obj) => LinkageError::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      LinkageError::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_linkage_error__new_string_throwable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/LinkageError", b"<init>", b"(Ljava/lang/String;Ljava/lang/Throwable;)V",
  false,
)

///|
/// Constructs a `LinkageError` with the specified detail message and cause.
/// Docs: <https://developer.android.com/reference/java/lang/LinkageError#LinkageError(java.lang.String,%20java.lang.Throwable)>
pub fn[T : IsThrowable] LinkageError::new_string_throwable(
  s : String,
  cause : T,
) -> LinkageError {
  let args = m_linkage_error__new_string_throwable.borrow_args(2)
  args.set_string(0, s)
  let held1 = cause.as_throwable().as_jobject()
  args.set_obj(1, held1)
  let made = m_linkage_error__new_string_throwable.invoke_new(args)
  args.drop_locals()
  m_linkage_error__new_string_throwable.release_args()
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => LinkageError::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      LinkageError::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] LinkageError::cast(obj : T) -> LinkageError? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn LinkageError::message(self : LinkageError) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn LinkageError::localized_message(self : LinkageError) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn LinkageError::cause(self : LinkageError) -> Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : IsThrowable] LinkageError::init_cause(
  self : LinkageError,
  cause : T?,
) -> Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn LinkageError::to_string_(self : LinkageError) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn LinkageError::print_stack_trace(self : LinkageError) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Prints this throwable and its backtrace to the specified print stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace(java.io.PrintStream)>
pub fn LinkageError::print_stack_trace_print_stream(
  self : LinkageError,
  s : @JniRuntime.JObject,
) -> Unit {
  self.as_throwable().print_stack_trace_print_stream(s)
}

///|
/// Prints this throwable and its backtrace to the specified print writer.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace(java.io.PrintWriter)>
pub fn LinkageError::print_stack_trace_print_writer(
  self : LinkageError,
  s : @JniRuntime.JObject,
) -> Unit {
  self.as_throwable().print_stack_trace_print_writer(s)
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn LinkageError::fill_in_stack_trace(self : LinkageError) -> Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn LinkageError::stack_trace(
  self : LinkageError,
) -> @JniRuntime.JObjectArray[StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn LinkageError::set_stack_trace(
  self : LinkageError,
  stack_trace : @JniRuntime.JObjectArray[StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : IsThrowable] LinkageError::add_suppressed(
  self : LinkageError,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn LinkageError::suppressed(
  self : LinkageError,
) -> @JniRuntime.JObjectArray[Throwable] {
  self.as_throwable().suppressed()
}
