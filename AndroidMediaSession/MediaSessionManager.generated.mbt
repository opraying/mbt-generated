///|
/// Docs: <https://developer.android.com/reference/android/media/session/MediaSessionManager>
/// java: android.media.session.MediaSessionManager
pub struct MediaSessionManager(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MediaSessionManager with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MediaSessionManager with fn from_jobject(
  obj,
) {
  MediaSessionManager(obj)
}

///|
pub impl @JniRuntime.JavaObject for MediaSessionManager with fn static_class_name() {
  Some(b"android/media/session/MediaSessionManager")
}

///|
pub impl Eq for MediaSessionManager with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MediaSessionManager with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MediaSessionManager with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MediaSessionManager with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MediaSessionManager with Eq::{equal, not_equal}

///|
pub extend MediaSessionManager with Hash::{hash_combine, hash}

///|
pub extend MediaSessionManager with Show::{output, to_string}

///|
pub impl @debug.Debug for MediaSessionManager with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MediaSessionManager",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MediaSessionManager with @debug.Debug::{to_repr}

///|
pub(open) trait IsMediaSessionManager {
  fn as_media_session_manager(Self) -> MediaSessionManager
}

///|
pub impl IsMediaSessionManager for MediaSessionManager with fn as_media_session_manager(
  self,
) {
  self
}

///|
pub extend MediaSessionManager with IsMediaSessionManager::{
  as_media_session_manager,
}

///|
pub impl @JavaLang.IsObject for MediaSessionManager with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MediaSessionManager with @JavaLang.IsObject::{as_object}

///|
let m_media_session_manager__add_on_active_sessions_changed_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/session/MediaSessionManager", b"addOnActiveSessionsChangedListener",
  b"(Landroid/media/session/MediaSessionManager$OnActiveSessionsChangedListener;Landroid/content/ComponentName;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/session/MediaSessionManager#addOnActiveSessionsChangedListener(android.media.session.MediaSessionManager.OnActiveSessionsChangedListener,%20android.content.ComponentName)>
pub fn[
  T0 : IsMediaSessionManager_OnActiveSessionsChangedListener,
  T1 : @AndroidContent.IsComponentName,
] MediaSessionManager::add_on_active_sessions_changed_listener(
  self : MediaSessionManager,
  session_listener : T0,
  notification_listener : T1?,
) -> Unit {
  let held1 = match notification_listener {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_component_name().as_jobject()
  }
  m_media_session_manager__add_on_active_sessions_changed_listener.invoke_void_obj_obj(
    self.0,
    session_listener
    .as_media_session_manager_on_active_sessions_changed_listener()
    .as_jobject(),
    held1,
  )
}

///|
let m_media_session_manager__add_on_active_sessions_changed_listener_handler : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/session/MediaSessionManager", b"addOnActiveSessionsChangedListener",
  b"(Landroid/media/session/MediaSessionManager$OnActiveSessionsChangedListener;Landroid/content/ComponentName;Landroid/os/Handler;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/session/MediaSessionManager#addOnActiveSessionsChangedListener(android.media.session.MediaSessionManager.OnActiveSessionsChangedListener,%20android.content.ComponentName,%20android.os.Handler)>
pub fn[
  T0 : IsMediaSessionManager_OnActiveSessionsChangedListener,
  T1 : @AndroidContent.IsComponentName,
  T2 : @AndroidOs.IsHandler,
] MediaSessionManager::add_on_active_sessions_changed_listener_handler(
  self : MediaSessionManager,
  session_listener : T0,
  notification_listener : T1?,
  handler : T2?,
) -> Unit {
  let args = m_media_session_manager__add_on_active_sessions_changed_listener_handler.borrow_args(
    3,
  )
  let held0 = session_listener
    .as_media_session_manager_on_active_sessions_changed_listener()
    .as_jobject()
  args.set_obj(0, held0)
  let held1 = match notification_listener {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_component_name().as_jobject()
  }
  args.set_obj(1, held1)
  let held2 = match handler {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_handler().as_jobject()
  }
  args.set_obj(2, held2)
  m_media_session_manager__add_on_active_sessions_changed_listener_handler.invoke_void(
    self.0,
    args,
  )
  m_media_session_manager__add_on_active_sessions_changed_listener_handler.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
let m_media_session_manager__add_on_media_key_event_session_changed_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/session/MediaSessionManager", b"addOnMediaKeyEventSessionChangedListener",
  b"(Ljava/util/concurrent/Executor;Landroid/media/session/MediaSessionManager$OnMediaKeyEventSessionChangedListener;)V",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/session/MediaSessionManager#addOnMediaKeyEventSessionChangedListener(java.util.concurrent.Executor,%20android.media.session.MediaSessionManager.OnMediaKeyEventSessionChangedListener)>
pub fn[
  T0 : @JavaUtilConcurrent.IsExecutor,
  T1 : IsMediaSessionManager_OnMediaKeyEventSessionChangedListener,
] MediaSessionManager::add_on_media_key_event_session_changed_listener(
  self : MediaSessionManager,
  executor : T0,
  listener : T1,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  m_media_session_manager__add_on_media_key_event_session_changed_listener.invoke_void_obj_obj(
    self.0,
    executor.as_executor().as_jobject(),
    listener
    .as_media_session_manager_on_media_key_event_session_changed_listener()
    .as_jobject(),
  )
}

///|
pub fn MediaSessionManager::add_on_media_key_event_session_changed_listener_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_media_session_manager__add_on_session2tokens_changed_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/session/MediaSessionManager", b"addOnSession2TokensChangedListener",
  b"(Landroid/media/session/MediaSessionManager$OnSession2TokensChangedListener;)V",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/session/MediaSessionManager#addOnSession2TokensChangedListener(android.media.session.MediaSessionManager.OnSession2TokensChangedListener)>
pub fn[T : IsMediaSessionManager_OnSession2TokensChangedListener] MediaSessionManager::add_on_session2tokens_changed_listener(
  self : MediaSessionManager,
  listener : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_media_session_manager__add_on_session2tokens_changed_listener.invoke_void_obj(
    self.0,
    listener
    .as_media_session_manager_on_session2tokens_changed_listener()
    .as_jobject(),
  )
}

///|
pub fn MediaSessionManager::add_on_session2tokens_changed_listener_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_media_session_manager__add_on_session2tokens_changed_listener_handler : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/session/MediaSessionManager", b"addOnSession2TokensChangedListener",
  b"(Landroid/media/session/MediaSessionManager$OnSession2TokensChangedListener;Landroid/os/Handler;)V",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/session/MediaSessionManager#addOnSession2TokensChangedListener(android.media.session.MediaSessionManager.OnSession2TokensChangedListener,%20android.os.Handler)>
pub fn[
  T0 : IsMediaSessionManager_OnSession2TokensChangedListener,
  T1 : @AndroidOs.IsHandler,
] MediaSessionManager::add_on_session2tokens_changed_listener_handler(
  self : MediaSessionManager,
  listener : T0,
  handler : T1,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_media_session_manager__add_on_session2tokens_changed_listener_handler.invoke_void_obj_obj(
    self.0,
    listener
    .as_media_session_manager_on_session2tokens_changed_listener()
    .as_jobject(),
    handler.as_handler().as_jobject(),
  )
}

///|
pub fn MediaSessionManager::add_on_session2tokens_changed_listener_handler_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_media_session_manager__get_active_sessions : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/session/MediaSessionManager", b"getActiveSessions", b"(Landroid/content/ComponentName;)Ljava/util/List;",
  false,
)

///|
/// signature: (Landroid/content/ComponentName;)Ljava/util/List<Landroid/media/session/MediaController;>;
/// Docs: <https://developer.android.com/reference/android/media/session/MediaSessionManager#getActiveSessions(android.content.ComponentName)>
pub fn[T : @AndroidContent.IsComponentName] MediaSessionManager::get_active_sessions(
  self : MediaSessionManager,
  notification_listener : T?,
) -> @JavaUtil.List[MediaController] {
  let held0 = match notification_listener {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_component_name().as_jobject()
  }
  let value = m_media_session_manager__get_active_sessions.invoke_obj_obj(
    self.0,
    held0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
let m_media_session_manager__is_trusted_for_media_control : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/session/MediaSessionManager", b"isTrustedForMediaControl", b"(Landroid/media/session/MediaSessionManager$RemoteUserInfo;)Z",
  false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/session/MediaSessionManager#isTrustedForMediaControl(android.media.session.MediaSessionManager.RemoteUserInfo)>
pub fn[T : IsMediaSessionManager_RemoteUserInfo] MediaSessionManager::is_trusted_for_media_control(
  self : MediaSessionManager,
  user_info : T,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_media_session_manager__is_trusted_for_media_control.invoke_bool_obj(
    self.0,
    user_info.as_media_session_manager_remote_user_info().as_jobject(),
  )
  value
}

///|
pub fn MediaSessionManager::is_trusted_for_media_control_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_media_session_manager__media_key_event_session : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/session/MediaSessionManager", b"getMediaKeyEventSession", b"()Landroid/media/session/MediaSession$Token;",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/session/MediaSessionManager#getMediaKeyEventSession()>
pub fn MediaSessionManager::media_key_event_session(
  self : MediaSessionManager,
) -> MediaSession_Token? raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_media_session_manager__media_key_event_session.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(MediaSession_Token::from_jobject(obj))
  }
}

///|
pub fn MediaSessionManager::media_key_event_session_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_media_session_manager__media_key_event_session_package_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/session/MediaSessionManager", b"getMediaKeyEventSessionPackageName",
  b"()Ljava/lang/String;", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/session/MediaSessionManager#getMediaKeyEventSessionPackageName()>
pub fn MediaSessionManager::media_key_event_session_package_name(
  self : MediaSessionManager,
) -> String raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_media_session_manager__media_key_event_session_package_name.invoke_string_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
pub fn MediaSessionManager::media_key_event_session_package_name_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_media_session_manager__notify_session2created : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/session/MediaSessionManager", b"notifySession2Created", b"(Landroid/media/Session2Token;)V",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/session/MediaSessionManager#notifySession2Created(android.media.Session2Token)>
pub fn MediaSessionManager::notify_session2created(
  self : MediaSessionManager,
  token : @JniRuntime.JObject,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_media_session_manager__notify_session2created.invoke_void_obj(
    self.0,
    token.as_jobject(),
  )
}

///|
pub fn MediaSessionManager::notify_session2created_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_media_session_manager__remove_on_active_sessions_changed_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/session/MediaSessionManager", b"removeOnActiveSessionsChangedListener",
  b"(Landroid/media/session/MediaSessionManager$OnActiveSessionsChangedListener;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/session/MediaSessionManager#removeOnActiveSessionsChangedListener(android.media.session.MediaSessionManager.OnActiveSessionsChangedListener)>
pub fn[T : IsMediaSessionManager_OnActiveSessionsChangedListener] MediaSessionManager::remove_on_active_sessions_changed_listener(
  self : MediaSessionManager,
  session_listener : T,
) -> Unit {
  m_media_session_manager__remove_on_active_sessions_changed_listener.invoke_void_obj(
    self.0,
    session_listener
    .as_media_session_manager_on_active_sessions_changed_listener()
    .as_jobject(),
  )
}

///|
let m_media_session_manager__remove_on_media_key_event_session_changed_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/session/MediaSessionManager", b"removeOnMediaKeyEventSessionChangedListener",
  b"(Landroid/media/session/MediaSessionManager$OnMediaKeyEventSessionChangedListener;)V",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/session/MediaSessionManager#removeOnMediaKeyEventSessionChangedListener(android.media.session.MediaSessionManager.OnMediaKeyEventSessionChangedListener)>
pub fn[T : IsMediaSessionManager_OnMediaKeyEventSessionChangedListener] MediaSessionManager::remove_on_media_key_event_session_changed_listener(
  self : MediaSessionManager,
  listener : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  m_media_session_manager__remove_on_media_key_event_session_changed_listener.invoke_void_obj(
    self.0,
    listener
    .as_media_session_manager_on_media_key_event_session_changed_listener()
    .as_jobject(),
  )
}

///|
pub fn MediaSessionManager::remove_on_media_key_event_session_changed_listener_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_media_session_manager__remove_on_session2tokens_changed_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/session/MediaSessionManager", b"removeOnSession2TokensChangedListener",
  b"(Landroid/media/session/MediaSessionManager$OnSession2TokensChangedListener;)V",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/session/MediaSessionManager#removeOnSession2TokensChangedListener(android.media.session.MediaSessionManager.OnSession2TokensChangedListener)>
pub fn[T : IsMediaSessionManager_OnSession2TokensChangedListener] MediaSessionManager::remove_on_session2tokens_changed_listener(
  self : MediaSessionManager,
  listener : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_media_session_manager__remove_on_session2tokens_changed_listener.invoke_void_obj(
    self.0,
    listener
    .as_media_session_manager_on_session2tokens_changed_listener()
    .as_jobject(),
  )
}

///|
pub fn MediaSessionManager::remove_on_session2tokens_changed_listener_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_media_session_manager__session2tokens : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/session/MediaSessionManager", b"getSession2Tokens", b"()Ljava/util/List;",
  false,
)

///|
/// signature: ()Ljava/util/List<Landroid/media/Session2Token;>;
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/session/MediaSessionManager#getSession2Tokens()>
pub fn MediaSessionManager::session2tokens(
  self : MediaSessionManager,
) -> @JavaUtil.List[@JniRuntime.JObject] raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_media_session_manager__session2tokens.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
pub fn MediaSessionManager::session2tokens_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
pub fn[T : @JniRuntime.JavaObject] MediaSessionManager::cast(
  obj : T,
) -> MediaSessionManager? {
  @JniRuntime.cast(obj.as_jobject())
}
