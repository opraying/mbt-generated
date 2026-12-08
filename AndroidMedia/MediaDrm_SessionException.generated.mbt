///|
/// `SessionException` is a misnomer because it may occur in methods without a session context.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm.SessionException>
/// java: android.media.MediaDrm$SessionException
pub struct MediaDrm_SessionException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MediaDrm_SessionException with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MediaDrm_SessionException with fn from_jobject(
  obj,
) {
  MediaDrm_SessionException(obj)
}

///|
pub impl @JniRuntime.JavaObject for MediaDrm_SessionException with fn static_class_name() {
  Some(b"android/media/MediaDrm$SessionException")
}

///|
pub impl Eq for MediaDrm_SessionException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MediaDrm_SessionException with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MediaDrm_SessionException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MediaDrm_SessionException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MediaDrm_SessionException with Eq::{equal, not_equal}

///|
pub extend MediaDrm_SessionException with Hash::{hash_combine, hash}

///|
pub extend MediaDrm_SessionException with Show::{output, to_string}

///|
pub impl @debug.Debug for MediaDrm_SessionException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MediaDrm_SessionException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MediaDrm_SessionException with @debug.Debug::{to_repr}

///|
pub(open) trait IsMediaDrm_SessionException {
  fn as_media_drm_session_exception(Self) -> MediaDrm_SessionException
}

///|
pub impl IsMediaDrm_SessionException for MediaDrm_SessionException with fn as_media_drm_session_exception(
  self,
) {
  self
}

///|
pub extend MediaDrm_SessionException with IsMediaDrm_SessionException::{
  as_media_drm_session_exception,
}

///|
pub impl IsMediaDrmThrowable for MediaDrm_SessionException with fn as_media_drm_throwable(
  self,
) {
  MediaDrmThrowable::from_jobject(self.0)
}

///|
pub extend MediaDrm_SessionException with IsMediaDrmThrowable::{
  as_media_drm_throwable,
}

///|
pub impl @JavaIo.IsSerializable for MediaDrm_SessionException with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend MediaDrm_SessionException with @JavaIo.IsSerializable::{
  as_serializable,
}

///|
pub impl @JavaLang.IsException for MediaDrm_SessionException with fn as_exception(
  self,
) {
  @JavaLang.Exception::from_jobject(self.0)
}

///|
pub extend MediaDrm_SessionException with @JavaLang.IsException::{as_exception}

///|
pub impl @JavaLang.IsObject for MediaDrm_SessionException with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MediaDrm_SessionException with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsRuntimeException for MediaDrm_SessionException with fn as_runtime_exception(
  self,
) {
  @JavaLang.RuntimeException::from_jobject(self.0)
}

///|
pub extend MediaDrm_SessionException with @JavaLang.IsRuntimeException::{
  as_runtime_exception,
}

///|
pub impl @JavaLang.IsThrowable for MediaDrm_SessionException with fn as_throwable(
  self,
) {
  @JavaLang.Throwable::from_jobject(self.0)
}

///|
pub extend MediaDrm_SessionException with @JavaLang.IsThrowable::{as_throwable}

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm.SessionException#ERROR_RESOURCE_CONTENTION>
pub const MediaDrm_SessionException_ERROR_RESOURCE_CONTENTION : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm.SessionException#ERROR_UNKNOWN>
pub const MediaDrm_SessionException_ERROR_UNKNOWN : Int32 = 0

///|
let m_media_drm_session_exception__error_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaDrm$SessionException", b"getErrorCode", b"()I", false,
)

///|
/// Retrieve the error code associated with the SessionException
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm.SessionException#getErrorCode()>
pub fn MediaDrm_SessionException::error_code(
  self : MediaDrm_SessionException,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_media_drm_session_exception__error_code.invoke_i32_0(self.0)
  value
}

///|
pub fn MediaDrm_SessionException::error_code_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_media_drm_session_exception__error_context : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaDrm$SessionException", b"getErrorContext", b"()I", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm.SessionException#getErrorContext()>
pub fn MediaDrm_SessionException::error_context(
  self : MediaDrm_SessionException,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_media_drm_session_exception__error_context.invoke_i32_0(self.0)
  value
}

///|
pub fn MediaDrm_SessionException::error_context_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_media_drm_session_exception__is_transient : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaDrm$SessionException", b"isTransient", b"()Z", false,
)

///|
/// Returns true if the `SessionException` is a transient issue, perhaps due to resource constraints, and that the operation (e.g.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm.SessionException#isTransient()>
pub fn MediaDrm_SessionException::is_transient(
  self : MediaDrm_SessionException,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_media_drm_session_exception__is_transient.invoke_bool_0(self.0)
  value
}

///|
pub fn MediaDrm_SessionException::is_transient_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_media_drm_session_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaDrm$SessionException", b"<init>", b"(ILjava/lang/String;)V",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm.SessionException#SessionException(int,%20java.lang.String)>
pub fn MediaDrm_SessionException::new(
  error_code : Int32,
  detail_message : String?,
) -> MediaDrm_SessionException raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_media_drm_session_exception__new.borrow_args(2)
  args.set_i32(0, error_code)
  args.set_string_opt(1, detail_message)
  let made = m_media_drm_session_exception__new.invoke_new(args)
  args.drop_locals()
  m_media_drm_session_exception__new.release_args()
  match made {
    Some(obj) => MediaDrm_SessionException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      MediaDrm_SessionException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn MediaDrm_SessionException::new_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_media_drm_session_exception__oem_error : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaDrm$SessionException", b"getOemError", b"()I", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm.SessionException#getOemError()>
pub fn MediaDrm_SessionException::oem_error(
  self : MediaDrm_SessionException,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_media_drm_session_exception__oem_error.invoke_i32_0(self.0)
  value
}

///|
pub fn MediaDrm_SessionException::oem_error_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_media_drm_session_exception__vendor_error : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaDrm$SessionException", b"getVendorError", b"()I", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm.SessionException#getVendorError()>
pub fn MediaDrm_SessionException::vendor_error(
  self : MediaDrm_SessionException,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_media_drm_session_exception__vendor_error.invoke_i32_0(self.0)
  value
}

///|
pub fn MediaDrm_SessionException::vendor_error_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
pub fn[T : @JniRuntime.JavaObject] MediaDrm_SessionException::cast(
  obj : T,
) -> MediaDrm_SessionException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn MediaDrm_SessionException::message(
  self : MediaDrm_SessionException,
) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn MediaDrm_SessionException::localized_message(
  self : MediaDrm_SessionException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn MediaDrm_SessionException::cause(
  self : MediaDrm_SessionException,
) -> @JavaLang.Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] MediaDrm_SessionException::init_cause(
  self : MediaDrm_SessionException,
  cause : T?,
) -> @JavaLang.Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn MediaDrm_SessionException::to_string_(
  self : MediaDrm_SessionException,
) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn MediaDrm_SessionException::print_stack_trace(
  self : MediaDrm_SessionException,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn MediaDrm_SessionException::fill_in_stack_trace(
  self : MediaDrm_SessionException,
) -> @JavaLang.Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn MediaDrm_SessionException::stack_trace(
  self : MediaDrm_SessionException,
) -> @JniRuntime.JObjectArray[@JavaLang.StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn MediaDrm_SessionException::set_stack_trace(
  self : MediaDrm_SessionException,
  stack_trace : @JniRuntime.JObjectArray[@JavaLang.StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] MediaDrm_SessionException::add_suppressed(
  self : MediaDrm_SessionException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn MediaDrm_SessionException::suppressed(
  self : MediaDrm_SessionException,
) -> @JniRuntime.JObjectArray[@JavaLang.Throwable] {
  self.as_throwable().suppressed()
}
