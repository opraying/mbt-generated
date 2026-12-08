///|
/// Exception thrown when an operation on a MediaCas object is attempted before it's provisioned successfully.
/// Docs: <https://developer.android.com/reference/android/media/MediaCasException.NotProvisionedException>
/// java: android.media.MediaCasException$NotProvisionedException
pub struct MediaCasException_NotProvisionedException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MediaCasException_NotProvisionedException with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MediaCasException_NotProvisionedException with fn from_jobject(
  obj,
) {
  MediaCasException_NotProvisionedException(obj)
}

///|
pub impl @JniRuntime.JavaObject for MediaCasException_NotProvisionedException with fn static_class_name() {
  Some(b"android/media/MediaCasException$NotProvisionedException")
}

///|
pub impl Eq for MediaCasException_NotProvisionedException with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for MediaCasException_NotProvisionedException with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MediaCasException_NotProvisionedException with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MediaCasException_NotProvisionedException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MediaCasException_NotProvisionedException with Eq::{equal, not_equal}

///|
pub extend MediaCasException_NotProvisionedException with Hash::{
  hash_combine,
  hash,
}

///|
pub extend MediaCasException_NotProvisionedException with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for MediaCasException_NotProvisionedException with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "MediaCasException_NotProvisionedException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MediaCasException_NotProvisionedException with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsMediaCasException_NotProvisionedException {
  fn as_media_cas_exception_not_provisioned_exception(Self) -> MediaCasException_NotProvisionedException
}

///|
pub impl IsMediaCasException_NotProvisionedException for MediaCasException_NotProvisionedException with fn as_media_cas_exception_not_provisioned_exception(
  self,
) {
  self
}

///|
pub extend MediaCasException_NotProvisionedException with IsMediaCasException_NotProvisionedException::{
  as_media_cas_exception_not_provisioned_exception,
}

///|
pub impl IsMediaCasException for MediaCasException_NotProvisionedException with fn as_media_cas_exception(
  self,
) {
  MediaCasException::from_jobject(self.0)
}

///|
pub extend MediaCasException_NotProvisionedException with IsMediaCasException::{
  as_media_cas_exception,
}

///|
pub impl @JavaIo.IsSerializable for MediaCasException_NotProvisionedException with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend MediaCasException_NotProvisionedException with @JavaIo.IsSerializable::{
  as_serializable,
}

///|
pub impl @JavaLang.IsException for MediaCasException_NotProvisionedException with fn as_exception(
  self,
) {
  @JavaLang.Exception::from_jobject(self.0)
}

///|
pub extend MediaCasException_NotProvisionedException with @JavaLang.IsException::{
  as_exception,
}

///|
pub impl @JavaLang.IsObject for MediaCasException_NotProvisionedException with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MediaCasException_NotProvisionedException with @JavaLang.IsObject::{
  as_object,
}

///|
pub impl @JavaLang.IsThrowable for MediaCasException_NotProvisionedException with fn as_throwable(
  self,
) {
  @JavaLang.Throwable::from_jobject(self.0)
}

///|
pub extend MediaCasException_NotProvisionedException with @JavaLang.IsThrowable::{
  as_throwable,
}

///|
pub fn[T : @JniRuntime.JavaObject] MediaCasException_NotProvisionedException::cast(
  obj : T,
) -> MediaCasException_NotProvisionedException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn MediaCasException_NotProvisionedException::message(
  self : MediaCasException_NotProvisionedException,
) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn MediaCasException_NotProvisionedException::localized_message(
  self : MediaCasException_NotProvisionedException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn MediaCasException_NotProvisionedException::cause(
  self : MediaCasException_NotProvisionedException,
) -> @JavaLang.Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] MediaCasException_NotProvisionedException::init_cause(
  self : MediaCasException_NotProvisionedException,
  cause : T?,
) -> @JavaLang.Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn MediaCasException_NotProvisionedException::to_string_(
  self : MediaCasException_NotProvisionedException,
) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn MediaCasException_NotProvisionedException::print_stack_trace(
  self : MediaCasException_NotProvisionedException,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn MediaCasException_NotProvisionedException::fill_in_stack_trace(
  self : MediaCasException_NotProvisionedException,
) -> @JavaLang.Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn MediaCasException_NotProvisionedException::stack_trace(
  self : MediaCasException_NotProvisionedException,
) -> @JniRuntime.JObjectArray[@JavaLang.StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn MediaCasException_NotProvisionedException::set_stack_trace(
  self : MediaCasException_NotProvisionedException,
  stack_trace : @JniRuntime.JObjectArray[@JavaLang.StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] MediaCasException_NotProvisionedException::add_suppressed(
  self : MediaCasException_NotProvisionedException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn MediaCasException_NotProvisionedException::suppressed(
  self : MediaCasException_NotProvisionedException,
) -> @JniRuntime.JObjectArray[@JavaLang.Throwable] {
  self.as_throwable().suppressed()
}
