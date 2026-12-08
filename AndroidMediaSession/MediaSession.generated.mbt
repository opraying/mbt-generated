///|
/// Docs: <https://developer.android.com/reference/android/media/session/MediaSession>
/// java: android.media.session.MediaSession
pub struct MediaSession(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MediaSession with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MediaSession with fn from_jobject(obj) {
  MediaSession(obj)
}

///|
pub impl @JniRuntime.JavaObject for MediaSession with fn static_class_name() {
  Some(b"android/media/session/MediaSession")
}

///|
pub impl Eq for MediaSession with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MediaSession with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MediaSession with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MediaSession with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MediaSession with Eq::{equal, not_equal}

///|
pub extend MediaSession with Hash::{hash_combine, hash}

///|
pub extend MediaSession with Show::{output, to_string}

///|
pub impl @debug.Debug for MediaSession with fn to_repr(self) {
  @debug.Repr::opaque_("MediaSession", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend MediaSession with @debug.Debug::{to_repr}

///|
pub(open) trait IsMediaSession {
  fn as_media_session(Self) -> MediaSession
}

///|
pub impl IsMediaSession for MediaSession with fn as_media_session(self) {
  self
}

///|
pub extend MediaSession with IsMediaSession::{as_media_session}

///|
pub impl @JavaLang.IsObject for MediaSession with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MediaSession with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/media/session/MediaSession#FLAG_HANDLES_MEDIA_BUTTONS>
pub const MediaSession_FLAG_HANDLES_MEDIA_BUTTONS : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/media/session/MediaSession#FLAG_HANDLES_TRANSPORT_CONTROLS>
pub const MediaSession_FLAG_HANDLES_TRANSPORT_CONTROLS : Int32 = 2

///|
let m_media_session__controller : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/session/MediaSession", b"getController", b"()Landroid/media/session/MediaController;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/session/MediaSession#getController()>
pub fn MediaSession::controller(self : MediaSession) -> MediaController {
  let value = m_media_session__controller.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      MediaController::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => MediaController::from_jobject(obj)
  }
}

///|
let m_media_session__current_controller_info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/session/MediaSession", b"getCurrentControllerInfo", b"()Landroid/media/session/MediaSessionManager$RemoteUserInfo;",
  false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/session/MediaSession#getCurrentControllerInfo()>
pub fn MediaSession::current_controller_info(
  self : MediaSession,
) -> MediaSessionManager_RemoteUserInfo raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_media_session__current_controller_info.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      MediaSessionManager_RemoteUserInfo::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => MediaSessionManager_RemoteUserInfo::from_jobject(obj)
  }
}

///|
pub fn MediaSession::current_controller_info_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_media_session__is_active : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/session/MediaSession", b"isActive", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/session/MediaSession#isActive()>
pub fn MediaSession::is_active(self : MediaSession) -> Bool {
  let value = m_media_session__is_active.invoke_bool_0(self.0)
  value
}

///|
let m_media_session__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/session/MediaSession", b"<init>", b"(Landroid/content/Context;Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/session/MediaSession#MediaSession(android.content.Context,%20java.lang.String)>
pub fn[T : @AndroidContent.IsContext] MediaSession::new(
  context : T,
  tag : String,
) -> MediaSession {
  let args = m_media_session__new.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, tag)
  let made = m_media_session__new.invoke_new(args)
  args.drop_locals()
  m_media_session__new.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => MediaSession::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      MediaSession::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_media_session__new_bundle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/session/MediaSession", b"<init>", b"(Landroid/content/Context;Ljava/lang/String;Landroid/os/Bundle;)V",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/session/MediaSession#MediaSession(android.content.Context,%20java.lang.String,%20android.os.Bundle)>
pub fn[T0 : @AndroidContent.IsContext, T2 : @AndroidOs.IsBundle] MediaSession::new_bundle(
  context : T0,
  tag : String,
  session_info : T2?,
) -> MediaSession raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_media_session__new_bundle.borrow_args(3)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, tag)
  let held2 = match session_info {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  args.set_obj(2, held2)
  let made = m_media_session__new_bundle.invoke_new(args)
  args.drop_locals()
  m_media_session__new_bundle.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  match made {
    Some(obj) => MediaSession::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      MediaSession::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn MediaSession::new_bundle_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_media_session__release : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/session/MediaSession", b"release", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/session/MediaSession#release()>
pub fn MediaSession::release(self : MediaSession) -> Unit {
  m_media_session__release.invoke_void_0(self.0)
}

///|
let m_media_session__send_session_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/session/MediaSession", b"sendSessionEvent", b"(Ljava/lang/String;Landroid/os/Bundle;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/session/MediaSession#sendSessionEvent(java.lang.String,%20android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] MediaSession::send_session_event(
  self : MediaSession,
  event : String,
  extras : T?,
) -> Unit {
  let args = m_media_session__send_session_event.borrow_args(2)
  args.set_string(0, event)
  let held1 = match extras {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  args.set_obj(1, held1)
  m_media_session__send_session_event.invoke_void(self.0, args)
  args.drop_locals()
  m_media_session__send_session_event.release_args()
  @JniRuntime.keepalive(held1)
}

///|
let m_media_session__session_token : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/session/MediaSession", b"getSessionToken", b"()Landroid/media/session/MediaSession$Token;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/session/MediaSession#getSessionToken()>
pub fn MediaSession::session_token(self : MediaSession) -> MediaSession_Token {
  let value = m_media_session__session_token.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      MediaSession_Token::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => MediaSession_Token::from_jobject(obj)
  }
}

///|
let m_media_session__set_active : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/session/MediaSession", b"setActive", b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/session/MediaSession#setActive(boolean)>
pub fn MediaSession::set_active(self : MediaSession, active : Bool) -> Unit {
  m_media_session__set_active.invoke_void_bool(self.0, active)
}

///|
let m_media_session__set_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/session/MediaSession", b"setCallback", b"(Landroid/media/session/MediaSession$Callback;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/session/MediaSession#setCallback(android.media.session.MediaSession.Callback)>
pub fn[T : IsMediaSession_Callback] MediaSession::set_callback(
  self : MediaSession,
  callback : T?,
) -> Unit {
  let held0 = match callback {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_media_session_callback().as_jobject()
  }
  m_media_session__set_callback.invoke_void_obj(self.0, held0)
}

///|
let m_media_session__set_callback_handler : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/session/MediaSession", b"setCallback", b"(Landroid/media/session/MediaSession$Callback;Landroid/os/Handler;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/session/MediaSession#setCallback(android.media.session.MediaSession.Callback,%20android.os.Handler)>
pub fn[T0 : IsMediaSession_Callback, T1 : @AndroidOs.IsHandler] MediaSession::set_callback_handler(
  self : MediaSession,
  callback : T0?,
  handler : T1?,
) -> Unit {
  let held0 = match callback {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_media_session_callback().as_jobject()
  }
  let held1 = match handler {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_handler().as_jobject()
  }
  m_media_session__set_callback_handler.invoke_void_obj_obj(
    self.0,
    held0,
    held1,
  )
}

///|
let m_media_session__set_extras : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/session/MediaSession", b"setExtras", b"(Landroid/os/Bundle;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/session/MediaSession#setExtras(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] MediaSession::set_extras(
  self : MediaSession,
  extras : T?,
) -> Unit {
  let held0 = match extras {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  m_media_session__set_extras.invoke_void_obj(self.0, held0)
}

///|
let m_media_session__set_flags : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/session/MediaSession", b"setFlags", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/session/MediaSession#setFlags(int)>
pub fn MediaSession::set_flags(self : MediaSession, flags : Int32) -> Unit {
  m_media_session__set_flags.invoke_void_i32(self.0, flags)
}

///|
let m_media_session__set_media_button_broadcast_receiver : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/session/MediaSession", b"setMediaButtonBroadcastReceiver", b"(Landroid/content/ComponentName;)V",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/session/MediaSession#setMediaButtonBroadcastReceiver(android.content.ComponentName)>
pub fn[T : @AndroidContent.IsComponentName] MediaSession::set_media_button_broadcast_receiver(
  self : MediaSession,
  broadcast_receiver : T?,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let held0 = match broadcast_receiver {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_component_name().as_jobject()
  }
  m_media_session__set_media_button_broadcast_receiver.invoke_void_obj(
    self.0,
    held0,
  )
}

///|
pub fn MediaSession::set_media_button_broadcast_receiver_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_media_session__set_media_button_receiver : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/session/MediaSession", b"setMediaButtonReceiver", b"(Landroid/app/PendingIntent;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/session/MediaSession#setMediaButtonReceiver(android.app.PendingIntent)>
pub fn MediaSession::set_media_button_receiver(
  self : MediaSession,
  mbr : @JniRuntime.JObject?,
) -> Unit {
  let held0 = match mbr {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_jobject()
  }
  m_media_session__set_media_button_receiver.invoke_void_obj(self.0, held0)
}

///|
let m_media_session__set_metadata : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/session/MediaSession", b"setMetadata", b"(Landroid/media/MediaMetadata;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/session/MediaSession#setMetadata(android.media.MediaMetadata)>
pub fn MediaSession::set_metadata(
  self : MediaSession,
  metadata : @JniRuntime.JObject?,
) -> Unit {
  let held0 = match metadata {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_jobject()
  }
  m_media_session__set_metadata.invoke_void_obj(self.0, held0)
}

///|
let m_media_session__set_playback_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/session/MediaSession", b"setPlaybackState", b"(Landroid/media/session/PlaybackState;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/session/MediaSession#setPlaybackState(android.media.session.PlaybackState)>
pub fn[T : IsPlaybackState] MediaSession::set_playback_state(
  self : MediaSession,
  state : T?,
) -> Unit {
  let held0 = match state {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_playback_state().as_jobject()
  }
  m_media_session__set_playback_state.invoke_void_obj(self.0, held0)
}

///|
let m_media_session__set_playback_to_local : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/session/MediaSession", b"setPlaybackToLocal", b"(Landroid/media/AudioAttributes;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/session/MediaSession#setPlaybackToLocal(android.media.AudioAttributes)>
pub fn MediaSession::set_playback_to_local(
  self : MediaSession,
  attributes : @JniRuntime.JObject,
) -> Unit {
  m_media_session__set_playback_to_local.invoke_void_obj(
    self.0,
    attributes.as_jobject(),
  )
}

///|
let m_media_session__set_playback_to_remote : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/session/MediaSession", b"setPlaybackToRemote", b"(Landroid/media/VolumeProvider;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/session/MediaSession#setPlaybackToRemote(android.media.VolumeProvider)>
pub fn MediaSession::set_playback_to_remote(
  self : MediaSession,
  volume_provider : @JniRuntime.JObject,
) -> Unit {
  m_media_session__set_playback_to_remote.invoke_void_obj(
    self.0,
    volume_provider.as_jobject(),
  )
}

///|
let m_media_session__set_queue : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/session/MediaSession", b"setQueue", b"(Ljava/util/List;)V", false,
)

///|
/// signature: (Ljava/util/List<Landroid/media/session/MediaSession$QueueItem;>;)V
/// Docs: <https://developer.android.com/reference/android/media/session/MediaSession#setQueue(java.util.List)>
pub fn[T : @JavaUtil.IsList] MediaSession::set_queue(
  self : MediaSession,
  queue : T?,
) -> Unit {
  let held0 = match queue {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_list().as_jobject()
  }
  m_media_session__set_queue.invoke_void_obj(self.0, held0)
}

///|
let m_media_session__set_queue_title : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/session/MediaSession", b"setQueueTitle", b"(Ljava/lang/CharSequence;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/session/MediaSession#setQueueTitle(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] MediaSession::set_queue_title(
  self : MediaSession,
  title : T,
) -> Unit {
  m_media_session__set_queue_title.invoke_void_obj(
    self.0,
    title.to_char_sequence(),
  )
}

///|
let m_media_session__set_rating_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/session/MediaSession", b"setRatingType", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/session/MediaSession#setRatingType(int)>
pub fn MediaSession::set_rating_type(
  self : MediaSession,
  type_ : Int32,
) -> Unit {
  m_media_session__set_rating_type.invoke_void_i32(self.0, type_)
}

///|
let m_media_session__set_session_activity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/session/MediaSession", b"setSessionActivity", b"(Landroid/app/PendingIntent;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/session/MediaSession#setSessionActivity(android.app.PendingIntent)>
pub fn MediaSession::set_session_activity(
  self : MediaSession,
  pi : @JniRuntime.JObject?,
) -> Unit {
  let held0 = match pi {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_jobject()
  }
  m_media_session__set_session_activity.invoke_void_obj(self.0, held0)
}

///|
pub fn[T : @JniRuntime.JavaObject] MediaSession::cast(obj : T) -> MediaSession? {
  @JniRuntime.cast(obj.as_jobject())
}
