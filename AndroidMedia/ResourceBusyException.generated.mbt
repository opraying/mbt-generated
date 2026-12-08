///|
/// Exception thrown when an operation on a MediaDrm object is attempted and hardware resources are not available, due to being in use.
/// Docs: <https://developer.android.com/reference/android/media/ResourceBusyException>
/// java: android.media.ResourceBusyException
pub struct ResourceBusyException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ResourceBusyException with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ResourceBusyException with fn from_jobject(
  obj,
) {
  ResourceBusyException(obj)
}

///|
pub impl @JniRuntime.JavaObject for ResourceBusyException with fn static_class_name() {
  Some(b"android/media/ResourceBusyException")
}

///|
pub impl Eq for ResourceBusyException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ResourceBusyException with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ResourceBusyException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ResourceBusyException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ResourceBusyException with Eq::{equal, not_equal}

///|
pub extend ResourceBusyException with Hash::{hash_combine, hash}

///|
pub extend ResourceBusyException with Show::{output, to_string}

///|
pub impl @debug.Debug for ResourceBusyException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ResourceBusyException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ResourceBusyException with @debug.Debug::{to_repr}

///|
pub(open) trait IsResourceBusyException {
  fn as_resource_busy_exception(Self) -> ResourceBusyException
}

///|
pub impl IsResourceBusyException for ResourceBusyException with fn as_resource_busy_exception(
  self,
) {
  self
}

///|
pub extend ResourceBusyException with IsResourceBusyException::{
  as_resource_busy_exception,
}

///|
pub impl IsMediaDrmException for ResourceBusyException with fn as_media_drm_exception(
  self,
) {
  MediaDrmException::from_jobject(self.0)
}

///|
pub extend ResourceBusyException with IsMediaDrmException::{
  as_media_drm_exception,
}

///|
pub impl IsMediaDrmThrowable for ResourceBusyException with fn as_media_drm_throwable(
  self,
) {
  MediaDrmThrowable::from_jobject(self.0)
}

///|
pub extend ResourceBusyException with IsMediaDrmThrowable::{
  as_media_drm_throwable,
}

///|
pub impl @JavaIo.IsSerializable for ResourceBusyException with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend ResourceBusyException with @JavaIo.IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsException for ResourceBusyException with fn as_exception(
  self,
) {
  @JavaLang.Exception::from_jobject(self.0)
}

///|
pub extend ResourceBusyException with @JavaLang.IsException::{as_exception}

///|
pub impl @JavaLang.IsObject for ResourceBusyException with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ResourceBusyException with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsThrowable for ResourceBusyException with fn as_throwable(
  self,
) {
  @JavaLang.Throwable::from_jobject(self.0)
}

///|
pub extend ResourceBusyException with @JavaLang.IsThrowable::{as_throwable}

///|
let m_resource_busy_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/ResourceBusyException", b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/ResourceBusyException#ResourceBusyException(java.lang.String)>
pub fn ResourceBusyException::new(
  detail_message : String,
) -> ResourceBusyException {
  let args = m_resource_busy_exception__new.borrow_args(1)
  args.set_string(0, detail_message)
  let made = m_resource_busy_exception__new.invoke_new(args)
  args.drop_locals()
  m_resource_busy_exception__new.release_args()
  match made {
    Some(obj) => ResourceBusyException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ResourceBusyException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ResourceBusyException::cast(
  obj : T,
) -> ResourceBusyException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaDrmException#getVendorError()>
pub fn ResourceBusyException::vendor_error(
  self : ResourceBusyException,
) -> Int32 raise @JniRuntime.JniError {
  self.as_media_drm_exception().vendor_error()
}

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaDrmException#getOemError()>
pub fn ResourceBusyException::oem_error(
  self : ResourceBusyException,
) -> Int32 raise @JniRuntime.JniError {
  self.as_media_drm_exception().oem_error()
}

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaDrmException#getErrorContext()>
pub fn ResourceBusyException::error_context(
  self : ResourceBusyException,
) -> Int32 raise @JniRuntime.JniError {
  self.as_media_drm_exception().error_context()
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn ResourceBusyException::message(self : ResourceBusyException) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn ResourceBusyException::localized_message(
  self : ResourceBusyException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn ResourceBusyException::cause(
  self : ResourceBusyException,
) -> @JavaLang.Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] ResourceBusyException::init_cause(
  self : ResourceBusyException,
  cause : T?,
) -> @JavaLang.Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn ResourceBusyException::to_string_(
  self : ResourceBusyException,
) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn ResourceBusyException::print_stack_trace(
  self : ResourceBusyException,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn ResourceBusyException::fill_in_stack_trace(
  self : ResourceBusyException,
) -> @JavaLang.Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn ResourceBusyException::stack_trace(
  self : ResourceBusyException,
) -> @JniRuntime.JObjectArray[@JavaLang.StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn ResourceBusyException::set_stack_trace(
  self : ResourceBusyException,
  stack_trace : @JniRuntime.JObjectArray[@JavaLang.StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] ResourceBusyException::add_suppressed(
  self : ResourceBusyException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn ResourceBusyException::suppressed(
  self : ResourceBusyException,
) -> @JniRuntime.JObjectArray[@JavaLang.Throwable] {
  self.as_throwable().suppressed()
}
