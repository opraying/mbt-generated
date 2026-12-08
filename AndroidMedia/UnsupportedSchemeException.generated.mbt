///|
/// Exception thrown when an attempt is made to construct a MediaDrm object using a crypto scheme UUID that is not supported by the device
/// Docs: <https://developer.android.com/reference/android/media/UnsupportedSchemeException>
/// java: android.media.UnsupportedSchemeException
pub struct UnsupportedSchemeException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for UnsupportedSchemeException with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for UnsupportedSchemeException with fn from_jobject(
  obj,
) {
  UnsupportedSchemeException(obj)
}

///|
pub impl @JniRuntime.JavaObject for UnsupportedSchemeException with fn static_class_name() {
  Some(b"android/media/UnsupportedSchemeException")
}

///|
pub impl Eq for UnsupportedSchemeException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for UnsupportedSchemeException with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for UnsupportedSchemeException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend UnsupportedSchemeException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend UnsupportedSchemeException with Eq::{equal, not_equal}

///|
pub extend UnsupportedSchemeException with Hash::{hash_combine, hash}

///|
pub extend UnsupportedSchemeException with Show::{output, to_string}

///|
pub impl @debug.Debug for UnsupportedSchemeException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "UnsupportedSchemeException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend UnsupportedSchemeException with @debug.Debug::{to_repr}

///|
pub(open) trait IsUnsupportedSchemeException {
  fn as_unsupported_scheme_exception(Self) -> UnsupportedSchemeException
}

///|
pub impl IsUnsupportedSchemeException for UnsupportedSchemeException with fn as_unsupported_scheme_exception(
  self,
) {
  self
}

///|
pub extend UnsupportedSchemeException with IsUnsupportedSchemeException::{
  as_unsupported_scheme_exception,
}

///|
pub impl IsMediaDrmException for UnsupportedSchemeException with fn as_media_drm_exception(
  self,
) {
  MediaDrmException::from_jobject(self.0)
}

///|
pub extend UnsupportedSchemeException with IsMediaDrmException::{
  as_media_drm_exception,
}

///|
pub impl IsMediaDrmThrowable for UnsupportedSchemeException with fn as_media_drm_throwable(
  self,
) {
  MediaDrmThrowable::from_jobject(self.0)
}

///|
pub extend UnsupportedSchemeException with IsMediaDrmThrowable::{
  as_media_drm_throwable,
}

///|
pub impl @JavaIo.IsSerializable for UnsupportedSchemeException with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend UnsupportedSchemeException with @JavaIo.IsSerializable::{
  as_serializable,
}

///|
pub impl @JavaLang.IsException for UnsupportedSchemeException with fn as_exception(
  self,
) {
  @JavaLang.Exception::from_jobject(self.0)
}

///|
pub extend UnsupportedSchemeException with @JavaLang.IsException::{as_exception}

///|
pub impl @JavaLang.IsObject for UnsupportedSchemeException with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend UnsupportedSchemeException with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsThrowable for UnsupportedSchemeException with fn as_throwable(
  self,
) {
  @JavaLang.Throwable::from_jobject(self.0)
}

///|
pub extend UnsupportedSchemeException with @JavaLang.IsThrowable::{as_throwable}

///|
let m_unsupported_scheme_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/UnsupportedSchemeException", b"<init>", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/UnsupportedSchemeException#UnsupportedSchemeException(java.lang.String)>
pub fn UnsupportedSchemeException::new(
  detail_message : String,
) -> UnsupportedSchemeException {
  let args = m_unsupported_scheme_exception__new.borrow_args(1)
  args.set_string(0, detail_message)
  let made = m_unsupported_scheme_exception__new.invoke_new(args)
  args.drop_locals()
  m_unsupported_scheme_exception__new.release_args()
  match made {
    Some(obj) => UnsupportedSchemeException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      UnsupportedSchemeException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] UnsupportedSchemeException::cast(
  obj : T,
) -> UnsupportedSchemeException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaDrmException#getVendorError()>
pub fn UnsupportedSchemeException::vendor_error(
  self : UnsupportedSchemeException,
) -> Int32 raise @JniRuntime.JniError {
  self.as_media_drm_exception().vendor_error()
}

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaDrmException#getOemError()>
pub fn UnsupportedSchemeException::oem_error(
  self : UnsupportedSchemeException,
) -> Int32 raise @JniRuntime.JniError {
  self.as_media_drm_exception().oem_error()
}

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaDrmException#getErrorContext()>
pub fn UnsupportedSchemeException::error_context(
  self : UnsupportedSchemeException,
) -> Int32 raise @JniRuntime.JniError {
  self.as_media_drm_exception().error_context()
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn UnsupportedSchemeException::message(
  self : UnsupportedSchemeException,
) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn UnsupportedSchemeException::localized_message(
  self : UnsupportedSchemeException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn UnsupportedSchemeException::cause(
  self : UnsupportedSchemeException,
) -> @JavaLang.Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] UnsupportedSchemeException::init_cause(
  self : UnsupportedSchemeException,
  cause : T?,
) -> @JavaLang.Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn UnsupportedSchemeException::to_string_(
  self : UnsupportedSchemeException,
) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn UnsupportedSchemeException::print_stack_trace(
  self : UnsupportedSchemeException,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn UnsupportedSchemeException::fill_in_stack_trace(
  self : UnsupportedSchemeException,
) -> @JavaLang.Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn UnsupportedSchemeException::stack_trace(
  self : UnsupportedSchemeException,
) -> @JniRuntime.JObjectArray[@JavaLang.StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn UnsupportedSchemeException::set_stack_trace(
  self : UnsupportedSchemeException,
  stack_trace : @JniRuntime.JObjectArray[@JavaLang.StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] UnsupportedSchemeException::add_suppressed(
  self : UnsupportedSchemeException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn UnsupportedSchemeException::suppressed(
  self : UnsupportedSchemeException,
) -> @JniRuntime.JObjectArray[@JavaLang.Throwable] {
  self.as_throwable().suppressed()
}
