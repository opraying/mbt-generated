///|
/// Information about an interrupted decode.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/ImageDecoder.DecodeException>
/// java: android.graphics.ImageDecoder$DecodeException
pub struct ImageDecoder_DecodeException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ImageDecoder_DecodeException with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ImageDecoder_DecodeException with fn from_jobject(
  obj,
) {
  ImageDecoder_DecodeException(obj)
}

///|
pub impl @JniRuntime.JavaObject for ImageDecoder_DecodeException with fn static_class_name() {
  Some(b"android/graphics/ImageDecoder$DecodeException")
}

///|
pub impl Eq for ImageDecoder_DecodeException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ImageDecoder_DecodeException with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ImageDecoder_DecodeException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ImageDecoder_DecodeException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ImageDecoder_DecodeException with Eq::{equal, not_equal}

///|
pub extend ImageDecoder_DecodeException with Hash::{hash_combine, hash}

///|
pub extend ImageDecoder_DecodeException with Show::{output, to_string}

///|
pub impl @debug.Debug for ImageDecoder_DecodeException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ImageDecoder_DecodeException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ImageDecoder_DecodeException with @debug.Debug::{to_repr}

///|
pub(open) trait IsImageDecoder_DecodeException {
  fn as_image_decoder_decode_exception(Self) -> ImageDecoder_DecodeException
}

///|
pub impl IsImageDecoder_DecodeException for ImageDecoder_DecodeException with fn as_image_decoder_decode_exception(
  self,
) {
  self
}

///|
pub extend ImageDecoder_DecodeException with IsImageDecoder_DecodeException::{
  as_image_decoder_decode_exception,
}

///|
pub impl @JavaIo.IsIOException for ImageDecoder_DecodeException with fn as_io_exception(
  self,
) {
  @JavaIo.IOException::from_jobject(self.0)
}

///|
pub extend ImageDecoder_DecodeException with @JavaIo.IsIOException::{
  as_io_exception,
}

///|
pub impl @JavaIo.IsSerializable for ImageDecoder_DecodeException with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend ImageDecoder_DecodeException with @JavaIo.IsSerializable::{
  as_serializable,
}

///|
pub impl @JavaLang.IsException for ImageDecoder_DecodeException with fn as_exception(
  self,
) {
  @JavaLang.Exception::from_jobject(self.0)
}

///|
pub extend ImageDecoder_DecodeException with @JavaLang.IsException::{
  as_exception,
}

///|
pub impl @JavaLang.IsObject for ImageDecoder_DecodeException with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ImageDecoder_DecodeException with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsThrowable for ImageDecoder_DecodeException with fn as_throwable(
  self,
) {
  @JavaLang.Throwable::from_jobject(self.0)
}

///|
pub extend ImageDecoder_DecodeException with @JavaLang.IsThrowable::{
  as_throwable,
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/ImageDecoder.DecodeException#SOURCE_EXCEPTION>
pub const ImageDecoder_DecodeException_SOURCE_EXCEPTION : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/graphics/ImageDecoder.DecodeException#SOURCE_INCOMPLETE>
pub const ImageDecoder_DecodeException_SOURCE_INCOMPLETE : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/graphics/ImageDecoder.DecodeException#SOURCE_MALFORMED_DATA>
pub const ImageDecoder_DecodeException_SOURCE_MALFORMED_DATA : Int32 = 3

///|
let m_image_decoder_decode_exception__error : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/ImageDecoder$DecodeException", b"getError", b"()I", false,
)

///|
/// Retrieve the reason that decoding was interrupted.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/ImageDecoder.DecodeException#getError()>
pub fn ImageDecoder_DecodeException::error(
  self : ImageDecoder_DecodeException,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_image_decoder_decode_exception__error.invoke_i32_0(self.0)
  value
}

///|
pub fn ImageDecoder_DecodeException::error_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_image_decoder_decode_exception__source : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/ImageDecoder$DecodeException", b"getSource", b"()Landroid/graphics/ImageDecoder$Source;",
  false,
)

///|
/// Retrieve the `Source Source` that was interrupted.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/ImageDecoder.DecodeException#getSource()>
pub fn ImageDecoder_DecodeException::source(
  self : ImageDecoder_DecodeException,
) -> ImageDecoder_Source raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_image_decoder_decode_exception__source.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ImageDecoder_Source::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ImageDecoder_Source::from_jobject(obj)
  }
}

///|
pub fn ImageDecoder_DecodeException::source_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
pub fn[T : @JniRuntime.JavaObject] ImageDecoder_DecodeException::cast(
  obj : T,
) -> ImageDecoder_DecodeException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn ImageDecoder_DecodeException::message(
  self : ImageDecoder_DecodeException,
) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn ImageDecoder_DecodeException::localized_message(
  self : ImageDecoder_DecodeException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn ImageDecoder_DecodeException::cause(
  self : ImageDecoder_DecodeException,
) -> @JavaLang.Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] ImageDecoder_DecodeException::init_cause(
  self : ImageDecoder_DecodeException,
  cause : T?,
) -> @JavaLang.Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn ImageDecoder_DecodeException::to_string_(
  self : ImageDecoder_DecodeException,
) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn ImageDecoder_DecodeException::print_stack_trace(
  self : ImageDecoder_DecodeException,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn ImageDecoder_DecodeException::fill_in_stack_trace(
  self : ImageDecoder_DecodeException,
) -> @JavaLang.Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn ImageDecoder_DecodeException::stack_trace(
  self : ImageDecoder_DecodeException,
) -> @JniRuntime.JObjectArray[@JavaLang.StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn ImageDecoder_DecodeException::set_stack_trace(
  self : ImageDecoder_DecodeException,
  stack_trace : @JniRuntime.JObjectArray[@JavaLang.StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] ImageDecoder_DecodeException::add_suppressed(
  self : ImageDecoder_DecodeException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn ImageDecoder_DecodeException::suppressed(
  self : ImageDecoder_DecodeException,
) -> @JniRuntime.JObjectArray[@JavaLang.Throwable] {
  self.as_throwable().suppressed()
}
