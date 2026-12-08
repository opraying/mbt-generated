///|
/// Thrown when the Java Virtual Machine attempts to read a class file and determines that the major and minor version numbers in the file are not supported.
/// Docs: <https://developer.android.com/reference/java/lang/UnsupportedClassVersionError>
/// java: java.lang.UnsupportedClassVersionError
pub struct UnsupportedClassVersionError(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for UnsupportedClassVersionError with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for UnsupportedClassVersionError with fn from_jobject(
  obj,
) {
  UnsupportedClassVersionError(obj)
}

///|
pub impl @JniRuntime.JavaObject for UnsupportedClassVersionError with fn static_class_name() {
  Some(b"java/lang/UnsupportedClassVersionError")
}

///|
pub impl Eq for UnsupportedClassVersionError with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for UnsupportedClassVersionError with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for UnsupportedClassVersionError with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend UnsupportedClassVersionError with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend UnsupportedClassVersionError with Eq::{equal, not_equal}

///|
pub extend UnsupportedClassVersionError with Hash::{hash_combine, hash}

///|
pub extend UnsupportedClassVersionError with Show::{output, to_string}

///|
pub impl @debug.Debug for UnsupportedClassVersionError with fn to_repr(self) {
  @debug.Repr::opaque_(
    "UnsupportedClassVersionError",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend UnsupportedClassVersionError with @debug.Debug::{to_repr}

///|
pub(open) trait IsUnsupportedClassVersionError {
  fn as_unsupported_class_version_error(Self) -> UnsupportedClassVersionError
}

///|
pub impl IsUnsupportedClassVersionError for UnsupportedClassVersionError with fn as_unsupported_class_version_error(
  self,
) {
  self
}

///|
pub extend UnsupportedClassVersionError with IsUnsupportedClassVersionError::{
  as_unsupported_class_version_error,
}

///|
pub fn UnsupportedClassVersionError::as_serializable(
  self : UnsupportedClassVersionError,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub impl IsClassFormatError for UnsupportedClassVersionError with fn as_class_format_error(
  self,
) {
  ClassFormatError::from_jobject(self.0)
}

///|
pub extend UnsupportedClassVersionError with IsClassFormatError::{
  as_class_format_error,
}

///|
pub impl IsJError for UnsupportedClassVersionError with fn as_j_error(self) {
  JError::from_jobject(self.0)
}

///|
pub extend UnsupportedClassVersionError with IsJError::{as_j_error}

///|
pub impl IsLinkageError for UnsupportedClassVersionError with fn as_linkage_error(
  self,
) {
  LinkageError::from_jobject(self.0)
}

///|
pub extend UnsupportedClassVersionError with IsLinkageError::{as_linkage_error}

///|
pub impl IsObject for UnsupportedClassVersionError with fn as_object(self) {
  Object::from_jobject(self.0)
}

///|
pub extend UnsupportedClassVersionError with IsObject::{as_object}

///|
pub impl IsThrowable for UnsupportedClassVersionError with fn as_throwable(self) {
  Throwable::from_jobject(self.0)
}

///|
pub extend UnsupportedClassVersionError with IsThrowable::{as_throwable}

///|
let m_unsupported_class_version_error__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/UnsupportedClassVersionError", b"<init>", b"()V", false,
)

///|
/// Constructs a `UnsupportedClassVersionError` with no detail message.
/// Docs: <https://developer.android.com/reference/java/lang/UnsupportedClassVersionError#UnsupportedClassVersionError()>
pub fn UnsupportedClassVersionError::new() -> UnsupportedClassVersionError {
  let made = m_unsupported_class_version_error__new.invoke_new_0()
  match made {
    Some(obj) => UnsupportedClassVersionError::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      UnsupportedClassVersionError::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_unsupported_class_version_error__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/UnsupportedClassVersionError", b"<init>", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Constructs a `UnsupportedClassVersionError` with the specified detail message.
/// Docs: <https://developer.android.com/reference/java/lang/UnsupportedClassVersionError#UnsupportedClassVersionError(java.lang.String)>
pub fn UnsupportedClassVersionError::new_string(
  s : String,
) -> UnsupportedClassVersionError {
  let args = m_unsupported_class_version_error__new_string.borrow_args(1)
  args.set_string(0, s)
  let made = m_unsupported_class_version_error__new_string.invoke_new(args)
  args.drop_locals()
  m_unsupported_class_version_error__new_string.release_args()
  match made {
    Some(obj) => UnsupportedClassVersionError::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      UnsupportedClassVersionError::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] UnsupportedClassVersionError::cast(
  obj : T,
) -> UnsupportedClassVersionError? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn UnsupportedClassVersionError::message(
  self : UnsupportedClassVersionError,
) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn UnsupportedClassVersionError::localized_message(
  self : UnsupportedClassVersionError,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn UnsupportedClassVersionError::cause(
  self : UnsupportedClassVersionError,
) -> Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : IsThrowable] UnsupportedClassVersionError::init_cause(
  self : UnsupportedClassVersionError,
  cause : T?,
) -> Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn UnsupportedClassVersionError::to_string_(
  self : UnsupportedClassVersionError,
) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn UnsupportedClassVersionError::print_stack_trace(
  self : UnsupportedClassVersionError,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Prints this throwable and its backtrace to the specified print stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace(java.io.PrintStream)>
pub fn UnsupportedClassVersionError::print_stack_trace_print_stream(
  self : UnsupportedClassVersionError,
  s : @JniRuntime.JObject,
) -> Unit {
  self.as_throwable().print_stack_trace_print_stream(s)
}

///|
/// Prints this throwable and its backtrace to the specified print writer.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace(java.io.PrintWriter)>
pub fn UnsupportedClassVersionError::print_stack_trace_print_writer(
  self : UnsupportedClassVersionError,
  s : @JniRuntime.JObject,
) -> Unit {
  self.as_throwable().print_stack_trace_print_writer(s)
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn UnsupportedClassVersionError::fill_in_stack_trace(
  self : UnsupportedClassVersionError,
) -> Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn UnsupportedClassVersionError::stack_trace(
  self : UnsupportedClassVersionError,
) -> @JniRuntime.JObjectArray[StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn UnsupportedClassVersionError::set_stack_trace(
  self : UnsupportedClassVersionError,
  stack_trace : @JniRuntime.JObjectArray[StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : IsThrowable] UnsupportedClassVersionError::add_suppressed(
  self : UnsupportedClassVersionError,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn UnsupportedClassVersionError::suppressed(
  self : UnsupportedClassVersionError,
) -> @JniRuntime.JObjectArray[Throwable] {
  self.as_throwable().suppressed()
}
