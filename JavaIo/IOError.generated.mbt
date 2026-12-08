///|
/// Docs: <https://developer.android.com/reference/java/io/IOError>
/// java: java.io.IOError
pub struct IOError(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for IOError with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for IOError with fn from_jobject(obj) {
  IOError(obj)
}

///|
pub impl @JniRuntime.JavaObject for IOError with fn static_class_name() {
  Some(b"java/io/IOError")
}

///|
pub impl Eq for IOError with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for IOError with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for IOError with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend IOError with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend IOError with Eq::{equal, not_equal}

///|
pub extend IOError with Hash::{hash_combine, hash}

///|
pub extend IOError with Show::{output, to_string}

///|
pub impl @debug.Debug for IOError with fn to_repr(self) {
  @debug.Repr::opaque_("IOError", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend IOError with @debug.Debug::{to_repr}

///|
pub(open) trait IsIOError {
  fn as_io_error(Self) -> IOError
}

///|
pub impl IsIOError for IOError with fn as_io_error(self) {
  self
}

///|
pub extend IOError with IsIOError::{as_io_error}

///|
pub impl IsSerializable for IOError with fn as_serializable(self) {
  Serializable::from_jobject(self.0)
}

///|
pub extend IOError with IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsJError for IOError with fn as_j_error(self) {
  @JavaLang.JError::from_jobject(self.0)
}

///|
pub extend IOError with @JavaLang.IsJError::{as_j_error}

///|
pub impl @JavaLang.IsObject for IOError with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend IOError with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsThrowable for IOError with fn as_throwable(self) {
  @JavaLang.Throwable::from_jobject(self.0)
}

///|
pub extend IOError with @JavaLang.IsThrowable::{as_throwable}

///|
let m_io_error__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/IOError", b"<init>", b"(Ljava/lang/Throwable;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/IOError#IOError(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] IOError::new(cause : T) -> IOError {
  let made = m_io_error__new.invoke_new_obj(cause.as_throwable().as_jobject())
  match made {
    Some(obj) => IOError::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      IOError::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] IOError::cast(obj : T) -> IOError? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn IOError::message(self : IOError) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn IOError::localized_message(self : IOError) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn IOError::cause(self : IOError) -> @JavaLang.Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] IOError::init_cause(
  self : IOError,
  cause : T?,
) -> @JavaLang.Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn IOError::to_string_(self : IOError) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn IOError::print_stack_trace(self : IOError) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn IOError::fill_in_stack_trace(self : IOError) -> @JavaLang.Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn IOError::stack_trace(
  self : IOError,
) -> @JniRuntime.JObjectArray[@JavaLang.StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn IOError::set_stack_trace(
  self : IOError,
  stack_trace : @JniRuntime.JObjectArray[@JavaLang.StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] IOError::add_suppressed(
  self : IOError,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn IOError::suppressed(
  self : IOError,
) -> @JniRuntime.JObjectArray[@JavaLang.Throwable] {
  self.as_throwable().suppressed()
}
