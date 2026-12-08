///|
/// Thrown when a general failure occurs during a MediaDrm operation.
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm.MediaDrmStateException>
/// java: android.media.MediaDrm$MediaDrmStateException
pub struct MediaDrm_MediaDrmStateException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MediaDrm_MediaDrmStateException with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MediaDrm_MediaDrmStateException with fn from_jobject(
  obj,
) {
  MediaDrm_MediaDrmStateException(obj)
}

///|
pub impl @JniRuntime.JavaObject for MediaDrm_MediaDrmStateException with fn static_class_name() {
  Some(b"android/media/MediaDrm$MediaDrmStateException")
}

///|
pub impl Eq for MediaDrm_MediaDrmStateException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MediaDrm_MediaDrmStateException with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MediaDrm_MediaDrmStateException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MediaDrm_MediaDrmStateException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MediaDrm_MediaDrmStateException with Eq::{equal, not_equal}

///|
pub extend MediaDrm_MediaDrmStateException with Hash::{hash_combine, hash}

///|
pub extend MediaDrm_MediaDrmStateException with Show::{output, to_string}

///|
pub impl @debug.Debug for MediaDrm_MediaDrmStateException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MediaDrm_MediaDrmStateException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MediaDrm_MediaDrmStateException with @debug.Debug::{to_repr}

///|
pub(open) trait IsMediaDrm_MediaDrmStateException {
  fn as_media_drm_media_drm_state_exception(Self) -> MediaDrm_MediaDrmStateException
}

///|
pub impl IsMediaDrm_MediaDrmStateException for MediaDrm_MediaDrmStateException with fn as_media_drm_media_drm_state_exception(
  self,
) {
  self
}

///|
pub extend MediaDrm_MediaDrmStateException with IsMediaDrm_MediaDrmStateException::{
  as_media_drm_media_drm_state_exception,
}

///|
pub impl IsMediaDrmThrowable for MediaDrm_MediaDrmStateException with fn as_media_drm_throwable(
  self,
) {
  MediaDrmThrowable::from_jobject(self.0)
}

///|
pub extend MediaDrm_MediaDrmStateException with IsMediaDrmThrowable::{
  as_media_drm_throwable,
}

///|
pub impl @JavaIo.IsSerializable for MediaDrm_MediaDrmStateException with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend MediaDrm_MediaDrmStateException with @JavaIo.IsSerializable::{
  as_serializable,
}

///|
pub impl @JavaLang.IsException for MediaDrm_MediaDrmStateException with fn as_exception(
  self,
) {
  @JavaLang.Exception::from_jobject(self.0)
}

///|
pub extend MediaDrm_MediaDrmStateException with @JavaLang.IsException::{
  as_exception,
}

///|
pub impl @JavaLang.IsIllegalStateException for MediaDrm_MediaDrmStateException with fn as_illegal_state_exception(
  self,
) {
  @JavaLang.IllegalStateException::from_jobject(self.0)
}

///|
pub extend MediaDrm_MediaDrmStateException with @JavaLang.IsIllegalStateException::{
  as_illegal_state_exception,
}

///|
pub impl @JavaLang.IsObject for MediaDrm_MediaDrmStateException with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MediaDrm_MediaDrmStateException with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsRuntimeException for MediaDrm_MediaDrmStateException with fn as_runtime_exception(
  self,
) {
  @JavaLang.RuntimeException::from_jobject(self.0)
}

///|
pub extend MediaDrm_MediaDrmStateException with @JavaLang.IsRuntimeException::{
  as_runtime_exception,
}

///|
pub impl @JavaLang.IsThrowable for MediaDrm_MediaDrmStateException with fn as_throwable(
  self,
) {
  @JavaLang.Throwable::from_jobject(self.0)
}

///|
pub extend MediaDrm_MediaDrmStateException with @JavaLang.IsThrowable::{
  as_throwable,
}

///|
let m_media_drm_media_drm_state_exception__diagnostic_info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaDrm$MediaDrmStateException", b"getDiagnosticInfo", b"()Ljava/lang/String;",
  false,
)

///|
/// Retrieve a developer-readable diagnostic information string associated with the exception.
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm.MediaDrmStateException#getDiagnosticInfo()>
pub fn MediaDrm_MediaDrmStateException::diagnostic_info(
  self : MediaDrm_MediaDrmStateException,
) -> String {
  let value = m_media_drm_media_drm_state_exception__diagnostic_info.invoke_string_0(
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
let m_media_drm_media_drm_state_exception__error_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaDrm$MediaDrmStateException", b"getErrorCode", b"()I", false,
)

///|
/// Returns error code associated with this MediaDrmStateException}.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm.MediaDrmStateException#getErrorCode()>
pub fn MediaDrm_MediaDrmStateException::error_code(
  self : MediaDrm_MediaDrmStateException,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_media_drm_media_drm_state_exception__error_code.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn MediaDrm_MediaDrmStateException::error_code_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_media_drm_media_drm_state_exception__error_context : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaDrm$MediaDrmStateException", b"getErrorContext", b"()I", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm.MediaDrmStateException#getErrorContext()>
pub fn MediaDrm_MediaDrmStateException::error_context(
  self : MediaDrm_MediaDrmStateException,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_media_drm_media_drm_state_exception__error_context.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn MediaDrm_MediaDrmStateException::error_context_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_media_drm_media_drm_state_exception__is_transient : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaDrm$MediaDrmStateException", b"isTransient", b"()Z", false,
)

///|
/// Returns true if the `MediaDrmStateException` is a transient issue, perhaps due to resource constraints, and that the operation (e.g.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm.MediaDrmStateException#isTransient()>
pub fn MediaDrm_MediaDrmStateException::is_transient(
  self : MediaDrm_MediaDrmStateException,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_media_drm_media_drm_state_exception__is_transient.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn MediaDrm_MediaDrmStateException::is_transient_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_media_drm_media_drm_state_exception__oem_error : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaDrm$MediaDrmStateException", b"getOemError", b"()I", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm.MediaDrmStateException#getOemError()>
pub fn MediaDrm_MediaDrmStateException::oem_error(
  self : MediaDrm_MediaDrmStateException,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_media_drm_media_drm_state_exception__oem_error.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn MediaDrm_MediaDrmStateException::oem_error_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_media_drm_media_drm_state_exception__vendor_error : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaDrm$MediaDrmStateException", b"getVendorError", b"()I", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm.MediaDrmStateException#getVendorError()>
pub fn MediaDrm_MediaDrmStateException::vendor_error(
  self : MediaDrm_MediaDrmStateException,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_media_drm_media_drm_state_exception__vendor_error.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn MediaDrm_MediaDrmStateException::vendor_error_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
pub fn[T : @JniRuntime.JavaObject] MediaDrm_MediaDrmStateException::cast(
  obj : T,
) -> MediaDrm_MediaDrmStateException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn MediaDrm_MediaDrmStateException::message(
  self : MediaDrm_MediaDrmStateException,
) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn MediaDrm_MediaDrmStateException::localized_message(
  self : MediaDrm_MediaDrmStateException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn MediaDrm_MediaDrmStateException::cause(
  self : MediaDrm_MediaDrmStateException,
) -> @JavaLang.Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] MediaDrm_MediaDrmStateException::init_cause(
  self : MediaDrm_MediaDrmStateException,
  cause : T?,
) -> @JavaLang.Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn MediaDrm_MediaDrmStateException::to_string_(
  self : MediaDrm_MediaDrmStateException,
) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn MediaDrm_MediaDrmStateException::print_stack_trace(
  self : MediaDrm_MediaDrmStateException,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn MediaDrm_MediaDrmStateException::fill_in_stack_trace(
  self : MediaDrm_MediaDrmStateException,
) -> @JavaLang.Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn MediaDrm_MediaDrmStateException::stack_trace(
  self : MediaDrm_MediaDrmStateException,
) -> @JniRuntime.JObjectArray[@JavaLang.StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn MediaDrm_MediaDrmStateException::set_stack_trace(
  self : MediaDrm_MediaDrmStateException,
  stack_trace : @JniRuntime.JObjectArray[@JavaLang.StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] MediaDrm_MediaDrmStateException::add_suppressed(
  self : MediaDrm_MediaDrmStateException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn MediaDrm_MediaDrmStateException::suppressed(
  self : MediaDrm_MediaDrmStateException,
) -> @JniRuntime.JObjectArray[@JavaLang.Throwable] {
  self.as_throwable().suppressed()
}
