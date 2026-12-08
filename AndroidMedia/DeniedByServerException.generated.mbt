///|
/// Exception thrown when the provisioning server or key server denies a certficate or license for a device.
/// Docs: <https://developer.android.com/reference/android/media/DeniedByServerException>
/// java: android.media.DeniedByServerException
pub struct DeniedByServerException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DeniedByServerException with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DeniedByServerException with fn from_jobject(
  obj,
) {
  DeniedByServerException(obj)
}

///|
pub impl @JniRuntime.JavaObject for DeniedByServerException with fn static_class_name() {
  Some(b"android/media/DeniedByServerException")
}

///|
pub impl Eq for DeniedByServerException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DeniedByServerException with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DeniedByServerException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DeniedByServerException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DeniedByServerException with Eq::{equal, not_equal}

///|
pub extend DeniedByServerException with Hash::{hash_combine, hash}

///|
pub extend DeniedByServerException with Show::{output, to_string}

///|
pub impl @debug.Debug for DeniedByServerException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DeniedByServerException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DeniedByServerException with @debug.Debug::{to_repr}

///|
pub(open) trait IsDeniedByServerException {
  fn as_denied_by_server_exception(Self) -> DeniedByServerException
}

///|
pub impl IsDeniedByServerException for DeniedByServerException with fn as_denied_by_server_exception(
  self,
) {
  self
}

///|
pub extend DeniedByServerException with IsDeniedByServerException::{
  as_denied_by_server_exception,
}

///|
pub impl IsMediaDrmException for DeniedByServerException with fn as_media_drm_exception(
  self,
) {
  MediaDrmException::from_jobject(self.0)
}

///|
pub extend DeniedByServerException with IsMediaDrmException::{
  as_media_drm_exception,
}

///|
pub impl IsMediaDrmThrowable for DeniedByServerException with fn as_media_drm_throwable(
  self,
) {
  MediaDrmThrowable::from_jobject(self.0)
}

///|
pub extend DeniedByServerException with IsMediaDrmThrowable::{
  as_media_drm_throwable,
}

///|
pub impl @JavaIo.IsSerializable for DeniedByServerException with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend DeniedByServerException with @JavaIo.IsSerializable::{
  as_serializable,
}

///|
pub impl @JavaLang.IsException for DeniedByServerException with fn as_exception(
  self,
) {
  @JavaLang.Exception::from_jobject(self.0)
}

///|
pub extend DeniedByServerException with @JavaLang.IsException::{as_exception}

///|
pub impl @JavaLang.IsObject for DeniedByServerException with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DeniedByServerException with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsThrowable for DeniedByServerException with fn as_throwable(
  self,
) {
  @JavaLang.Throwable::from_jobject(self.0)
}

///|
pub extend DeniedByServerException with @JavaLang.IsThrowable::{as_throwable}

///|
let m_denied_by_server_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/DeniedByServerException", b"<init>", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/DeniedByServerException#DeniedByServerException(java.lang.String)>
pub fn DeniedByServerException::new(
  detail_message : String,
) -> DeniedByServerException {
  let args = m_denied_by_server_exception__new.borrow_args(1)
  args.set_string(0, detail_message)
  let made = m_denied_by_server_exception__new.invoke_new(args)
  args.drop_locals()
  m_denied_by_server_exception__new.release_args()
  match made {
    Some(obj) => DeniedByServerException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      DeniedByServerException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] DeniedByServerException::cast(
  obj : T,
) -> DeniedByServerException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaDrmException#getVendorError()>
pub fn DeniedByServerException::vendor_error(
  self : DeniedByServerException,
) -> Int32 raise @JniRuntime.JniError {
  self.as_media_drm_exception().vendor_error()
}

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaDrmException#getOemError()>
pub fn DeniedByServerException::oem_error(
  self : DeniedByServerException,
) -> Int32 raise @JniRuntime.JniError {
  self.as_media_drm_exception().oem_error()
}

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaDrmException#getErrorContext()>
pub fn DeniedByServerException::error_context(
  self : DeniedByServerException,
) -> Int32 raise @JniRuntime.JniError {
  self.as_media_drm_exception().error_context()
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn DeniedByServerException::message(
  self : DeniedByServerException,
) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn DeniedByServerException::localized_message(
  self : DeniedByServerException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn DeniedByServerException::cause(
  self : DeniedByServerException,
) -> @JavaLang.Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] DeniedByServerException::init_cause(
  self : DeniedByServerException,
  cause : T?,
) -> @JavaLang.Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn DeniedByServerException::to_string_(
  self : DeniedByServerException,
) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn DeniedByServerException::print_stack_trace(
  self : DeniedByServerException,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn DeniedByServerException::fill_in_stack_trace(
  self : DeniedByServerException,
) -> @JavaLang.Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn DeniedByServerException::stack_trace(
  self : DeniedByServerException,
) -> @JniRuntime.JObjectArray[@JavaLang.StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn DeniedByServerException::set_stack_trace(
  self : DeniedByServerException,
  stack_trace : @JniRuntime.JObjectArray[@JavaLang.StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] DeniedByServerException::add_suppressed(
  self : DeniedByServerException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn DeniedByServerException::suppressed(
  self : DeniedByServerException,
) -> @JniRuntime.JObjectArray[@JavaLang.Throwable] {
  self.as_throwable().suppressed()
}
