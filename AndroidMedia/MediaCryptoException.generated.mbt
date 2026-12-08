///|
/// Exception thrown if MediaCrypto object could not be instantiated or if unable to perform an operation on the MediaCrypto object.
/// Docs: <https://developer.android.com/reference/android/media/MediaCryptoException>
/// java: android.media.MediaCryptoException
pub struct MediaCryptoException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MediaCryptoException with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MediaCryptoException with fn from_jobject(
  obj,
) {
  MediaCryptoException(obj)
}

///|
pub impl @JniRuntime.JavaObject for MediaCryptoException with fn static_class_name() {
  Some(b"android/media/MediaCryptoException")
}

///|
pub impl Eq for MediaCryptoException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MediaCryptoException with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MediaCryptoException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MediaCryptoException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MediaCryptoException with Eq::{equal, not_equal}

///|
pub extend MediaCryptoException with Hash::{hash_combine, hash}

///|
pub extend MediaCryptoException with Show::{output, to_string}

///|
pub impl @debug.Debug for MediaCryptoException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MediaCryptoException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MediaCryptoException with @debug.Debug::{to_repr}

///|
pub(open) trait IsMediaCryptoException {
  fn as_media_crypto_exception(Self) -> MediaCryptoException
}

///|
pub impl IsMediaCryptoException for MediaCryptoException with fn as_media_crypto_exception(
  self,
) {
  self
}

///|
pub extend MediaCryptoException with IsMediaCryptoException::{
  as_media_crypto_exception,
}

///|
pub impl IsMediaDrmThrowable for MediaCryptoException with fn as_media_drm_throwable(
  self,
) {
  MediaDrmThrowable::from_jobject(self.0)
}

///|
pub extend MediaCryptoException with IsMediaDrmThrowable::{
  as_media_drm_throwable,
}

///|
pub impl @JavaIo.IsSerializable for MediaCryptoException with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend MediaCryptoException with @JavaIo.IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsException for MediaCryptoException with fn as_exception(
  self,
) {
  @JavaLang.Exception::from_jobject(self.0)
}

///|
pub extend MediaCryptoException with @JavaLang.IsException::{as_exception}

///|
pub impl @JavaLang.IsObject for MediaCryptoException with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MediaCryptoException with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsThrowable for MediaCryptoException with fn as_throwable(
  self,
) {
  @JavaLang.Throwable::from_jobject(self.0)
}

///|
pub extend MediaCryptoException with @JavaLang.IsThrowable::{as_throwable}

///|
let m_media_crypto_exception__error_context : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCryptoException", b"getErrorContext", b"()I", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaCryptoException#getErrorContext()>
pub fn MediaCryptoException::error_context(
  self : MediaCryptoException,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_media_crypto_exception__error_context.invoke_i32_0(self.0)
  value
}

///|
pub fn MediaCryptoException::error_context_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_media_crypto_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCryptoException", b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCryptoException#MediaCryptoException(java.lang.String)>
pub fn MediaCryptoException::new(
  detail_message : String?,
) -> MediaCryptoException {
  let args = m_media_crypto_exception__new.borrow_args(1)
  args.set_string_opt(0, detail_message)
  let made = m_media_crypto_exception__new.invoke_new(args)
  args.drop_locals()
  m_media_crypto_exception__new.release_args()
  match made {
    Some(obj) => MediaCryptoException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      MediaCryptoException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_media_crypto_exception__oem_error : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCryptoException", b"getOemError", b"()I", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaCryptoException#getOemError()>
pub fn MediaCryptoException::oem_error(
  self : MediaCryptoException,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_media_crypto_exception__oem_error.invoke_i32_0(self.0)
  value
}

///|
pub fn MediaCryptoException::oem_error_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_media_crypto_exception__vendor_error : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCryptoException", b"getVendorError", b"()I", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaCryptoException#getVendorError()>
pub fn MediaCryptoException::vendor_error(
  self : MediaCryptoException,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_media_crypto_exception__vendor_error.invoke_i32_0(self.0)
  value
}

///|
pub fn MediaCryptoException::vendor_error_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
pub fn[T : @JniRuntime.JavaObject] MediaCryptoException::cast(
  obj : T,
) -> MediaCryptoException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn MediaCryptoException::message(self : MediaCryptoException) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn MediaCryptoException::localized_message(
  self : MediaCryptoException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn MediaCryptoException::cause(
  self : MediaCryptoException,
) -> @JavaLang.Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] MediaCryptoException::init_cause(
  self : MediaCryptoException,
  cause : T?,
) -> @JavaLang.Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn MediaCryptoException::to_string_(self : MediaCryptoException) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn MediaCryptoException::print_stack_trace(
  self : MediaCryptoException,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn MediaCryptoException::fill_in_stack_trace(
  self : MediaCryptoException,
) -> @JavaLang.Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn MediaCryptoException::stack_trace(
  self : MediaCryptoException,
) -> @JniRuntime.JObjectArray[@JavaLang.StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn MediaCryptoException::set_stack_trace(
  self : MediaCryptoException,
  stack_trace : @JniRuntime.JObjectArray[@JavaLang.StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] MediaCryptoException::add_suppressed(
  self : MediaCryptoException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn MediaCryptoException::suppressed(
  self : MediaCryptoException,
) -> @JniRuntime.JObjectArray[@JavaLang.Throwable] {
  self.as_throwable().suppressed()
}
