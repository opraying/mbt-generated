///|
/// This exception is thrown when the MediaDrm instance has become unusable due to a restart of the mediaserver process.
/// Docs: <https://developer.android.com/reference/android/media/MediaDrmResetException>
/// java: android.media.MediaDrmResetException
pub struct MediaDrmResetException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MediaDrmResetException with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MediaDrmResetException with fn from_jobject(
  obj,
) {
  MediaDrmResetException(obj)
}

///|
pub impl @JniRuntime.JavaObject for MediaDrmResetException with fn static_class_name() {
  Some(b"android/media/MediaDrmResetException")
}

///|
pub impl Eq for MediaDrmResetException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MediaDrmResetException with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MediaDrmResetException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MediaDrmResetException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MediaDrmResetException with Eq::{equal, not_equal}

///|
pub extend MediaDrmResetException with Hash::{hash_combine, hash}

///|
pub extend MediaDrmResetException with Show::{output, to_string}

///|
pub impl @debug.Debug for MediaDrmResetException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MediaDrmResetException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MediaDrmResetException with @debug.Debug::{to_repr}

///|
pub(open) trait IsMediaDrmResetException {
  fn as_media_drm_reset_exception(Self) -> MediaDrmResetException
}

///|
pub impl IsMediaDrmResetException for MediaDrmResetException with fn as_media_drm_reset_exception(
  self,
) {
  self
}

///|
pub extend MediaDrmResetException with IsMediaDrmResetException::{
  as_media_drm_reset_exception,
}

///|
pub impl IsMediaDrmThrowable for MediaDrmResetException with fn as_media_drm_throwable(
  self,
) {
  MediaDrmThrowable::from_jobject(self.0)
}

///|
pub extend MediaDrmResetException with IsMediaDrmThrowable::{
  as_media_drm_throwable,
}

///|
pub impl @JavaIo.IsSerializable for MediaDrmResetException with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend MediaDrmResetException with @JavaIo.IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsException for MediaDrmResetException with fn as_exception(
  self,
) {
  @JavaLang.Exception::from_jobject(self.0)
}

///|
pub extend MediaDrmResetException with @JavaLang.IsException::{as_exception}

///|
pub impl @JavaLang.IsIllegalStateException for MediaDrmResetException with fn as_illegal_state_exception(
  self,
) {
  @JavaLang.IllegalStateException::from_jobject(self.0)
}

///|
pub extend MediaDrmResetException with @JavaLang.IsIllegalStateException::{
  as_illegal_state_exception,
}

///|
pub impl @JavaLang.IsObject for MediaDrmResetException with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MediaDrmResetException with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsRuntimeException for MediaDrmResetException with fn as_runtime_exception(
  self,
) {
  @JavaLang.RuntimeException::from_jobject(self.0)
}

///|
pub extend MediaDrmResetException with @JavaLang.IsRuntimeException::{
  as_runtime_exception,
}

///|
pub impl @JavaLang.IsThrowable for MediaDrmResetException with fn as_throwable(
  self,
) {
  @JavaLang.Throwable::from_jobject(self.0)
}

///|
pub extend MediaDrmResetException with @JavaLang.IsThrowable::{as_throwable}

///|
let m_media_drm_reset_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaDrmResetException", b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaDrmResetException#MediaDrmResetException(java.lang.String)>
pub fn MediaDrmResetException::new(
  detail_message : String,
) -> MediaDrmResetException {
  let args = m_media_drm_reset_exception__new.borrow_args(1)
  args.set_string(0, detail_message)
  let made = m_media_drm_reset_exception__new.invoke_new(args)
  args.drop_locals()
  m_media_drm_reset_exception__new.release_args()
  match made {
    Some(obj) => MediaDrmResetException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      MediaDrmResetException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] MediaDrmResetException::cast(
  obj : T,
) -> MediaDrmResetException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn MediaDrmResetException::message(
  self : MediaDrmResetException,
) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn MediaDrmResetException::localized_message(
  self : MediaDrmResetException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn MediaDrmResetException::cause(
  self : MediaDrmResetException,
) -> @JavaLang.Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] MediaDrmResetException::init_cause(
  self : MediaDrmResetException,
  cause : T?,
) -> @JavaLang.Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn MediaDrmResetException::to_string_(
  self : MediaDrmResetException,
) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn MediaDrmResetException::print_stack_trace(
  self : MediaDrmResetException,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn MediaDrmResetException::fill_in_stack_trace(
  self : MediaDrmResetException,
) -> @JavaLang.Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn MediaDrmResetException::stack_trace(
  self : MediaDrmResetException,
) -> @JniRuntime.JObjectArray[@JavaLang.StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn MediaDrmResetException::set_stack_trace(
  self : MediaDrmResetException,
  stack_trace : @JniRuntime.JObjectArray[@JavaLang.StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] MediaDrmResetException::add_suppressed(
  self : MediaDrmResetException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn MediaDrmResetException::suppressed(
  self : MediaDrmResetException,
) -> @JniRuntime.JObjectArray[@JavaLang.Throwable] {
  self.as_throwable().suppressed()
}

///|
/// Returns `MediaDrm` plugin vendor defined error code associated with this MediaDrmThrowable}.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaDrmThrowable#getVendorError()>
pub fn MediaDrmResetException::vendor_error(
  self : MediaDrmResetException,
) -> Int32 raise @JniRuntime.JniError {
  self.as_media_drm_throwable().vendor_error()
}

///|
/// Returns OEM or SOC specific error code associated with this MediaDrmThrowable}.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaDrmThrowable#getOemError()>
pub fn MediaDrmResetException::oem_error(
  self : MediaDrmResetException,
) -> Int32 raise @JniRuntime.JniError {
  self.as_media_drm_throwable().oem_error()
}

///|
/// Returns `MediaDrm` plugin vendor defined error context associated with this MediaDrmThrowable}.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaDrmThrowable#getErrorContext()>
pub fn MediaDrmResetException::error_context(
  self : MediaDrmResetException,
) -> Int32 raise @JniRuntime.JniError {
  self.as_media_drm_throwable().error_context()
}
