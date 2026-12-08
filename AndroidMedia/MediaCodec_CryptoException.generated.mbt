///|
/// Thrown when a crypto error occurs while queueing a secure input buffer.
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec.CryptoException>
/// java: android.media.MediaCodec$CryptoException
pub struct MediaCodec_CryptoException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MediaCodec_CryptoException with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MediaCodec_CryptoException with fn from_jobject(
  obj,
) {
  MediaCodec_CryptoException(obj)
}

///|
pub impl @JniRuntime.JavaObject for MediaCodec_CryptoException with fn static_class_name() {
  Some(b"android/media/MediaCodec$CryptoException")
}

///|
pub impl Eq for MediaCodec_CryptoException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MediaCodec_CryptoException with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MediaCodec_CryptoException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MediaCodec_CryptoException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MediaCodec_CryptoException with Eq::{equal, not_equal}

///|
pub extend MediaCodec_CryptoException with Hash::{hash_combine, hash}

///|
pub extend MediaCodec_CryptoException with Show::{output, to_string}

///|
pub impl @debug.Debug for MediaCodec_CryptoException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MediaCodec_CryptoException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MediaCodec_CryptoException with @debug.Debug::{to_repr}

///|
pub(open) trait IsMediaCodec_CryptoException {
  fn as_media_codec_crypto_exception(Self) -> MediaCodec_CryptoException
}

///|
pub impl IsMediaCodec_CryptoException for MediaCodec_CryptoException with fn as_media_codec_crypto_exception(
  self,
) {
  self
}

///|
pub extend MediaCodec_CryptoException with IsMediaCodec_CryptoException::{
  as_media_codec_crypto_exception,
}

///|
pub impl IsMediaDrmThrowable for MediaCodec_CryptoException with fn as_media_drm_throwable(
  self,
) {
  MediaDrmThrowable::from_jobject(self.0)
}

///|
pub extend MediaCodec_CryptoException with IsMediaDrmThrowable::{
  as_media_drm_throwable,
}

///|
pub impl @JavaIo.IsSerializable for MediaCodec_CryptoException with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend MediaCodec_CryptoException with @JavaIo.IsSerializable::{
  as_serializable,
}

///|
pub impl @JavaLang.IsException for MediaCodec_CryptoException with fn as_exception(
  self,
) {
  @JavaLang.Exception::from_jobject(self.0)
}

///|
pub extend MediaCodec_CryptoException with @JavaLang.IsException::{as_exception}

///|
pub impl @JavaLang.IsObject for MediaCodec_CryptoException with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MediaCodec_CryptoException with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsRuntimeException for MediaCodec_CryptoException with fn as_runtime_exception(
  self,
) {
  @JavaLang.RuntimeException::from_jobject(self.0)
}

///|
pub extend MediaCodec_CryptoException with @JavaLang.IsRuntimeException::{
  as_runtime_exception,
}

///|
pub impl @JavaLang.IsThrowable for MediaCodec_CryptoException with fn as_throwable(
  self,
) {
  @JavaLang.Throwable::from_jobject(self.0)
}

///|
pub extend MediaCodec_CryptoException with @JavaLang.IsThrowable::{as_throwable}

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec.CryptoException#ERROR_FRAME_TOO_LARGE>
pub const MediaCodec_CryptoException_ERROR_FRAME_TOO_LARGE : Int32 = 8

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec.CryptoException#ERROR_INSUFFICIENT_OUTPUT_PROTECTION>
pub const MediaCodec_CryptoException_ERROR_INSUFFICIENT_OUTPUT_PROTECTION : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec.CryptoException#ERROR_INSUFFICIENT_SECURITY>
pub const MediaCodec_CryptoException_ERROR_INSUFFICIENT_SECURITY : Int32 = 7

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec.CryptoException#ERROR_KEY_EXPIRED>
pub const MediaCodec_CryptoException_ERROR_KEY_EXPIRED : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec.CryptoException#ERROR_LOST_STATE>
pub const MediaCodec_CryptoException_ERROR_LOST_STATE : Int32 = 9

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec.CryptoException#ERROR_NO_KEY>
pub const MediaCodec_CryptoException_ERROR_NO_KEY : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec.CryptoException#ERROR_RESOURCE_BUSY>
pub const MediaCodec_CryptoException_ERROR_RESOURCE_BUSY : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec.CryptoException#ERROR_SESSION_NOT_OPENED>
pub const MediaCodec_CryptoException_ERROR_SESSION_NOT_OPENED : Int32 = 5

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec.CryptoException#ERROR_UNSUPPORTED_OPERATION>
pub const MediaCodec_CryptoException_ERROR_UNSUPPORTED_OPERATION : Int32 = 6

///|
let m_media_codec_crypto_exception__crypto_info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCodec$CryptoException", b"getCryptoInfo", b"()Landroid/media/MediaCodec$CryptoInfo;",
  false,
)

///|
/// Returns CryptoInfo associated with this `CryptoException` if any
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec.CryptoException#getCryptoInfo()>
pub fn MediaCodec_CryptoException::crypto_info(
  self : MediaCodec_CryptoException,
) -> MediaCodec_CryptoInfo? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_media_codec_crypto_exception__crypto_info.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(MediaCodec_CryptoInfo::from_jobject(obj))
  }
}

///|
pub fn MediaCodec_CryptoException::crypto_info_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_media_codec_crypto_exception__error_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCodec$CryptoException", b"getErrorCode", b"()I", false,
)

///|
/// Returns error code associated with this `CryptoException`.
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec.CryptoException#getErrorCode()>
pub fn MediaCodec_CryptoException::error_code(
  self : MediaCodec_CryptoException,
) -> Int32 {
  let value = m_media_codec_crypto_exception__error_code.invoke_i32_0(self.0)
  value
}

///|
let m_media_codec_crypto_exception__error_context : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCodec$CryptoException", b"getErrorContext", b"()I", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec.CryptoException#getErrorContext()>
pub fn MediaCodec_CryptoException::error_context(
  self : MediaCodec_CryptoException,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_media_codec_crypto_exception__error_context.invoke_i32_0(self.0)
  value
}

///|
pub fn MediaCodec_CryptoException::error_context_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_media_codec_crypto_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCodec$CryptoException", b"<init>", b"(ILjava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec.CryptoException#CryptoException(int,%20java.lang.String)>
pub fn MediaCodec_CryptoException::new(
  error_code : Int32,
  detail_message : String?,
) -> MediaCodec_CryptoException {
  let args = m_media_codec_crypto_exception__new.borrow_args(2)
  args.set_i32(0, error_code)
  args.set_string_opt(1, detail_message)
  let made = m_media_codec_crypto_exception__new.invoke_new(args)
  args.drop_locals()
  m_media_codec_crypto_exception__new.release_args()
  match made {
    Some(obj) => MediaCodec_CryptoException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      MediaCodec_CryptoException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_media_codec_crypto_exception__oem_error : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCodec$CryptoException", b"getOemError", b"()I", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec.CryptoException#getOemError()>
pub fn MediaCodec_CryptoException::oem_error(
  self : MediaCodec_CryptoException,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_media_codec_crypto_exception__oem_error.invoke_i32_0(self.0)
  value
}

///|
pub fn MediaCodec_CryptoException::oem_error_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_media_codec_crypto_exception__vendor_error : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCodec$CryptoException", b"getVendorError", b"()I", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec.CryptoException#getVendorError()>
pub fn MediaCodec_CryptoException::vendor_error(
  self : MediaCodec_CryptoException,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_media_codec_crypto_exception__vendor_error.invoke_i32_0(self.0)
  value
}

///|
pub fn MediaCodec_CryptoException::vendor_error_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
pub fn[T : @JniRuntime.JavaObject] MediaCodec_CryptoException::cast(
  obj : T,
) -> MediaCodec_CryptoException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn MediaCodec_CryptoException::message(
  self : MediaCodec_CryptoException,
) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn MediaCodec_CryptoException::localized_message(
  self : MediaCodec_CryptoException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn MediaCodec_CryptoException::cause(
  self : MediaCodec_CryptoException,
) -> @JavaLang.Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] MediaCodec_CryptoException::init_cause(
  self : MediaCodec_CryptoException,
  cause : T?,
) -> @JavaLang.Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn MediaCodec_CryptoException::to_string_(
  self : MediaCodec_CryptoException,
) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn MediaCodec_CryptoException::print_stack_trace(
  self : MediaCodec_CryptoException,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn MediaCodec_CryptoException::fill_in_stack_trace(
  self : MediaCodec_CryptoException,
) -> @JavaLang.Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn MediaCodec_CryptoException::stack_trace(
  self : MediaCodec_CryptoException,
) -> @JniRuntime.JObjectArray[@JavaLang.StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn MediaCodec_CryptoException::set_stack_trace(
  self : MediaCodec_CryptoException,
  stack_trace : @JniRuntime.JObjectArray[@JavaLang.StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] MediaCodec_CryptoException::add_suppressed(
  self : MediaCodec_CryptoException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn MediaCodec_CryptoException::suppressed(
  self : MediaCodec_CryptoException,
) -> @JniRuntime.JObjectArray[@JavaLang.Throwable] {
  self.as_throwable().suppressed()
}
