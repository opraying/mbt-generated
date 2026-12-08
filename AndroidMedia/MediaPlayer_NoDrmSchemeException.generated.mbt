///|
/// Thrown when a DRM method is called before preparing a DRM scheme through prepareDrm().
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer.NoDrmSchemeException>
/// java: android.media.MediaPlayer$NoDrmSchemeException
pub struct MediaPlayer_NoDrmSchemeException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MediaPlayer_NoDrmSchemeException with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MediaPlayer_NoDrmSchemeException with fn from_jobject(
  obj,
) {
  MediaPlayer_NoDrmSchemeException(obj)
}

///|
pub impl @JniRuntime.JavaObject for MediaPlayer_NoDrmSchemeException with fn static_class_name() {
  Some(b"android/media/MediaPlayer$NoDrmSchemeException")
}

///|
pub impl Eq for MediaPlayer_NoDrmSchemeException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MediaPlayer_NoDrmSchemeException with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MediaPlayer_NoDrmSchemeException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MediaPlayer_NoDrmSchemeException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MediaPlayer_NoDrmSchemeException with Eq::{equal, not_equal}

///|
pub extend MediaPlayer_NoDrmSchemeException with Hash::{hash_combine, hash}

///|
pub extend MediaPlayer_NoDrmSchemeException with Show::{output, to_string}

///|
pub impl @debug.Debug for MediaPlayer_NoDrmSchemeException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MediaPlayer_NoDrmSchemeException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MediaPlayer_NoDrmSchemeException with @debug.Debug::{to_repr}

///|
pub(open) trait IsMediaPlayer_NoDrmSchemeException {
  fn as_media_player_no_drm_scheme_exception(Self) -> MediaPlayer_NoDrmSchemeException
}

///|
pub impl IsMediaPlayer_NoDrmSchemeException for MediaPlayer_NoDrmSchemeException with fn as_media_player_no_drm_scheme_exception(
  self,
) {
  self
}

///|
pub extend MediaPlayer_NoDrmSchemeException with IsMediaPlayer_NoDrmSchemeException::{
  as_media_player_no_drm_scheme_exception,
}

///|
pub impl IsMediaDrmException for MediaPlayer_NoDrmSchemeException with fn as_media_drm_exception(
  self,
) {
  MediaDrmException::from_jobject(self.0)
}

///|
pub extend MediaPlayer_NoDrmSchemeException with IsMediaDrmException::{
  as_media_drm_exception,
}

///|
pub impl IsMediaDrmThrowable for MediaPlayer_NoDrmSchemeException with fn as_media_drm_throwable(
  self,
) {
  MediaDrmThrowable::from_jobject(self.0)
}

///|
pub extend MediaPlayer_NoDrmSchemeException with IsMediaDrmThrowable::{
  as_media_drm_throwable,
}

///|
pub impl @JavaIo.IsSerializable for MediaPlayer_NoDrmSchemeException with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend MediaPlayer_NoDrmSchemeException with @JavaIo.IsSerializable::{
  as_serializable,
}

///|
pub impl @JavaLang.IsException for MediaPlayer_NoDrmSchemeException with fn as_exception(
  self,
) {
  @JavaLang.Exception::from_jobject(self.0)
}

///|
pub extend MediaPlayer_NoDrmSchemeException with @JavaLang.IsException::{
  as_exception,
}

///|
pub impl @JavaLang.IsObject for MediaPlayer_NoDrmSchemeException with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MediaPlayer_NoDrmSchemeException with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsThrowable for MediaPlayer_NoDrmSchemeException with fn as_throwable(
  self,
) {
  @JavaLang.Throwable::from_jobject(self.0)
}

///|
pub extend MediaPlayer_NoDrmSchemeException with @JavaLang.IsThrowable::{
  as_throwable,
}

///|
let m_media_player_no_drm_scheme_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaPlayer$NoDrmSchemeException", b"<init>", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer.NoDrmSchemeException#NoDrmSchemeException(java.lang.String)>
pub fn MediaPlayer_NoDrmSchemeException::new(
  detail_message : String,
) -> MediaPlayer_NoDrmSchemeException {
  let args = m_media_player_no_drm_scheme_exception__new.borrow_args(1)
  args.set_string(0, detail_message)
  let made = m_media_player_no_drm_scheme_exception__new.invoke_new(args)
  args.drop_locals()
  m_media_player_no_drm_scheme_exception__new.release_args()
  match made {
    Some(obj) => MediaPlayer_NoDrmSchemeException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      MediaPlayer_NoDrmSchemeException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] MediaPlayer_NoDrmSchemeException::cast(
  obj : T,
) -> MediaPlayer_NoDrmSchemeException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaDrmException#getVendorError()>
pub fn MediaPlayer_NoDrmSchemeException::vendor_error(
  self : MediaPlayer_NoDrmSchemeException,
) -> Int32 raise @JniRuntime.JniError {
  self.as_media_drm_exception().vendor_error()
}

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaDrmException#getOemError()>
pub fn MediaPlayer_NoDrmSchemeException::oem_error(
  self : MediaPlayer_NoDrmSchemeException,
) -> Int32 raise @JniRuntime.JniError {
  self.as_media_drm_exception().oem_error()
}

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaDrmException#getErrorContext()>
pub fn MediaPlayer_NoDrmSchemeException::error_context(
  self : MediaPlayer_NoDrmSchemeException,
) -> Int32 raise @JniRuntime.JniError {
  self.as_media_drm_exception().error_context()
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn MediaPlayer_NoDrmSchemeException::message(
  self : MediaPlayer_NoDrmSchemeException,
) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn MediaPlayer_NoDrmSchemeException::localized_message(
  self : MediaPlayer_NoDrmSchemeException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn MediaPlayer_NoDrmSchemeException::cause(
  self : MediaPlayer_NoDrmSchemeException,
) -> @JavaLang.Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] MediaPlayer_NoDrmSchemeException::init_cause(
  self : MediaPlayer_NoDrmSchemeException,
  cause : T?,
) -> @JavaLang.Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn MediaPlayer_NoDrmSchemeException::to_string_(
  self : MediaPlayer_NoDrmSchemeException,
) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn MediaPlayer_NoDrmSchemeException::print_stack_trace(
  self : MediaPlayer_NoDrmSchemeException,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn MediaPlayer_NoDrmSchemeException::fill_in_stack_trace(
  self : MediaPlayer_NoDrmSchemeException,
) -> @JavaLang.Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn MediaPlayer_NoDrmSchemeException::stack_trace(
  self : MediaPlayer_NoDrmSchemeException,
) -> @JniRuntime.JObjectArray[@JavaLang.StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn MediaPlayer_NoDrmSchemeException::set_stack_trace(
  self : MediaPlayer_NoDrmSchemeException,
  stack_trace : @JniRuntime.JObjectArray[@JavaLang.StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] MediaPlayer_NoDrmSchemeException::add_suppressed(
  self : MediaPlayer_NoDrmSchemeException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn MediaPlayer_NoDrmSchemeException::suppressed(
  self : MediaPlayer_NoDrmSchemeException,
) -> @JniRuntime.JObjectArray[@JavaLang.Throwable] {
  self.as_throwable().suppressed()
}
