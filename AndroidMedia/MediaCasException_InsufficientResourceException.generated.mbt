///|
/// Exception thrown when an operation on a MediaCas object is attempted and hardware resources are not sufficient to allocate, due to client's lower priority.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaCasException.InsufficientResourceException>
/// java: android.media.MediaCasException$InsufficientResourceException
pub struct MediaCasException_InsufficientResourceException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MediaCasException_InsufficientResourceException with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MediaCasException_InsufficientResourceException with fn from_jobject(
  obj,
) {
  MediaCasException_InsufficientResourceException(obj)
}

///|
pub impl @JniRuntime.JavaObject for MediaCasException_InsufficientResourceException with fn static_class_name() {
  Some(b"android/media/MediaCasException$InsufficientResourceException")
}

///|
pub impl Eq for MediaCasException_InsufficientResourceException with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for MediaCasException_InsufficientResourceException with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MediaCasException_InsufficientResourceException with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MediaCasException_InsufficientResourceException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MediaCasException_InsufficientResourceException with Eq::{
  equal,
  not_equal,
}

///|
pub extend MediaCasException_InsufficientResourceException with Hash::{
  hash_combine,
  hash,
}

///|
pub extend MediaCasException_InsufficientResourceException with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for MediaCasException_InsufficientResourceException with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "MediaCasException_InsufficientResourceException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MediaCasException_InsufficientResourceException with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsMediaCasException_InsufficientResourceException {
  fn as_media_cas_exception_insufficient_resource_exception(Self) -> MediaCasException_InsufficientResourceException
}

///|
pub impl IsMediaCasException_InsufficientResourceException for MediaCasException_InsufficientResourceException with fn as_media_cas_exception_insufficient_resource_exception(
  self,
) {
  self
}

///|
pub extend MediaCasException_InsufficientResourceException with IsMediaCasException_InsufficientResourceException::{
  as_media_cas_exception_insufficient_resource_exception,
}

///|
pub impl IsMediaCasException for MediaCasException_InsufficientResourceException with fn as_media_cas_exception(
  self,
) {
  MediaCasException::from_jobject(self.0)
}

///|
pub extend MediaCasException_InsufficientResourceException with IsMediaCasException::{
  as_media_cas_exception,
}

///|
pub impl @JavaIo.IsSerializable for MediaCasException_InsufficientResourceException with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend MediaCasException_InsufficientResourceException with @JavaIo.IsSerializable::{
  as_serializable,
}

///|
pub impl @JavaLang.IsException for MediaCasException_InsufficientResourceException with fn as_exception(
  self,
) {
  @JavaLang.Exception::from_jobject(self.0)
}

///|
pub extend MediaCasException_InsufficientResourceException with @JavaLang.IsException::{
  as_exception,
}

///|
pub impl @JavaLang.IsObject for MediaCasException_InsufficientResourceException with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MediaCasException_InsufficientResourceException with @JavaLang.IsObject::{
  as_object,
}

///|
pub impl @JavaLang.IsThrowable for MediaCasException_InsufficientResourceException with fn as_throwable(
  self,
) {
  @JavaLang.Throwable::from_jobject(self.0)
}

///|
pub extend MediaCasException_InsufficientResourceException with @JavaLang.IsThrowable::{
  as_throwable,
}

///|
pub fn[T : @JniRuntime.JavaObject] MediaCasException_InsufficientResourceException::cast(
  obj : T,
) -> MediaCasException_InsufficientResourceException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn MediaCasException_InsufficientResourceException::message(
  self : MediaCasException_InsufficientResourceException,
) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn MediaCasException_InsufficientResourceException::localized_message(
  self : MediaCasException_InsufficientResourceException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn MediaCasException_InsufficientResourceException::cause(
  self : MediaCasException_InsufficientResourceException,
) -> @JavaLang.Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] MediaCasException_InsufficientResourceException::init_cause(
  self : MediaCasException_InsufficientResourceException,
  cause : T?,
) -> @JavaLang.Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn MediaCasException_InsufficientResourceException::to_string_(
  self : MediaCasException_InsufficientResourceException,
) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn MediaCasException_InsufficientResourceException::print_stack_trace(
  self : MediaCasException_InsufficientResourceException,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn MediaCasException_InsufficientResourceException::fill_in_stack_trace(
  self : MediaCasException_InsufficientResourceException,
) -> @JavaLang.Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn MediaCasException_InsufficientResourceException::stack_trace(
  self : MediaCasException_InsufficientResourceException,
) -> @JniRuntime.JObjectArray[@JavaLang.StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn MediaCasException_InsufficientResourceException::set_stack_trace(
  self : MediaCasException_InsufficientResourceException,
  stack_trace : @JniRuntime.JObjectArray[@JavaLang.StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] MediaCasException_InsufficientResourceException::add_suppressed(
  self : MediaCasException_InsufficientResourceException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn MediaCasException_InsufficientResourceException::suppressed(
  self : MediaCasException_InsufficientResourceException,
) -> @JniRuntime.JObjectArray[@JavaLang.Throwable] {
  self.as_throwable().suppressed()
}
