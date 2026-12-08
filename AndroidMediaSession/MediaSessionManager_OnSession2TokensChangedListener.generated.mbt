///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/session/MediaSessionManager.OnSession2TokensChangedListener>
/// java: android.media.session.MediaSessionManager$OnSession2TokensChangedListener
pub struct MediaSessionManager_OnSession2TokensChangedListener(
  @JniRuntime.JObject,
)

///|
pub impl @JniRuntime.JavaObject for MediaSessionManager_OnSession2TokensChangedListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MediaSessionManager_OnSession2TokensChangedListener with fn from_jobject(
  obj,
) {
  MediaSessionManager_OnSession2TokensChangedListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for MediaSessionManager_OnSession2TokensChangedListener with fn static_class_name() {
  Some(
    b"android/media/session/MediaSessionManager$OnSession2TokensChangedListener",
  )
}

///|
pub impl Eq for MediaSessionManager_OnSession2TokensChangedListener with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for MediaSessionManager_OnSession2TokensChangedListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MediaSessionManager_OnSession2TokensChangedListener with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MediaSessionManager_OnSession2TokensChangedListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MediaSessionManager_OnSession2TokensChangedListener with Eq::{
  equal,
  not_equal,
}

///|
pub extend MediaSessionManager_OnSession2TokensChangedListener with Hash::{
  hash_combine,
  hash,
}

///|
pub extend MediaSessionManager_OnSession2TokensChangedListener with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for MediaSessionManager_OnSession2TokensChangedListener with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "MediaSessionManager_OnSession2TokensChangedListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MediaSessionManager_OnSession2TokensChangedListener with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsMediaSessionManager_OnSession2TokensChangedListener {
  fn as_media_session_manager_on_session2tokens_changed_listener(Self) -> MediaSessionManager_OnSession2TokensChangedListener
}

///|
pub impl IsMediaSessionManager_OnSession2TokensChangedListener for MediaSessionManager_OnSession2TokensChangedListener with fn as_media_session_manager_on_session2tokens_changed_listener(
  self,
) {
  self
}

///|
pub extend MediaSessionManager_OnSession2TokensChangedListener with IsMediaSessionManager_OnSession2TokensChangedListener::{
  as_media_session_manager_on_session2tokens_changed_listener,
}

///|
pub impl @JavaLang.IsObject for MediaSessionManager_OnSession2TokensChangedListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MediaSessionManager_OnSession2TokensChangedListener with @JavaLang.IsObject::{
  as_object,
}

///|
let m_media_session_manager_on_session2tokens_changed_listener__on_session2tokens_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/session/MediaSessionManager$OnSession2TokensChangedListener", b"onSession2TokensChanged",
  b"(Ljava/util/List;)V", false,
)

///|
/// signature: (Ljava/util/List<Landroid/media/Session2Token;>;)V
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/session/MediaSessionManager.OnSession2TokensChangedListener#onSession2TokensChanged(java.util.List)>
pub fn[T : @JavaUtil.IsList] MediaSessionManager_OnSession2TokensChangedListener::on_session2tokens_changed(
  self : MediaSessionManager_OnSession2TokensChangedListener,
  tokens : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_media_session_manager_on_session2tokens_changed_listener__on_session2tokens_changed.invoke_void_obj(
    self.0,
    tokens.as_list().as_jobject(),
  )
}

///|
pub fn MediaSessionManager_OnSession2TokensChangedListener::on_session2tokens_changed_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
pub fn[T : @JniRuntime.JavaObject] MediaSessionManager_OnSession2TokensChangedListener::cast(
  obj : T,
) -> MediaSessionManager_OnSession2TokensChangedListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.media.session.MediaSessionManager$OnSession2TokensChangedListener.onSession2TokensChanged`.
pub fn MediaSessionManager_OnSession2TokensChangedListener::implement(
  on_session2tokens_changed : (@JavaUtil.List[@JniRuntime.JObject]) -> Unit raise?,
) -> MediaSessionManager_OnSession2TokensChangedListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [
      b"android/media/session/MediaSessionManager$OnSession2TokensChangedListener",
    ],
    (__sig, __args) => {
      if __sig == "onSession2TokensChanged(Ljava/util/List;)V" &&
        __args.length() >= 1 {
        let __a0 : @JavaUtil.List[@JniRuntime.JObject] = match __args[0] {
          None => {
            @JniRuntime.abort_null()
            @JavaUtil.List::from_jobject(@JniRuntime.null_object())
          }
          Some(obj) => @JavaUtil.List::from_jobject(obj)
        }
        on_session2tokens_changed(__a0)
        None
      } else {
        None
      }
    },
  )
  MediaSessionManager_OnSession2TokensChangedListener::from_jobject(__proxy)
}
