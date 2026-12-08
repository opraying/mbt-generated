///|
/// Thrown when an error occurs while parsing a media stream.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaParser.ParsingException>
/// java: android.media.MediaParser$ParsingException
pub struct MediaParser_ParsingException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MediaParser_ParsingException with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MediaParser_ParsingException with fn from_jobject(
  obj,
) {
  MediaParser_ParsingException(obj)
}

///|
pub impl @JniRuntime.JavaObject for MediaParser_ParsingException with fn static_class_name() {
  Some(b"android/media/MediaParser$ParsingException")
}

///|
pub impl Eq for MediaParser_ParsingException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MediaParser_ParsingException with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MediaParser_ParsingException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MediaParser_ParsingException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MediaParser_ParsingException with Eq::{equal, not_equal}

///|
pub extend MediaParser_ParsingException with Hash::{hash_combine, hash}

///|
pub extend MediaParser_ParsingException with Show::{output, to_string}

///|
pub impl @debug.Debug for MediaParser_ParsingException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MediaParser_ParsingException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MediaParser_ParsingException with @debug.Debug::{to_repr}

///|
pub(open) trait IsMediaParser_ParsingException {
  fn as_media_parser_parsing_exception(Self) -> MediaParser_ParsingException
}

///|
pub impl IsMediaParser_ParsingException for MediaParser_ParsingException with fn as_media_parser_parsing_exception(
  self,
) {
  self
}

///|
pub extend MediaParser_ParsingException with IsMediaParser_ParsingException::{
  as_media_parser_parsing_exception,
}

///|
pub impl @JavaIo.IsIOException for MediaParser_ParsingException with fn as_io_exception(
  self,
) {
  @JavaIo.IOException::from_jobject(self.0)
}

///|
pub extend MediaParser_ParsingException with @JavaIo.IsIOException::{
  as_io_exception,
}

///|
pub impl @JavaIo.IsSerializable for MediaParser_ParsingException with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend MediaParser_ParsingException with @JavaIo.IsSerializable::{
  as_serializable,
}

///|
pub impl @JavaLang.IsException for MediaParser_ParsingException with fn as_exception(
  self,
) {
  @JavaLang.Exception::from_jobject(self.0)
}

///|
pub extend MediaParser_ParsingException with @JavaLang.IsException::{
  as_exception,
}

///|
pub impl @JavaLang.IsObject for MediaParser_ParsingException with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MediaParser_ParsingException with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsThrowable for MediaParser_ParsingException with fn as_throwable(
  self,
) {
  @JavaLang.Throwable::from_jobject(self.0)
}

///|
pub extend MediaParser_ParsingException with @JavaLang.IsThrowable::{
  as_throwable,
}

///|
pub fn[T : @JniRuntime.JavaObject] MediaParser_ParsingException::cast(
  obj : T,
) -> MediaParser_ParsingException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn MediaParser_ParsingException::message(
  self : MediaParser_ParsingException,
) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn MediaParser_ParsingException::localized_message(
  self : MediaParser_ParsingException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn MediaParser_ParsingException::cause(
  self : MediaParser_ParsingException,
) -> @JavaLang.Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] MediaParser_ParsingException::init_cause(
  self : MediaParser_ParsingException,
  cause : T?,
) -> @JavaLang.Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn MediaParser_ParsingException::to_string_(
  self : MediaParser_ParsingException,
) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn MediaParser_ParsingException::print_stack_trace(
  self : MediaParser_ParsingException,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn MediaParser_ParsingException::fill_in_stack_trace(
  self : MediaParser_ParsingException,
) -> @JavaLang.Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn MediaParser_ParsingException::stack_trace(
  self : MediaParser_ParsingException,
) -> @JniRuntime.JObjectArray[@JavaLang.StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn MediaParser_ParsingException::set_stack_trace(
  self : MediaParser_ParsingException,
  stack_trace : @JniRuntime.JObjectArray[@JavaLang.StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] MediaParser_ParsingException::add_suppressed(
  self : MediaParser_ParsingException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn MediaParser_ParsingException::suppressed(
  self : MediaParser_ParsingException,
) -> @JniRuntime.JObjectArray[@JavaLang.Throwable] {
  self.as_throwable().suppressed()
}
