///|
/// Thrown when an internal codec error occurs.
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec.CodecException>
/// java: android.media.MediaCodec$CodecException
pub struct MediaCodec_CodecException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MediaCodec_CodecException with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MediaCodec_CodecException with fn from_jobject(
  obj,
) {
  MediaCodec_CodecException(obj)
}

///|
pub impl @JniRuntime.JavaObject for MediaCodec_CodecException with fn static_class_name() {
  Some(b"android/media/MediaCodec$CodecException")
}

///|
pub impl Eq for MediaCodec_CodecException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MediaCodec_CodecException with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MediaCodec_CodecException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MediaCodec_CodecException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MediaCodec_CodecException with Eq::{equal, not_equal}

///|
pub extend MediaCodec_CodecException with Hash::{hash_combine, hash}

///|
pub extend MediaCodec_CodecException with Show::{output, to_string}

///|
pub impl @debug.Debug for MediaCodec_CodecException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MediaCodec_CodecException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MediaCodec_CodecException with @debug.Debug::{to_repr}

///|
pub(open) trait IsMediaCodec_CodecException {
  fn as_media_codec_codec_exception(Self) -> MediaCodec_CodecException
}

///|
pub impl IsMediaCodec_CodecException for MediaCodec_CodecException with fn as_media_codec_codec_exception(
  self,
) {
  self
}

///|
pub extend MediaCodec_CodecException with IsMediaCodec_CodecException::{
  as_media_codec_codec_exception,
}

///|
pub impl @JavaIo.IsSerializable for MediaCodec_CodecException with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend MediaCodec_CodecException with @JavaIo.IsSerializable::{
  as_serializable,
}

///|
pub impl @JavaLang.IsException for MediaCodec_CodecException with fn as_exception(
  self,
) {
  @JavaLang.Exception::from_jobject(self.0)
}

///|
pub extend MediaCodec_CodecException with @JavaLang.IsException::{as_exception}

///|
pub impl @JavaLang.IsIllegalStateException for MediaCodec_CodecException with fn as_illegal_state_exception(
  self,
) {
  @JavaLang.IllegalStateException::from_jobject(self.0)
}

///|
pub extend MediaCodec_CodecException with @JavaLang.IsIllegalStateException::{
  as_illegal_state_exception,
}

///|
pub impl @JavaLang.IsObject for MediaCodec_CodecException with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MediaCodec_CodecException with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsRuntimeException for MediaCodec_CodecException with fn as_runtime_exception(
  self,
) {
  @JavaLang.RuntimeException::from_jobject(self.0)
}

///|
pub extend MediaCodec_CodecException with @JavaLang.IsRuntimeException::{
  as_runtime_exception,
}

///|
pub impl @JavaLang.IsThrowable for MediaCodec_CodecException with fn as_throwable(
  self,
) {
  @JavaLang.Throwable::from_jobject(self.0)
}

///|
pub extend MediaCodec_CodecException with @JavaLang.IsThrowable::{as_throwable}

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec.CodecException#ERROR_INSUFFICIENT_RESOURCE>
pub const MediaCodec_CodecException_ERROR_INSUFFICIENT_RESOURCE : Int32 = 1100

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec.CodecException#ERROR_RECLAIMED>
pub const MediaCodec_CodecException_ERROR_RECLAIMED : Int32 = 1101

///|
let m_media_codec_codec_exception__diagnostic_info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCodec$CodecException", b"getDiagnosticInfo", b"()Ljava/lang/String;",
  false,
)

///|
/// Retrieve a developer-readable diagnostic information string associated with the exception.
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec.CodecException#getDiagnosticInfo()>
pub fn MediaCodec_CodecException::diagnostic_info(
  self : MediaCodec_CodecException,
) -> String {
  let value = m_media_codec_codec_exception__diagnostic_info.invoke_string_0(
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
let m_media_codec_codec_exception__error_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCodec$CodecException", b"getErrorCode", b"()I", false,
)

///|
/// Retrieve the error code associated with a CodecException
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec.CodecException#getErrorCode()>
pub fn MediaCodec_CodecException::error_code(
  self : MediaCodec_CodecException,
) -> Int32 {
  let value = m_media_codec_codec_exception__error_code.invoke_i32_0(self.0)
  value
}

///|
let m_media_codec_codec_exception__is_recoverable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCodec$CodecException", b"isRecoverable", b"()Z", false,
)

///|
/// Returns true if the codec cannot proceed further, but can be recovered by stopping, configuring, and starting again.
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec.CodecException#isRecoverable()>
pub fn MediaCodec_CodecException::is_recoverable(
  self : MediaCodec_CodecException,
) -> Bool {
  let value = m_media_codec_codec_exception__is_recoverable.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_media_codec_codec_exception__is_transient : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCodec$CodecException", b"isTransient", b"()Z", false,
)

///|
/// Returns true if the codec exception is a transient issue, perhaps due to resource constraints, and that the method (or encoding/decoding) may be retried at a later time.
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec.CodecException#isTransient()>
pub fn MediaCodec_CodecException::is_transient(
  self : MediaCodec_CodecException,
) -> Bool {
  let value = m_media_codec_codec_exception__is_transient.invoke_bool_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] MediaCodec_CodecException::cast(
  obj : T,
) -> MediaCodec_CodecException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn MediaCodec_CodecException::message(
  self : MediaCodec_CodecException,
) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn MediaCodec_CodecException::localized_message(
  self : MediaCodec_CodecException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn MediaCodec_CodecException::cause(
  self : MediaCodec_CodecException,
) -> @JavaLang.Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] MediaCodec_CodecException::init_cause(
  self : MediaCodec_CodecException,
  cause : T?,
) -> @JavaLang.Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn MediaCodec_CodecException::to_string_(
  self : MediaCodec_CodecException,
) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn MediaCodec_CodecException::print_stack_trace(
  self : MediaCodec_CodecException,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn MediaCodec_CodecException::fill_in_stack_trace(
  self : MediaCodec_CodecException,
) -> @JavaLang.Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn MediaCodec_CodecException::stack_trace(
  self : MediaCodec_CodecException,
) -> @JniRuntime.JObjectArray[@JavaLang.StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn MediaCodec_CodecException::set_stack_trace(
  self : MediaCodec_CodecException,
  stack_trace : @JniRuntime.JObjectArray[@JavaLang.StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] MediaCodec_CodecException::add_suppressed(
  self : MediaCodec_CodecException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn MediaCodec_CodecException::suppressed(
  self : MediaCodec_CodecException,
) -> @JniRuntime.JObjectArray[@JavaLang.Throwable] {
  self.as_throwable().suppressed()
}
