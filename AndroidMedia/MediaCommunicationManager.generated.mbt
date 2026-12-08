///|
/// Provides support for interacting with `android.media.MediaSession2 MediaSession2s` that applications have published to express their ongoing media playback state.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaCommunicationManager>
/// java: android.media.MediaCommunicationManager
pub struct MediaCommunicationManager(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MediaCommunicationManager with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MediaCommunicationManager with fn from_jobject(
  obj,
) {
  MediaCommunicationManager(obj)
}

///|
pub impl @JniRuntime.JavaObject for MediaCommunicationManager with fn static_class_name() {
  Some(b"android/media/MediaCommunicationManager")
}

///|
pub impl Eq for MediaCommunicationManager with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MediaCommunicationManager with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MediaCommunicationManager with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MediaCommunicationManager with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MediaCommunicationManager with Eq::{equal, not_equal}

///|
pub extend MediaCommunicationManager with Hash::{hash_combine, hash}

///|
pub extend MediaCommunicationManager with Show::{output, to_string}

///|
pub impl @debug.Debug for MediaCommunicationManager with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MediaCommunicationManager",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MediaCommunicationManager with @debug.Debug::{to_repr}

///|
pub(open) trait IsMediaCommunicationManager {
  fn as_media_communication_manager(Self) -> MediaCommunicationManager
}

///|
pub impl IsMediaCommunicationManager for MediaCommunicationManager with fn as_media_communication_manager(
  self,
) {
  self
}

///|
pub extend MediaCommunicationManager with IsMediaCommunicationManager::{
  as_media_communication_manager,
}

///|
pub impl @JavaLang.IsObject for MediaCommunicationManager with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MediaCommunicationManager with @JavaLang.IsObject::{as_object}

///|
let m_media_communication_manager__session2tokens : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCommunicationManager", b"getSession2Tokens", b"()Ljava/util/List;",
  false,
)

///|
/// This API is not generally intended for third party application developers.
/// signature: ()Ljava/util/List<Landroid/media/Session2Token;>;
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaCommunicationManager#getSession2Tokens()>
pub fn MediaCommunicationManager::session2tokens(
  self : MediaCommunicationManager,
) -> @JavaUtil.List[Session2Token] raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_media_communication_manager__session2tokens.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
pub fn MediaCommunicationManager::session2tokens_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_media_communication_manager__version : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCommunicationManager", b"getVersion", b"()I", false,
)

///|
/// Gets the version of this `MediaCommunicationManager`.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaCommunicationManager#getVersion()>
pub fn MediaCommunicationManager::version(
  self : MediaCommunicationManager,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_media_communication_manager__version.invoke_i32_0(self.0)
  value
}

///|
pub fn MediaCommunicationManager::version_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
pub fn[T : @JniRuntime.JavaObject] MediaCommunicationManager::cast(
  obj : T,
) -> MediaCommunicationManager? {
  @JniRuntime.cast(obj.as_jobject())
}
