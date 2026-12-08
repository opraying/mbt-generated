///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/session/MediaSessionManager.OnMediaKeyEventSessionChangedListener>
/// java: android.media.session.MediaSessionManager$OnMediaKeyEventSessionChangedListener
pub struct MediaSessionManager_OnMediaKeyEventSessionChangedListener(
  @JniRuntime.JObject,
)

///|
pub impl @JniRuntime.JavaObject for MediaSessionManager_OnMediaKeyEventSessionChangedListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MediaSessionManager_OnMediaKeyEventSessionChangedListener with fn from_jobject(
  obj,
) {
  MediaSessionManager_OnMediaKeyEventSessionChangedListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for MediaSessionManager_OnMediaKeyEventSessionChangedListener with fn static_class_name() {
  Some(
    b"android/media/session/MediaSessionManager$OnMediaKeyEventSessionChangedListener",
  )
}

///|
pub impl Eq for MediaSessionManager_OnMediaKeyEventSessionChangedListener with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for MediaSessionManager_OnMediaKeyEventSessionChangedListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MediaSessionManager_OnMediaKeyEventSessionChangedListener with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MediaSessionManager_OnMediaKeyEventSessionChangedListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MediaSessionManager_OnMediaKeyEventSessionChangedListener with Eq::{
  equal,
  not_equal,
}

///|
pub extend MediaSessionManager_OnMediaKeyEventSessionChangedListener with Hash::{
  hash_combine,
  hash,
}

///|
pub extend MediaSessionManager_OnMediaKeyEventSessionChangedListener with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for MediaSessionManager_OnMediaKeyEventSessionChangedListener with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "MediaSessionManager_OnMediaKeyEventSessionChangedListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MediaSessionManager_OnMediaKeyEventSessionChangedListener with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsMediaSessionManager_OnMediaKeyEventSessionChangedListener {
  fn as_media_session_manager_on_media_key_event_session_changed_listener(Self) -> MediaSessionManager_OnMediaKeyEventSessionChangedListener
}

///|
pub impl IsMediaSessionManager_OnMediaKeyEventSessionChangedListener for MediaSessionManager_OnMediaKeyEventSessionChangedListener with fn as_media_session_manager_on_media_key_event_session_changed_listener(
  self,
) {
  self
}

///|
pub extend MediaSessionManager_OnMediaKeyEventSessionChangedListener with IsMediaSessionManager_OnMediaKeyEventSessionChangedListener::{
  as_media_session_manager_on_media_key_event_session_changed_listener,
}

///|
pub impl @JavaLang.IsObject for MediaSessionManager_OnMediaKeyEventSessionChangedListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MediaSessionManager_OnMediaKeyEventSessionChangedListener with @JavaLang.IsObject::{
  as_object,
}

///|
let m_media_session_manager_on_media_key_event_session_changed_listener__on_media_key_event_session_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/session/MediaSessionManager$OnMediaKeyEventSessionChangedListener",
  b"onMediaKeyEventSessionChanged", b"(Ljava/lang/String;Landroid/media/session/MediaSession$Token;)V",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/session/MediaSessionManager.OnMediaKeyEventSessionChangedListener#onMediaKeyEventSessionChanged(java.lang.String,%20android.media.session.MediaSession.Token)>
pub fn[T : IsMediaSession_Token] MediaSessionManager_OnMediaKeyEventSessionChangedListener::on_media_key_event_session_changed(
  self : MediaSessionManager_OnMediaKeyEventSessionChangedListener,
  arg0 : String,
  arg1 : T?,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_media_session_manager_on_media_key_event_session_changed_listener__on_media_key_event_session_changed.borrow_args(
    2,
  )
  args.set_string(0, arg0)
  let held1 = match arg1 {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_media_session_token().as_jobject()
  }
  args.set_obj(1, held1)
  m_media_session_manager_on_media_key_event_session_changed_listener__on_media_key_event_session_changed.invoke_void(
    self.0,
    args,
  )
  args.drop_locals()
  m_media_session_manager_on_media_key_event_session_changed_listener__on_media_key_event_session_changed.release_args()
  @JniRuntime.keepalive(held1)
}

///|
pub fn MediaSessionManager_OnMediaKeyEventSessionChangedListener::on_media_key_event_session_changed_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
pub fn[T : @JniRuntime.JavaObject] MediaSessionManager_OnMediaKeyEventSessionChangedListener::cast(
  obj : T,
) -> MediaSessionManager_OnMediaKeyEventSessionChangedListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.media.session.MediaSessionManager$OnMediaKeyEventSessionChangedListener.onMediaKeyEventSessionChanged`.
pub fn MediaSessionManager_OnMediaKeyEventSessionChangedListener::implement(
  on_media_key_event_session_changed : (String, MediaSession_Token?) -> Unit raise?,
) -> MediaSessionManager_OnMediaKeyEventSessionChangedListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [
      b"android/media/session/MediaSessionManager$OnMediaKeyEventSessionChangedListener",
    ],
    (__sig, __args) => {
      if __sig ==
        "onMediaKeyEventSessionChanged(Ljava/lang/String;Landroid/media/session/MediaSession$Token;)V" &&
        __args.length() >= 2 {
        let __a0 : String = match __args[0] {
          None => {
            @JniRuntime.abort_null()
            ""
          }
          Some(obj) => obj.as_string()
        }
        let __a1 : MediaSession_Token? = match __args[1] {
          None => None
          Some(obj) => Some(MediaSession_Token::from_jobject(obj))
        }
        on_media_key_event_session_changed(__a0, __a1)
        None
      } else {
        None
      }
    },
  )
  MediaSessionManager_OnMediaKeyEventSessionChangedListener::from_jobject(
    __proxy,
  )
}
