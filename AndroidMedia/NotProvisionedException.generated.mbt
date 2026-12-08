///|
/// Exception thrown when an operation on a MediaDrm object is attempted and the device does not have a certificate.
/// Docs: <https://developer.android.com/reference/android/media/NotProvisionedException>
/// java: android.media.NotProvisionedException
pub struct NotProvisionedException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for NotProvisionedException with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for NotProvisionedException with fn from_jobject(
  obj,
) {
  NotProvisionedException(obj)
}

///|
pub impl @JniRuntime.JavaObject for NotProvisionedException with fn static_class_name() {
  Some(b"android/media/NotProvisionedException")
}

///|
pub impl Eq for NotProvisionedException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for NotProvisionedException with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for NotProvisionedException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend NotProvisionedException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend NotProvisionedException with Eq::{equal, not_equal}

///|
pub extend NotProvisionedException with Hash::{hash_combine, hash}

///|
pub extend NotProvisionedException with Show::{output, to_string}

///|
pub impl @debug.Debug for NotProvisionedException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "NotProvisionedException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend NotProvisionedException with @debug.Debug::{to_repr}

///|
pub(open) trait IsNotProvisionedException {
  fn as_not_provisioned_exception(Self) -> NotProvisionedException
}

///|
pub impl IsNotProvisionedException for NotProvisionedException with fn as_not_provisioned_exception(
  self,
) {
  self
}

///|
pub extend NotProvisionedException with IsNotProvisionedException::{
  as_not_provisioned_exception,
}

///|
pub impl IsMediaDrmException for NotProvisionedException with fn as_media_drm_exception(
  self,
) {
  MediaDrmException::from_jobject(self.0)
}

///|
pub extend NotProvisionedException with IsMediaDrmException::{
  as_media_drm_exception,
}

///|
pub impl IsMediaDrmThrowable for NotProvisionedException with fn as_media_drm_throwable(
  self,
) {
  MediaDrmThrowable::from_jobject(self.0)
}

///|
pub extend NotProvisionedException with IsMediaDrmThrowable::{
  as_media_drm_throwable,
}

///|
pub impl @JavaIo.IsSerializable for NotProvisionedException with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend NotProvisionedException with @JavaIo.IsSerializable::{
  as_serializable,
}

///|
pub impl @JavaLang.IsException for NotProvisionedException with fn as_exception(
  self,
) {
  @JavaLang.Exception::from_jobject(self.0)
}

///|
pub extend NotProvisionedException with @JavaLang.IsException::{as_exception}

///|
pub impl @JavaLang.IsObject for NotProvisionedException with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend NotProvisionedException with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsThrowable for NotProvisionedException with fn as_throwable(
  self,
) {
  @JavaLang.Throwable::from_jobject(self.0)
}

///|
pub extend NotProvisionedException with @JavaLang.IsThrowable::{as_throwable}

///|
let m_not_provisioned_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/NotProvisionedException", b"<init>", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/NotProvisionedException#NotProvisionedException(java.lang.String)>
pub fn NotProvisionedException::new(
  detail_message : String,
) -> NotProvisionedException {
  let args = m_not_provisioned_exception__new.borrow_args(1)
  args.set_string(0, detail_message)
  let made = m_not_provisioned_exception__new.invoke_new(args)
  args.drop_locals()
  m_not_provisioned_exception__new.release_args()
  match made {
    Some(obj) => NotProvisionedException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      NotProvisionedException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] NotProvisionedException::cast(
  obj : T,
) -> NotProvisionedException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaDrmException#getVendorError()>
pub fn NotProvisionedException::vendor_error(
  self : NotProvisionedException,
) -> Int32 raise @JniRuntime.JniError {
  self.as_media_drm_exception().vendor_error()
}

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaDrmException#getOemError()>
pub fn NotProvisionedException::oem_error(
  self : NotProvisionedException,
) -> Int32 raise @JniRuntime.JniError {
  self.as_media_drm_exception().oem_error()
}

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaDrmException#getErrorContext()>
pub fn NotProvisionedException::error_context(
  self : NotProvisionedException,
) -> Int32 raise @JniRuntime.JniError {
  self.as_media_drm_exception().error_context()
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn NotProvisionedException::message(
  self : NotProvisionedException,
) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn NotProvisionedException::localized_message(
  self : NotProvisionedException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn NotProvisionedException::cause(
  self : NotProvisionedException,
) -> @JavaLang.Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] NotProvisionedException::init_cause(
  self : NotProvisionedException,
  cause : T?,
) -> @JavaLang.Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn NotProvisionedException::to_string_(
  self : NotProvisionedException,
) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn NotProvisionedException::print_stack_trace(
  self : NotProvisionedException,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn NotProvisionedException::fill_in_stack_trace(
  self : NotProvisionedException,
) -> @JavaLang.Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn NotProvisionedException::stack_trace(
  self : NotProvisionedException,
) -> @JniRuntime.JObjectArray[@JavaLang.StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn NotProvisionedException::set_stack_trace(
  self : NotProvisionedException,
  stack_trace : @JniRuntime.JObjectArray[@JavaLang.StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] NotProvisionedException::add_suppressed(
  self : NotProvisionedException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn NotProvisionedException::suppressed(
  self : NotProvisionedException,
) -> @JniRuntime.JObjectArray[@JavaLang.Throwable] {
  self.as_throwable().suppressed()
}
