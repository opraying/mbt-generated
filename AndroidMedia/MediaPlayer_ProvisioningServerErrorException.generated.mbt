///|
/// Thrown when the device requires DRM provisioning but the provisioning attempt has failed due to the provisioning server denying the request.
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer.ProvisioningServerErrorException>
/// java: android.media.MediaPlayer$ProvisioningServerErrorException
pub struct MediaPlayer_ProvisioningServerErrorException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MediaPlayer_ProvisioningServerErrorException with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MediaPlayer_ProvisioningServerErrorException with fn from_jobject(
  obj,
) {
  MediaPlayer_ProvisioningServerErrorException(obj)
}

///|
pub impl @JniRuntime.JavaObject for MediaPlayer_ProvisioningServerErrorException with fn static_class_name() {
  Some(b"android/media/MediaPlayer$ProvisioningServerErrorException")
}

///|
pub impl Eq for MediaPlayer_ProvisioningServerErrorException with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for MediaPlayer_ProvisioningServerErrorException with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MediaPlayer_ProvisioningServerErrorException with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MediaPlayer_ProvisioningServerErrorException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MediaPlayer_ProvisioningServerErrorException with Eq::{
  equal,
  not_equal,
}

///|
pub extend MediaPlayer_ProvisioningServerErrorException with Hash::{
  hash_combine,
  hash,
}

///|
pub extend MediaPlayer_ProvisioningServerErrorException with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for MediaPlayer_ProvisioningServerErrorException with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "MediaPlayer_ProvisioningServerErrorException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MediaPlayer_ProvisioningServerErrorException with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsMediaPlayer_ProvisioningServerErrorException {
  fn as_media_player_provisioning_server_error_exception(Self) -> MediaPlayer_ProvisioningServerErrorException
}

///|
pub impl IsMediaPlayer_ProvisioningServerErrorException for MediaPlayer_ProvisioningServerErrorException with fn as_media_player_provisioning_server_error_exception(
  self,
) {
  self
}

///|
pub extend MediaPlayer_ProvisioningServerErrorException with IsMediaPlayer_ProvisioningServerErrorException::{
  as_media_player_provisioning_server_error_exception,
}

///|
pub impl IsMediaDrmException for MediaPlayer_ProvisioningServerErrorException with fn as_media_drm_exception(
  self,
) {
  MediaDrmException::from_jobject(self.0)
}

///|
pub extend MediaPlayer_ProvisioningServerErrorException with IsMediaDrmException::{
  as_media_drm_exception,
}

///|
pub impl IsMediaDrmThrowable for MediaPlayer_ProvisioningServerErrorException with fn as_media_drm_throwable(
  self,
) {
  MediaDrmThrowable::from_jobject(self.0)
}

///|
pub extend MediaPlayer_ProvisioningServerErrorException with IsMediaDrmThrowable::{
  as_media_drm_throwable,
}

///|
pub impl @JavaIo.IsSerializable for MediaPlayer_ProvisioningServerErrorException with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend MediaPlayer_ProvisioningServerErrorException with @JavaIo.IsSerializable::{
  as_serializable,
}

///|
pub impl @JavaLang.IsException for MediaPlayer_ProvisioningServerErrorException with fn as_exception(
  self,
) {
  @JavaLang.Exception::from_jobject(self.0)
}

///|
pub extend MediaPlayer_ProvisioningServerErrorException with @JavaLang.IsException::{
  as_exception,
}

///|
pub impl @JavaLang.IsObject for MediaPlayer_ProvisioningServerErrorException with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MediaPlayer_ProvisioningServerErrorException with @JavaLang.IsObject::{
  as_object,
}

///|
pub impl @JavaLang.IsThrowable for MediaPlayer_ProvisioningServerErrorException with fn as_throwable(
  self,
) {
  @JavaLang.Throwable::from_jobject(self.0)
}

///|
pub extend MediaPlayer_ProvisioningServerErrorException with @JavaLang.IsThrowable::{
  as_throwable,
}

///|
let m_media_player_provisioning_server_error_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaPlayer$ProvisioningServerErrorException", b"<init>", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer.ProvisioningServerErrorException#ProvisioningServerErrorException(java.lang.String)>
pub fn MediaPlayer_ProvisioningServerErrorException::new(
  detail_message : String,
) -> MediaPlayer_ProvisioningServerErrorException {
  let args = m_media_player_provisioning_server_error_exception__new.borrow_args(
    1,
  )
  args.set_string(0, detail_message)
  let made = m_media_player_provisioning_server_error_exception__new.invoke_new(
    args,
  )
  args.drop_locals()
  m_media_player_provisioning_server_error_exception__new.release_args()
  match made {
    Some(obj) => MediaPlayer_ProvisioningServerErrorException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      MediaPlayer_ProvisioningServerErrorException::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] MediaPlayer_ProvisioningServerErrorException::cast(
  obj : T,
) -> MediaPlayer_ProvisioningServerErrorException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaDrmException#getVendorError()>
pub fn MediaPlayer_ProvisioningServerErrorException::vendor_error(
  self : MediaPlayer_ProvisioningServerErrorException,
) -> Int32 raise @JniRuntime.JniError {
  self.as_media_drm_exception().vendor_error()
}

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaDrmException#getOemError()>
pub fn MediaPlayer_ProvisioningServerErrorException::oem_error(
  self : MediaPlayer_ProvisioningServerErrorException,
) -> Int32 raise @JniRuntime.JniError {
  self.as_media_drm_exception().oem_error()
}

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaDrmException#getErrorContext()>
pub fn MediaPlayer_ProvisioningServerErrorException::error_context(
  self : MediaPlayer_ProvisioningServerErrorException,
) -> Int32 raise @JniRuntime.JniError {
  self.as_media_drm_exception().error_context()
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn MediaPlayer_ProvisioningServerErrorException::message(
  self : MediaPlayer_ProvisioningServerErrorException,
) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn MediaPlayer_ProvisioningServerErrorException::localized_message(
  self : MediaPlayer_ProvisioningServerErrorException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn MediaPlayer_ProvisioningServerErrorException::cause(
  self : MediaPlayer_ProvisioningServerErrorException,
) -> @JavaLang.Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] MediaPlayer_ProvisioningServerErrorException::init_cause(
  self : MediaPlayer_ProvisioningServerErrorException,
  cause : T?,
) -> @JavaLang.Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn MediaPlayer_ProvisioningServerErrorException::to_string_(
  self : MediaPlayer_ProvisioningServerErrorException,
) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn MediaPlayer_ProvisioningServerErrorException::print_stack_trace(
  self : MediaPlayer_ProvisioningServerErrorException,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn MediaPlayer_ProvisioningServerErrorException::fill_in_stack_trace(
  self : MediaPlayer_ProvisioningServerErrorException,
) -> @JavaLang.Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn MediaPlayer_ProvisioningServerErrorException::stack_trace(
  self : MediaPlayer_ProvisioningServerErrorException,
) -> @JniRuntime.JObjectArray[@JavaLang.StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn MediaPlayer_ProvisioningServerErrorException::set_stack_trace(
  self : MediaPlayer_ProvisioningServerErrorException,
  stack_trace : @JniRuntime.JObjectArray[@JavaLang.StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] MediaPlayer_ProvisioningServerErrorException::add_suppressed(
  self : MediaPlayer_ProvisioningServerErrorException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn MediaPlayer_ProvisioningServerErrorException::suppressed(
  self : MediaPlayer_ProvisioningServerErrorException,
) -> @JniRuntime.JObjectArray[@JavaLang.Throwable] {
  self.as_throwable().suppressed()
}
