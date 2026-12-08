///|
/// Base class for MediaCas runtime exceptions
/// Docs: <https://developer.android.com/reference/android/media/MediaCasStateException>
/// java: android.media.MediaCasStateException
pub struct MediaCasStateException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MediaCasStateException with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MediaCasStateException with fn from_jobject(
  obj,
) {
  MediaCasStateException(obj)
}

///|
pub impl @JniRuntime.JavaObject for MediaCasStateException with fn static_class_name() {
  Some(b"android/media/MediaCasStateException")
}

///|
pub impl Eq for MediaCasStateException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MediaCasStateException with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MediaCasStateException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MediaCasStateException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MediaCasStateException with Eq::{equal, not_equal}

///|
pub extend MediaCasStateException with Hash::{hash_combine, hash}

///|
pub extend MediaCasStateException with Show::{output, to_string}

///|
pub impl @debug.Debug for MediaCasStateException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MediaCasStateException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MediaCasStateException with @debug.Debug::{to_repr}

///|
pub(open) trait IsMediaCasStateException {
  fn as_media_cas_state_exception(Self) -> MediaCasStateException
}

///|
pub impl IsMediaCasStateException for MediaCasStateException with fn as_media_cas_state_exception(
  self,
) {
  self
}

///|
pub extend MediaCasStateException with IsMediaCasStateException::{
  as_media_cas_state_exception,
}

///|
pub impl @JavaIo.IsSerializable for MediaCasStateException with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend MediaCasStateException with @JavaIo.IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsException for MediaCasStateException with fn as_exception(
  self,
) {
  @JavaLang.Exception::from_jobject(self.0)
}

///|
pub extend MediaCasStateException with @JavaLang.IsException::{as_exception}

///|
pub impl @JavaLang.IsIllegalStateException for MediaCasStateException with fn as_illegal_state_exception(
  self,
) {
  @JavaLang.IllegalStateException::from_jobject(self.0)
}

///|
pub extend MediaCasStateException with @JavaLang.IsIllegalStateException::{
  as_illegal_state_exception,
}

///|
pub impl @JavaLang.IsObject for MediaCasStateException with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MediaCasStateException with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsRuntimeException for MediaCasStateException with fn as_runtime_exception(
  self,
) {
  @JavaLang.RuntimeException::from_jobject(self.0)
}

///|
pub extend MediaCasStateException with @JavaLang.IsRuntimeException::{
  as_runtime_exception,
}

///|
pub impl @JavaLang.IsThrowable for MediaCasStateException with fn as_throwable(
  self,
) {
  @JavaLang.Throwable::from_jobject(self.0)
}

///|
pub extend MediaCasStateException with @JavaLang.IsThrowable::{as_throwable}

///|
let m_media_cas_state_exception__diagnostic_info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCasStateException", b"getDiagnosticInfo", b"()Ljava/lang/String;",
  false,
)

///|
/// Retrieve a developer-readable diagnostic information string associated with the exception.
/// Docs: <https://developer.android.com/reference/android/media/MediaCasStateException#getDiagnosticInfo()>
pub fn MediaCasStateException::diagnostic_info(
  self : MediaCasStateException,
) -> String {
  let value = m_media_cas_state_exception__diagnostic_info.invoke_string_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] MediaCasStateException::cast(
  obj : T,
) -> MediaCasStateException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn MediaCasStateException::message(
  self : MediaCasStateException,
) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn MediaCasStateException::localized_message(
  self : MediaCasStateException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn MediaCasStateException::cause(
  self : MediaCasStateException,
) -> @JavaLang.Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] MediaCasStateException::init_cause(
  self : MediaCasStateException,
  cause : T?,
) -> @JavaLang.Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn MediaCasStateException::to_string_(
  self : MediaCasStateException,
) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn MediaCasStateException::print_stack_trace(
  self : MediaCasStateException,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn MediaCasStateException::fill_in_stack_trace(
  self : MediaCasStateException,
) -> @JavaLang.Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn MediaCasStateException::stack_trace(
  self : MediaCasStateException,
) -> @JniRuntime.JObjectArray[@JavaLang.StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn MediaCasStateException::set_stack_trace(
  self : MediaCasStateException,
  stack_trace : @JniRuntime.JObjectArray[@JavaLang.StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] MediaCasStateException::add_suppressed(
  self : MediaCasStateException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn MediaCasStateException::suppressed(
  self : MediaCasStateException,
) -> @JniRuntime.JObjectArray[@JavaLang.Throwable] {
  self.as_throwable().suppressed()
}
