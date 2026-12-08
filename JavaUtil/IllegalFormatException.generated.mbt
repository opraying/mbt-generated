///|
/// Unchecked exception thrown when a format string contains an illegal syntax or a format specifier that is incompatible with the given arguments.
/// Docs: <https://developer.android.com/reference/java/util/IllegalFormatException>
/// java: java.util.IllegalFormatException
pub struct IllegalFormatException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for IllegalFormatException with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for IllegalFormatException with fn from_jobject(
  obj,
) {
  IllegalFormatException(obj)
}

///|
pub impl @JniRuntime.JavaObject for IllegalFormatException with fn static_class_name() {
  Some(b"java/util/IllegalFormatException")
}

///|
pub impl Eq for IllegalFormatException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for IllegalFormatException with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for IllegalFormatException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend IllegalFormatException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend IllegalFormatException with Eq::{equal, not_equal}

///|
pub extend IllegalFormatException with Hash::{hash_combine, hash}

///|
pub extend IllegalFormatException with Show::{output, to_string}

///|
pub impl @debug.Debug for IllegalFormatException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "IllegalFormatException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend IllegalFormatException with @debug.Debug::{to_repr}

///|
pub(open) trait IsIllegalFormatException {
  fn as_illegal_format_exception(Self) -> IllegalFormatException
}

///|
pub impl IsIllegalFormatException for IllegalFormatException with fn as_illegal_format_exception(
  self,
) {
  self
}

///|
pub extend IllegalFormatException with IsIllegalFormatException::{
  as_illegal_format_exception,
}

///|
pub impl @JavaIo.IsSerializable for IllegalFormatException with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend IllegalFormatException with @JavaIo.IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsException for IllegalFormatException with fn as_exception(
  self,
) {
  @JavaLang.Exception::from_jobject(self.0)
}

///|
pub extend IllegalFormatException with @JavaLang.IsException::{as_exception}

///|
pub impl @JavaLang.IsIllegalArgumentException for IllegalFormatException with fn as_illegal_argument_exception(
  self,
) {
  @JavaLang.IllegalArgumentException::from_jobject(self.0)
}

///|
pub extend IllegalFormatException with @JavaLang.IsIllegalArgumentException::{
  as_illegal_argument_exception,
}

///|
pub impl @JavaLang.IsObject for IllegalFormatException with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend IllegalFormatException with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsRuntimeException for IllegalFormatException with fn as_runtime_exception(
  self,
) {
  @JavaLang.RuntimeException::from_jobject(self.0)
}

///|
pub extend IllegalFormatException with @JavaLang.IsRuntimeException::{
  as_runtime_exception,
}

///|
pub impl @JavaLang.IsThrowable for IllegalFormatException with fn as_throwable(
  self,
) {
  @JavaLang.Throwable::from_jobject(self.0)
}

///|
pub extend IllegalFormatException with @JavaLang.IsThrowable::{as_throwable}

///|
pub fn[T : @JniRuntime.JavaObject] IllegalFormatException::cast(
  obj : T,
) -> IllegalFormatException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn IllegalFormatException::message(
  self : IllegalFormatException,
) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn IllegalFormatException::localized_message(
  self : IllegalFormatException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn IllegalFormatException::cause(
  self : IllegalFormatException,
) -> @JavaLang.Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] IllegalFormatException::init_cause(
  self : IllegalFormatException,
  cause : T?,
) -> @JavaLang.Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn IllegalFormatException::to_string_(
  self : IllegalFormatException,
) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn IllegalFormatException::print_stack_trace(
  self : IllegalFormatException,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn IllegalFormatException::fill_in_stack_trace(
  self : IllegalFormatException,
) -> @JavaLang.Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn IllegalFormatException::stack_trace(
  self : IllegalFormatException,
) -> @JniRuntime.JObjectArray[@JavaLang.StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn IllegalFormatException::set_stack_trace(
  self : IllegalFormatException,
  stack_trace : @JniRuntime.JObjectArray[@JavaLang.StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] IllegalFormatException::add_suppressed(
  self : IllegalFormatException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn IllegalFormatException::suppressed(
  self : IllegalFormatException,
) -> @JniRuntime.JObjectArray[@JavaLang.Throwable] {
  self.as_throwable().suppressed()
}
