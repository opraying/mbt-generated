///|
/// Docs: <https://developer.android.com/reference/android/media/session/MediaSessionManager.OnActiveSessionsChangedListener>
/// java: android.media.session.MediaSessionManager$OnActiveSessionsChangedListener
pub struct MediaSessionManager_OnActiveSessionsChangedListener(
  @JniRuntime.JObject,
)

///|
pub impl @JniRuntime.JavaObject for MediaSessionManager_OnActiveSessionsChangedListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MediaSessionManager_OnActiveSessionsChangedListener with fn from_jobject(
  obj,
) {
  MediaSessionManager_OnActiveSessionsChangedListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for MediaSessionManager_OnActiveSessionsChangedListener with fn static_class_name() {
  Some(
    b"android/media/session/MediaSessionManager$OnActiveSessionsChangedListener",
  )
}

///|
pub impl Eq for MediaSessionManager_OnActiveSessionsChangedListener with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for MediaSessionManager_OnActiveSessionsChangedListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MediaSessionManager_OnActiveSessionsChangedListener with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MediaSessionManager_OnActiveSessionsChangedListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MediaSessionManager_OnActiveSessionsChangedListener with Eq::{
  equal,
  not_equal,
}

///|
pub extend MediaSessionManager_OnActiveSessionsChangedListener with Hash::{
  hash_combine,
  hash,
}

///|
pub extend MediaSessionManager_OnActiveSessionsChangedListener with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for MediaSessionManager_OnActiveSessionsChangedListener with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "MediaSessionManager_OnActiveSessionsChangedListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MediaSessionManager_OnActiveSessionsChangedListener with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsMediaSessionManager_OnActiveSessionsChangedListener {
  fn as_media_session_manager_on_active_sessions_changed_listener(Self) -> MediaSessionManager_OnActiveSessionsChangedListener
}

///|
pub impl IsMediaSessionManager_OnActiveSessionsChangedListener for MediaSessionManager_OnActiveSessionsChangedListener with fn as_media_session_manager_on_active_sessions_changed_listener(
  self,
) {
  self
}

///|
pub extend MediaSessionManager_OnActiveSessionsChangedListener with IsMediaSessionManager_OnActiveSessionsChangedListener::{
  as_media_session_manager_on_active_sessions_changed_listener,
}

///|
pub impl @JavaLang.IsObject for MediaSessionManager_OnActiveSessionsChangedListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MediaSessionManager_OnActiveSessionsChangedListener with @JavaLang.IsObject::{
  as_object,
}

///|
let m_media_session_manager_on_active_sessions_changed_listener__on_active_sessions_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/session/MediaSessionManager$OnActiveSessionsChangedListener", b"onActiveSessionsChanged",
  b"(Ljava/util/List;)V", false,
)

///|
/// signature: (Ljava/util/List<Landroid/media/session/MediaController;>;)V
/// Docs: <https://developer.android.com/reference/android/media/session/MediaSessionManager.OnActiveSessionsChangedListener#onActiveSessionsChanged(java.util.List)>
pub fn[T : @JavaUtil.IsList] MediaSessionManager_OnActiveSessionsChangedListener::on_active_sessions_changed(
  self : MediaSessionManager_OnActiveSessionsChangedListener,
  controllers : T?,
) -> Unit {
  let held0 = match controllers {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_list().as_jobject()
  }
  m_media_session_manager_on_active_sessions_changed_listener__on_active_sessions_changed.invoke_void_obj(
    self.0,
    held0,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] MediaSessionManager_OnActiveSessionsChangedListener::cast(
  obj : T,
) -> MediaSessionManager_OnActiveSessionsChangedListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.media.session.MediaSessionManager$OnActiveSessionsChangedListener.onActiveSessionsChanged`.
pub fn MediaSessionManager_OnActiveSessionsChangedListener::implement(
  on_active_sessions_changed : (@JavaUtil.List[@JniRuntime.JObject]?) -> Unit raise?,
) -> MediaSessionManager_OnActiveSessionsChangedListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [
      b"android/media/session/MediaSessionManager$OnActiveSessionsChangedListener",
    ],
    (__sig, __args) => {
      if __sig == "onActiveSessionsChanged(Ljava/util/List;)V" &&
        __args.length() >= 1 {
        let __a0 : @JavaUtil.List[@JniRuntime.JObject]? = match __args[0] {
          None => None
          Some(obj) => Some(@JavaUtil.List::from_jobject(obj))
        }
        on_active_sessions_changed(__a0)
        None
      } else {
        None
      }
    },
  )
  MediaSessionManager_OnActiveSessionsChangedListener::from_jobject(__proxy)
}
