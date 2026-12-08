///|
/// Base class for MediaDrm exceptions
/// Docs: <https://developer.android.com/reference/android/media/MediaDrmException>
/// java: android.media.MediaDrmException
pub struct MediaDrmException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MediaDrmException with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MediaDrmException with fn from_jobject(obj) {
  MediaDrmException(obj)
}

///|
pub impl @JniRuntime.JavaObject for MediaDrmException with fn static_class_name() {
  Some(b"android/media/MediaDrmException")
}

///|
pub impl Eq for MediaDrmException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MediaDrmException with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MediaDrmException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MediaDrmException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MediaDrmException with Eq::{equal, not_equal}

///|
pub extend MediaDrmException with Hash::{hash_combine, hash}

///|
pub extend MediaDrmException with Show::{output, to_string}

///|
pub impl @debug.Debug for MediaDrmException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MediaDrmException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MediaDrmException with @debug.Debug::{to_repr}

///|
pub(open) trait IsMediaDrmException {
  fn as_media_drm_exception(Self) -> MediaDrmException
}

///|
pub impl IsMediaDrmException for MediaDrmException with fn as_media_drm_exception(
  self,
) {
  self
}

///|
pub extend MediaDrmException with IsMediaDrmException::{as_media_drm_exception}

///|
pub impl IsMediaDrmThrowable for MediaDrmException with fn as_media_drm_throwable(
  self,
) {
  MediaDrmThrowable::from_jobject(self.0)
}

///|
pub extend MediaDrmException with IsMediaDrmThrowable::{as_media_drm_throwable}

///|
pub impl @JavaIo.IsSerializable for MediaDrmException with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend MediaDrmException with @JavaIo.IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsException for MediaDrmException with fn as_exception(self) {
  @JavaLang.Exception::from_jobject(self.0)
}

///|
pub extend MediaDrmException with @JavaLang.IsException::{as_exception}

///|
pub impl @JavaLang.IsObject for MediaDrmException with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MediaDrmException with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsThrowable for MediaDrmException with fn as_throwable(self) {
  @JavaLang.Throwable::from_jobject(self.0)
}

///|
pub extend MediaDrmException with @JavaLang.IsThrowable::{as_throwable}

///|
let m_media_drm_exception__error_context : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaDrmException", b"getErrorContext", b"()I", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaDrmException#getErrorContext()>
pub fn MediaDrmException::error_context(
  self : MediaDrmException,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_media_drm_exception__error_context.invoke_i32_0(self.0)
  value
}

///|
pub fn MediaDrmException::error_context_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_media_drm_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaDrmException", b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaDrmException#MediaDrmException(java.lang.String)>
pub fn MediaDrmException::new(detail_message : String) -> MediaDrmException {
  let args = m_media_drm_exception__new.borrow_args(1)
  args.set_string(0, detail_message)
  let made = m_media_drm_exception__new.invoke_new(args)
  args.drop_locals()
  m_media_drm_exception__new.release_args()
  match made {
    Some(obj) => MediaDrmException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      MediaDrmException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_media_drm_exception__oem_error : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaDrmException", b"getOemError", b"()I", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaDrmException#getOemError()>
pub fn MediaDrmException::oem_error(
  self : MediaDrmException,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_media_drm_exception__oem_error.invoke_i32_0(self.0)
  value
}

///|
pub fn MediaDrmException::oem_error_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_media_drm_exception__vendor_error : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaDrmException", b"getVendorError", b"()I", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaDrmException#getVendorError()>
pub fn MediaDrmException::vendor_error(
  self : MediaDrmException,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_media_drm_exception__vendor_error.invoke_i32_0(self.0)
  value
}

///|
pub fn MediaDrmException::vendor_error_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
pub fn[T : @JniRuntime.JavaObject] MediaDrmException::cast(
  obj : T,
) -> MediaDrmException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn MediaDrmException::message(self : MediaDrmException) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn MediaDrmException::localized_message(
  self : MediaDrmException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn MediaDrmException::cause(
  self : MediaDrmException,
) -> @JavaLang.Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] MediaDrmException::init_cause(
  self : MediaDrmException,
  cause : T?,
) -> @JavaLang.Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn MediaDrmException::to_string_(self : MediaDrmException) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn MediaDrmException::print_stack_trace(self : MediaDrmException) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn MediaDrmException::fill_in_stack_trace(
  self : MediaDrmException,
) -> @JavaLang.Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn MediaDrmException::stack_trace(
  self : MediaDrmException,
) -> @JniRuntime.JObjectArray[@JavaLang.StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn MediaDrmException::set_stack_trace(
  self : MediaDrmException,
  stack_trace : @JniRuntime.JObjectArray[@JavaLang.StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] MediaDrmException::add_suppressed(
  self : MediaDrmException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn MediaDrmException::suppressed(
  self : MediaDrmException,
) -> @JniRuntime.JObjectArray[@JavaLang.Throwable] {
  self.as_throwable().suppressed()
}
