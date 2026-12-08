///|
/// Base class for MediaCas exceptions
/// Docs: <https://developer.android.com/reference/android/media/MediaCasException>
/// java: android.media.MediaCasException
pub struct MediaCasException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MediaCasException with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MediaCasException with fn from_jobject(obj) {
  MediaCasException(obj)
}

///|
pub impl @JniRuntime.JavaObject for MediaCasException with fn static_class_name() {
  Some(b"android/media/MediaCasException")
}

///|
pub impl Eq for MediaCasException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MediaCasException with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MediaCasException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MediaCasException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MediaCasException with Eq::{equal, not_equal}

///|
pub extend MediaCasException with Hash::{hash_combine, hash}

///|
pub extend MediaCasException with Show::{output, to_string}

///|
pub impl @debug.Debug for MediaCasException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MediaCasException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MediaCasException with @debug.Debug::{to_repr}

///|
pub(open) trait IsMediaCasException {
  fn as_media_cas_exception(Self) -> MediaCasException
}

///|
pub impl IsMediaCasException for MediaCasException with fn as_media_cas_exception(
  self,
) {
  self
}

///|
pub extend MediaCasException with IsMediaCasException::{as_media_cas_exception}

///|
pub impl @JavaIo.IsSerializable for MediaCasException with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend MediaCasException with @JavaIo.IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsException for MediaCasException with fn as_exception(self) {
  @JavaLang.Exception::from_jobject(self.0)
}

///|
pub extend MediaCasException with @JavaLang.IsException::{as_exception}

///|
pub impl @JavaLang.IsObject for MediaCasException with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MediaCasException with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsThrowable for MediaCasException with fn as_throwable(self) {
  @JavaLang.Throwable::from_jobject(self.0)
}

///|
pub extend MediaCasException with @JavaLang.IsThrowable::{as_throwable}

///|
pub fn[T : @JniRuntime.JavaObject] MediaCasException::cast(
  obj : T,
) -> MediaCasException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn MediaCasException::message(self : MediaCasException) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn MediaCasException::localized_message(
  self : MediaCasException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn MediaCasException::cause(
  self : MediaCasException,
) -> @JavaLang.Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] MediaCasException::init_cause(
  self : MediaCasException,
  cause : T?,
) -> @JavaLang.Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn MediaCasException::to_string_(self : MediaCasException) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn MediaCasException::print_stack_trace(self : MediaCasException) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn MediaCasException::fill_in_stack_trace(
  self : MediaCasException,
) -> @JavaLang.Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn MediaCasException::stack_trace(
  self : MediaCasException,
) -> @JniRuntime.JObjectArray[@JavaLang.StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn MediaCasException::set_stack_trace(
  self : MediaCasException,
  stack_trace : @JniRuntime.JObjectArray[@JavaLang.StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] MediaCasException::add_suppressed(
  self : MediaCasException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn MediaCasException::suppressed(
  self : MediaCasException,
) -> @JniRuntime.JObjectArray[@JavaLang.Throwable] {
  self.as_throwable().suppressed()
}
