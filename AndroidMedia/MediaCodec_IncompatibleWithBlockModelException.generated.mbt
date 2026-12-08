///|
/// Thrown when the codec is configured for block model and an incompatible API is called.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec.IncompatibleWithBlockModelException>
/// java: android.media.MediaCodec$IncompatibleWithBlockModelException
pub struct MediaCodec_IncompatibleWithBlockModelException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MediaCodec_IncompatibleWithBlockModelException with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MediaCodec_IncompatibleWithBlockModelException with fn from_jobject(
  obj,
) {
  MediaCodec_IncompatibleWithBlockModelException(obj)
}

///|
pub impl @JniRuntime.JavaObject for MediaCodec_IncompatibleWithBlockModelException with fn static_class_name() {
  Some(b"android/media/MediaCodec$IncompatibleWithBlockModelException")
}

///|
pub impl Eq for MediaCodec_IncompatibleWithBlockModelException with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for MediaCodec_IncompatibleWithBlockModelException with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MediaCodec_IncompatibleWithBlockModelException with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MediaCodec_IncompatibleWithBlockModelException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MediaCodec_IncompatibleWithBlockModelException with Eq::{
  equal,
  not_equal,
}

///|
pub extend MediaCodec_IncompatibleWithBlockModelException with Hash::{
  hash_combine,
  hash,
}

///|
pub extend MediaCodec_IncompatibleWithBlockModelException with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for MediaCodec_IncompatibleWithBlockModelException with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "MediaCodec_IncompatibleWithBlockModelException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MediaCodec_IncompatibleWithBlockModelException with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsMediaCodec_IncompatibleWithBlockModelException {
  fn as_media_codec_incompatible_with_block_model_exception(Self) -> MediaCodec_IncompatibleWithBlockModelException
}

///|
pub impl IsMediaCodec_IncompatibleWithBlockModelException for MediaCodec_IncompatibleWithBlockModelException with fn as_media_codec_incompatible_with_block_model_exception(
  self,
) {
  self
}

///|
pub extend MediaCodec_IncompatibleWithBlockModelException with IsMediaCodec_IncompatibleWithBlockModelException::{
  as_media_codec_incompatible_with_block_model_exception,
}

///|
pub impl @JavaIo.IsSerializable for MediaCodec_IncompatibleWithBlockModelException with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend MediaCodec_IncompatibleWithBlockModelException with @JavaIo.IsSerializable::{
  as_serializable,
}

///|
pub impl @JavaLang.IsException for MediaCodec_IncompatibleWithBlockModelException with fn as_exception(
  self,
) {
  @JavaLang.Exception::from_jobject(self.0)
}

///|
pub extend MediaCodec_IncompatibleWithBlockModelException with @JavaLang.IsException::{
  as_exception,
}

///|
pub impl @JavaLang.IsObject for MediaCodec_IncompatibleWithBlockModelException with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MediaCodec_IncompatibleWithBlockModelException with @JavaLang.IsObject::{
  as_object,
}

///|
pub impl @JavaLang.IsRuntimeException for MediaCodec_IncompatibleWithBlockModelException with fn as_runtime_exception(
  self,
) {
  @JavaLang.RuntimeException::from_jobject(self.0)
}

///|
pub extend MediaCodec_IncompatibleWithBlockModelException with @JavaLang.IsRuntimeException::{
  as_runtime_exception,
}

///|
pub impl @JavaLang.IsThrowable for MediaCodec_IncompatibleWithBlockModelException with fn as_throwable(
  self,
) {
  @JavaLang.Throwable::from_jobject(self.0)
}

///|
pub extend MediaCodec_IncompatibleWithBlockModelException with @JavaLang.IsThrowable::{
  as_throwable,
}

///|
pub fn[T : @JniRuntime.JavaObject] MediaCodec_IncompatibleWithBlockModelException::cast(
  obj : T,
) -> MediaCodec_IncompatibleWithBlockModelException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn MediaCodec_IncompatibleWithBlockModelException::message(
  self : MediaCodec_IncompatibleWithBlockModelException,
) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn MediaCodec_IncompatibleWithBlockModelException::localized_message(
  self : MediaCodec_IncompatibleWithBlockModelException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn MediaCodec_IncompatibleWithBlockModelException::cause(
  self : MediaCodec_IncompatibleWithBlockModelException,
) -> @JavaLang.Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] MediaCodec_IncompatibleWithBlockModelException::init_cause(
  self : MediaCodec_IncompatibleWithBlockModelException,
  cause : T?,
) -> @JavaLang.Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn MediaCodec_IncompatibleWithBlockModelException::to_string_(
  self : MediaCodec_IncompatibleWithBlockModelException,
) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn MediaCodec_IncompatibleWithBlockModelException::print_stack_trace(
  self : MediaCodec_IncompatibleWithBlockModelException,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn MediaCodec_IncompatibleWithBlockModelException::fill_in_stack_trace(
  self : MediaCodec_IncompatibleWithBlockModelException,
) -> @JavaLang.Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn MediaCodec_IncompatibleWithBlockModelException::stack_trace(
  self : MediaCodec_IncompatibleWithBlockModelException,
) -> @JniRuntime.JObjectArray[@JavaLang.StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn MediaCodec_IncompatibleWithBlockModelException::set_stack_trace(
  self : MediaCodec_IncompatibleWithBlockModelException,
  stack_trace : @JniRuntime.JObjectArray[@JavaLang.StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] MediaCodec_IncompatibleWithBlockModelException::add_suppressed(
  self : MediaCodec_IncompatibleWithBlockModelException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn MediaCodec_IncompatibleWithBlockModelException::suppressed(
  self : MediaCodec_IncompatibleWithBlockModelException,
) -> @JniRuntime.JObjectArray[@JavaLang.Throwable] {
  self.as_throwable().suppressed()
}
