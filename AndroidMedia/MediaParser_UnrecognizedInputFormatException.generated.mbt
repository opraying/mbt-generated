///|
/// Thrown if all parser implementations provided to `#create` failed to sniff the input content.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaParser.UnrecognizedInputFormatException>
/// java: android.media.MediaParser$UnrecognizedInputFormatException
pub struct MediaParser_UnrecognizedInputFormatException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MediaParser_UnrecognizedInputFormatException with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MediaParser_UnrecognizedInputFormatException with fn from_jobject(
  obj,
) {
  MediaParser_UnrecognizedInputFormatException(obj)
}

///|
pub impl @JniRuntime.JavaObject for MediaParser_UnrecognizedInputFormatException with fn static_class_name() {
  Some(b"android/media/MediaParser$UnrecognizedInputFormatException")
}

///|
pub impl Eq for MediaParser_UnrecognizedInputFormatException with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for MediaParser_UnrecognizedInputFormatException with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MediaParser_UnrecognizedInputFormatException with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MediaParser_UnrecognizedInputFormatException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MediaParser_UnrecognizedInputFormatException with Eq::{
  equal,
  not_equal,
}

///|
pub extend MediaParser_UnrecognizedInputFormatException with Hash::{
  hash_combine,
  hash,
}

///|
pub extend MediaParser_UnrecognizedInputFormatException with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for MediaParser_UnrecognizedInputFormatException with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "MediaParser_UnrecognizedInputFormatException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MediaParser_UnrecognizedInputFormatException with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsMediaParser_UnrecognizedInputFormatException {
  fn as_media_parser_unrecognized_input_format_exception(Self) -> MediaParser_UnrecognizedInputFormatException
}

///|
pub impl IsMediaParser_UnrecognizedInputFormatException for MediaParser_UnrecognizedInputFormatException with fn as_media_parser_unrecognized_input_format_exception(
  self,
) {
  self
}

///|
pub extend MediaParser_UnrecognizedInputFormatException with IsMediaParser_UnrecognizedInputFormatException::{
  as_media_parser_unrecognized_input_format_exception,
}

///|
pub impl @JavaIo.IsIOException for MediaParser_UnrecognizedInputFormatException with fn as_io_exception(
  self,
) {
  @JavaIo.IOException::from_jobject(self.0)
}

///|
pub extend MediaParser_UnrecognizedInputFormatException with @JavaIo.IsIOException::{
  as_io_exception,
}

///|
pub impl @JavaIo.IsSerializable for MediaParser_UnrecognizedInputFormatException with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend MediaParser_UnrecognizedInputFormatException with @JavaIo.IsSerializable::{
  as_serializable,
}

///|
pub impl @JavaLang.IsException for MediaParser_UnrecognizedInputFormatException with fn as_exception(
  self,
) {
  @JavaLang.Exception::from_jobject(self.0)
}

///|
pub extend MediaParser_UnrecognizedInputFormatException with @JavaLang.IsException::{
  as_exception,
}

///|
pub impl @JavaLang.IsObject for MediaParser_UnrecognizedInputFormatException with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MediaParser_UnrecognizedInputFormatException with @JavaLang.IsObject::{
  as_object,
}

///|
pub impl @JavaLang.IsThrowable for MediaParser_UnrecognizedInputFormatException with fn as_throwable(
  self,
) {
  @JavaLang.Throwable::from_jobject(self.0)
}

///|
pub extend MediaParser_UnrecognizedInputFormatException with @JavaLang.IsThrowable::{
  as_throwable,
}

///|
pub fn[T : @JniRuntime.JavaObject] MediaParser_UnrecognizedInputFormatException::cast(
  obj : T,
) -> MediaParser_UnrecognizedInputFormatException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn MediaParser_UnrecognizedInputFormatException::message(
  self : MediaParser_UnrecognizedInputFormatException,
) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn MediaParser_UnrecognizedInputFormatException::localized_message(
  self : MediaParser_UnrecognizedInputFormatException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn MediaParser_UnrecognizedInputFormatException::cause(
  self : MediaParser_UnrecognizedInputFormatException,
) -> @JavaLang.Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] MediaParser_UnrecognizedInputFormatException::init_cause(
  self : MediaParser_UnrecognizedInputFormatException,
  cause : T?,
) -> @JavaLang.Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn MediaParser_UnrecognizedInputFormatException::to_string_(
  self : MediaParser_UnrecognizedInputFormatException,
) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn MediaParser_UnrecognizedInputFormatException::print_stack_trace(
  self : MediaParser_UnrecognizedInputFormatException,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn MediaParser_UnrecognizedInputFormatException::fill_in_stack_trace(
  self : MediaParser_UnrecognizedInputFormatException,
) -> @JavaLang.Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn MediaParser_UnrecognizedInputFormatException::stack_trace(
  self : MediaParser_UnrecognizedInputFormatException,
) -> @JniRuntime.JObjectArray[@JavaLang.StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn MediaParser_UnrecognizedInputFormatException::set_stack_trace(
  self : MediaParser_UnrecognizedInputFormatException,
  stack_trace : @JniRuntime.JObjectArray[@JavaLang.StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] MediaParser_UnrecognizedInputFormatException::add_suppressed(
  self : MediaParser_UnrecognizedInputFormatException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn MediaParser_UnrecognizedInputFormatException::suppressed(
  self : MediaParser_UnrecognizedInputFormatException,
) -> @JniRuntime.JObjectArray[@JavaLang.Throwable] {
  self.as_throwable().suppressed()
}
