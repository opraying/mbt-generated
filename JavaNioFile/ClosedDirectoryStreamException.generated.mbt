///|
/// Docs: <https://developer.android.com/reference/java/nio/file/ClosedDirectoryStreamException>
/// java: java.nio.file.ClosedDirectoryStreamException
pub struct ClosedDirectoryStreamException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ClosedDirectoryStreamException with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ClosedDirectoryStreamException with fn from_jobject(
  obj,
) {
  ClosedDirectoryStreamException(obj)
}

///|
pub impl @JniRuntime.JavaObject for ClosedDirectoryStreamException with fn static_class_name() {
  Some(b"java/nio/file/ClosedDirectoryStreamException")
}

///|
pub impl Eq for ClosedDirectoryStreamException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ClosedDirectoryStreamException with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ClosedDirectoryStreamException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ClosedDirectoryStreamException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ClosedDirectoryStreamException with Eq::{equal, not_equal}

///|
pub extend ClosedDirectoryStreamException with Hash::{hash_combine, hash}

///|
pub extend ClosedDirectoryStreamException with Show::{output, to_string}

///|
pub impl @debug.Debug for ClosedDirectoryStreamException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ClosedDirectoryStreamException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ClosedDirectoryStreamException with @debug.Debug::{to_repr}

///|
pub(open) trait IsClosedDirectoryStreamException {
  fn as_closed_directory_stream_exception(Self) -> ClosedDirectoryStreamException
}

///|
pub impl IsClosedDirectoryStreamException for ClosedDirectoryStreamException with fn as_closed_directory_stream_exception(
  self,
) {
  self
}

///|
pub extend ClosedDirectoryStreamException with IsClosedDirectoryStreamException::{
  as_closed_directory_stream_exception,
}

///|
pub impl @JavaIo.IsSerializable for ClosedDirectoryStreamException with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend ClosedDirectoryStreamException with @JavaIo.IsSerializable::{
  as_serializable,
}

///|
pub impl @JavaLang.IsException for ClosedDirectoryStreamException with fn as_exception(
  self,
) {
  @JavaLang.Exception::from_jobject(self.0)
}

///|
pub extend ClosedDirectoryStreamException with @JavaLang.IsException::{
  as_exception,
}

///|
pub impl @JavaLang.IsIllegalStateException for ClosedDirectoryStreamException with fn as_illegal_state_exception(
  self,
) {
  @JavaLang.IllegalStateException::from_jobject(self.0)
}

///|
pub extend ClosedDirectoryStreamException with @JavaLang.IsIllegalStateException::{
  as_illegal_state_exception,
}

///|
pub impl @JavaLang.IsObject for ClosedDirectoryStreamException with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ClosedDirectoryStreamException with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsRuntimeException for ClosedDirectoryStreamException with fn as_runtime_exception(
  self,
) {
  @JavaLang.RuntimeException::from_jobject(self.0)
}

///|
pub extend ClosedDirectoryStreamException with @JavaLang.IsRuntimeException::{
  as_runtime_exception,
}

///|
pub impl @JavaLang.IsThrowable for ClosedDirectoryStreamException with fn as_throwable(
  self,
) {
  @JavaLang.Throwable::from_jobject(self.0)
}

///|
pub extend ClosedDirectoryStreamException with @JavaLang.IsThrowable::{
  as_throwable,
}

///|
let m_closed_directory_stream_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/ClosedDirectoryStreamException", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/ClosedDirectoryStreamException#ClosedDirectoryStreamException()>
pub fn ClosedDirectoryStreamException::new() -> ClosedDirectoryStreamException {
  let made = m_closed_directory_stream_exception__new.invoke_new_0()
  match made {
    Some(obj) => ClosedDirectoryStreamException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ClosedDirectoryStreamException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ClosedDirectoryStreamException::cast(
  obj : T,
) -> ClosedDirectoryStreamException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn ClosedDirectoryStreamException::message(
  self : ClosedDirectoryStreamException,
) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn ClosedDirectoryStreamException::localized_message(
  self : ClosedDirectoryStreamException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn ClosedDirectoryStreamException::cause(
  self : ClosedDirectoryStreamException,
) -> @JavaLang.Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] ClosedDirectoryStreamException::init_cause(
  self : ClosedDirectoryStreamException,
  cause : T?,
) -> @JavaLang.Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn ClosedDirectoryStreamException::to_string_(
  self : ClosedDirectoryStreamException,
) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn ClosedDirectoryStreamException::print_stack_trace(
  self : ClosedDirectoryStreamException,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn ClosedDirectoryStreamException::fill_in_stack_trace(
  self : ClosedDirectoryStreamException,
) -> @JavaLang.Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn ClosedDirectoryStreamException::stack_trace(
  self : ClosedDirectoryStreamException,
) -> @JniRuntime.JObjectArray[@JavaLang.StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn ClosedDirectoryStreamException::set_stack_trace(
  self : ClosedDirectoryStreamException,
  stack_trace : @JniRuntime.JObjectArray[@JavaLang.StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] ClosedDirectoryStreamException::add_suppressed(
  self : ClosedDirectoryStreamException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn ClosedDirectoryStreamException::suppressed(
  self : ClosedDirectoryStreamException,
) -> @JniRuntime.JObjectArray[@JavaLang.Throwable] {
  self.as_throwable().suppressed()
}
