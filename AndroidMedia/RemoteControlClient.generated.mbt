///|
/// RemoteControlClient enables exposing information meant to be consumed by remote controls capable of displaying metadata, artwork and media transport control buttons.
/// Docs: <https://developer.android.com/reference/android/media/RemoteControlClient>
/// java: android.media.RemoteControlClient
pub struct RemoteControlClient(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for RemoteControlClient with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for RemoteControlClient with fn from_jobject(
  obj,
) {
  RemoteControlClient(obj)
}

///|
pub impl @JniRuntime.JavaObject for RemoteControlClient with fn static_class_name() {
  Some(b"android/media/RemoteControlClient")
}

///|
pub impl Eq for RemoteControlClient with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for RemoteControlClient with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for RemoteControlClient with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend RemoteControlClient with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend RemoteControlClient with Eq::{equal, not_equal}

///|
pub extend RemoteControlClient with Hash::{hash_combine, hash}

///|
pub extend RemoteControlClient with Show::{output, to_string}

///|
pub impl @debug.Debug for RemoteControlClient with fn to_repr(self) {
  @debug.Repr::opaque_(
    "RemoteControlClient",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend RemoteControlClient with @debug.Debug::{to_repr}

///|
pub(open) trait IsRemoteControlClient {
  fn as_remote_control_client(Self) -> RemoteControlClient
}

///|
pub impl IsRemoteControlClient for RemoteControlClient with fn as_remote_control_client(
  self,
) {
  self
}

///|
pub extend RemoteControlClient with IsRemoteControlClient::{
  as_remote_control_client,
}

///|
pub impl @JavaLang.IsObject for RemoteControlClient with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend RemoteControlClient with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/media/RemoteControlClient#FLAG_KEY_MEDIA_FAST_FORWARD>
pub const RemoteControlClient_FLAG_KEY_MEDIA_FAST_FORWARD : Int32 = 64

///|
/// Docs: <https://developer.android.com/reference/android/media/RemoteControlClient#FLAG_KEY_MEDIA_NEXT>
pub const RemoteControlClient_FLAG_KEY_MEDIA_NEXT : Int32 = 128

///|
/// Docs: <https://developer.android.com/reference/android/media/RemoteControlClient#FLAG_KEY_MEDIA_PAUSE>
pub const RemoteControlClient_FLAG_KEY_MEDIA_PAUSE : Int32 = 16

///|
/// Docs: <https://developer.android.com/reference/android/media/RemoteControlClient#FLAG_KEY_MEDIA_PLAY>
pub const RemoteControlClient_FLAG_KEY_MEDIA_PLAY : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/media/RemoteControlClient#FLAG_KEY_MEDIA_PLAY_PAUSE>
pub const RemoteControlClient_FLAG_KEY_MEDIA_PLAY_PAUSE : Int32 = 8

///|
/// Docs: <https://developer.android.com/reference/android/media/RemoteControlClient#FLAG_KEY_MEDIA_POSITION_UPDATE>
pub const RemoteControlClient_FLAG_KEY_MEDIA_POSITION_UPDATE : Int32 = 256

///|
/// Docs: <https://developer.android.com/reference/android/media/RemoteControlClient#FLAG_KEY_MEDIA_PREVIOUS>
pub const RemoteControlClient_FLAG_KEY_MEDIA_PREVIOUS : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/media/RemoteControlClient#FLAG_KEY_MEDIA_RATING>
pub const RemoteControlClient_FLAG_KEY_MEDIA_RATING : Int32 = 512

///|
/// Docs: <https://developer.android.com/reference/android/media/RemoteControlClient#FLAG_KEY_MEDIA_REWIND>
pub const RemoteControlClient_FLAG_KEY_MEDIA_REWIND : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/media/RemoteControlClient#FLAG_KEY_MEDIA_STOP>
pub const RemoteControlClient_FLAG_KEY_MEDIA_STOP : Int32 = 32

///|
/// Docs: <https://developer.android.com/reference/android/media/RemoteControlClient#PLAYSTATE_BUFFERING>
pub const RemoteControlClient_PLAYSTATE_BUFFERING : Int32 = 8

///|
/// Docs: <https://developer.android.com/reference/android/media/RemoteControlClient#PLAYSTATE_ERROR>
pub const RemoteControlClient_PLAYSTATE_ERROR : Int32 = 9

///|
/// Docs: <https://developer.android.com/reference/android/media/RemoteControlClient#PLAYSTATE_FAST_FORWARDING>
pub const RemoteControlClient_PLAYSTATE_FAST_FORWARDING : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/media/RemoteControlClient#PLAYSTATE_PAUSED>
pub const RemoteControlClient_PLAYSTATE_PAUSED : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/media/RemoteControlClient#PLAYSTATE_PLAYING>
pub const RemoteControlClient_PLAYSTATE_PLAYING : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/media/RemoteControlClient#PLAYSTATE_REWINDING>
pub const RemoteControlClient_PLAYSTATE_REWINDING : Int32 = 5

///|
/// Docs: <https://developer.android.com/reference/android/media/RemoteControlClient#PLAYSTATE_SKIPPING_BACKWARDS>
pub const RemoteControlClient_PLAYSTATE_SKIPPING_BACKWARDS : Int32 = 7

///|
/// Docs: <https://developer.android.com/reference/android/media/RemoteControlClient#PLAYSTATE_SKIPPING_FORWARDS>
pub const RemoteControlClient_PLAYSTATE_SKIPPING_FORWARDS : Int32 = 6

///|
/// Docs: <https://developer.android.com/reference/android/media/RemoteControlClient#PLAYSTATE_STOPPED>
pub const RemoteControlClient_PLAYSTATE_STOPPED : Int32 = 1

///|
let m_remote_control_client__edit_metadata : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/RemoteControlClient", b"editMetadata", b"(Z)Landroid/media/RemoteControlClient$MetadataEditor;",
  false,
)

///|
/// Creates a `MetadataEditor`.
/// Docs: <https://developer.android.com/reference/android/media/RemoteControlClient#editMetadata(boolean)>
pub fn RemoteControlClient::edit_metadata(
  self : RemoteControlClient,
  start_empty : Bool,
) -> RemoteControlClient_MetadataEditor? {
  let args = m_remote_control_client__edit_metadata.borrow_args(1)
  args.set_bool(0, start_empty)
  let value = m_remote_control_client__edit_metadata.invoke_obj(self.0, args)
  m_remote_control_client__edit_metadata.release_args()
  match value {
    None => None
    Some(obj) => Some(RemoteControlClient_MetadataEditor::from_jobject(obj))
  }
}

///|
let m_remote_control_client__media_session : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/RemoteControlClient", b"getMediaSession", b"()Landroid/media/session/MediaSession;",
  false,
)

///|
/// Get a `MediaSession` associated with this RCC.
/// Docs: <https://developer.android.com/reference/android/media/RemoteControlClient#getMediaSession()>
pub fn RemoteControlClient::media_session(
  self : RemoteControlClient,
) -> @AndroidMediaSession.MediaSession? {
  let value = m_remote_control_client__media_session.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidMediaSession.MediaSession::from_jobject(obj))
  }
}

///|
let m_remote_control_client__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/RemoteControlClient", b"<init>", b"(Landroid/app/PendingIntent;)V",
  false,
)

///|
/// Class constructor.
/// Docs: <https://developer.android.com/reference/android/media/RemoteControlClient#RemoteControlClient(android.app.PendingIntent)>
pub fn RemoteControlClient::new(
  media_button_intent : @JniRuntime.JObject,
) -> RemoteControlClient {
  let made = m_remote_control_client__new.invoke_new_obj(
    media_button_intent.as_jobject(),
  )
  match made {
    Some(obj) => RemoteControlClient::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      RemoteControlClient::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_remote_control_client__new_looper : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/RemoteControlClient", b"<init>", b"(Landroid/app/PendingIntent;Landroid/os/Looper;)V",
  false,
)

///|
/// Class constructor for a remote control client whose internal event handling happens on a user-provided Looper.
/// Docs: <https://developer.android.com/reference/android/media/RemoteControlClient#RemoteControlClient(android.app.PendingIntent,%20android.os.Looper)>
pub fn[T : @AndroidOs.IsLooper] RemoteControlClient::new_looper(
  media_button_intent : @JniRuntime.JObject,
  looper : T,
) -> RemoteControlClient {
  let args = m_remote_control_client__new_looper.borrow_args(2)
  let held0 = media_button_intent.as_jobject()
  args.set_obj(0, held0)
  let held1 = looper.as_looper().as_jobject()
  args.set_obj(1, held1)
  let made = m_remote_control_client__new_looper.invoke_new(args)
  m_remote_control_client__new_looper.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => RemoteControlClient::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      RemoteControlClient::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_remote_control_client__set_metadata_update_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/RemoteControlClient", b"setMetadataUpdateListener", b"(Landroid/media/RemoteControlClient$OnMetadataUpdateListener;)V",
  false,
)

///|
/// Sets the listener to be called whenever the metadata is updated.
/// Docs: <https://developer.android.com/reference/android/media/RemoteControlClient#setMetadataUpdateListener(android.media.RemoteControlClient.OnMetadataUpdateListener)>
pub fn[T : IsRemoteControlClient_OnMetadataUpdateListener] RemoteControlClient::set_metadata_update_listener(
  self : RemoteControlClient,
  l : T,
) -> Unit {
  m_remote_control_client__set_metadata_update_listener.invoke_void_obj(
    self.0,
    l.as_remote_control_client_on_metadata_update_listener().as_jobject(),
  )
}

///|
let m_remote_control_client__set_on_get_playback_position_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/RemoteControlClient", b"setOnGetPlaybackPositionListener", b"(Landroid/media/RemoteControlClient$OnGetPlaybackPositionListener;)V",
  false,
)

///|
/// Sets the listener to be called whenever the media current playback position is needed.
/// Docs: <https://developer.android.com/reference/android/media/RemoteControlClient#setOnGetPlaybackPositionListener(android.media.RemoteControlClient.OnGetPlaybackPositionListener)>
pub fn[T : IsRemoteControlClient_OnGetPlaybackPositionListener] RemoteControlClient::set_on_get_playback_position_listener(
  self : RemoteControlClient,
  l : T,
) -> Unit {
  m_remote_control_client__set_on_get_playback_position_listener.invoke_void_obj(
    self.0,
    l.as_remote_control_client_on_get_playback_position_listener().as_jobject(),
  )
}

///|
let m_remote_control_client__set_playback_position_update_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/RemoteControlClient", b"setPlaybackPositionUpdateListener", b"(Landroid/media/RemoteControlClient$OnPlaybackPositionUpdateListener;)V",
  false,
)

///|
/// Sets the listener to be called whenever the media playback position is requested to be updated.
/// Docs: <https://developer.android.com/reference/android/media/RemoteControlClient#setPlaybackPositionUpdateListener(android.media.RemoteControlClient.OnPlaybackPositionUpdateListener)>
pub fn[T : IsRemoteControlClient_OnPlaybackPositionUpdateListener] RemoteControlClient::set_playback_position_update_listener(
  self : RemoteControlClient,
  l : T,
) -> Unit {
  m_remote_control_client__set_playback_position_update_listener.invoke_void_obj(
    self.0,
    l
    .as_remote_control_client_on_playback_position_update_listener()
    .as_jobject(),
  )
}

///|
let m_remote_control_client__set_playback_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/RemoteControlClient", b"setPlaybackState", b"(I)V", false,
)

///|
/// Sets the current playback state.
/// Docs: <https://developer.android.com/reference/android/media/RemoteControlClient#setPlaybackState(int)>
pub fn RemoteControlClient::set_playback_state(
  self : RemoteControlClient,
  state : Int32,
) -> Unit {
  m_remote_control_client__set_playback_state.invoke_void_i32(self.0, state)
}

///|
let m_remote_control_client__set_playback_state_long_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/RemoteControlClient", b"setPlaybackState", b"(IJF)V", false,
)

///|
/// Sets the current playback state and the matching media position for the current playback speed.
/// Docs: <https://developer.android.com/reference/android/media/RemoteControlClient#setPlaybackState(int,%20long,%20float)>
pub fn RemoteControlClient::set_playback_state_long_float(
  self : RemoteControlClient,
  state : Int32,
  time_in_ms : Int64,
  playback_speed : Float,
) -> Unit {
  let args = m_remote_control_client__set_playback_state_long_float.borrow_args(
    3,
  )
  args.set_i32(0, state)
  args.set_i64(1, time_in_ms)
  args.set_f32(2, playback_speed)
  m_remote_control_client__set_playback_state_long_float.invoke_void(
    self.0,
    args,
  )
  m_remote_control_client__set_playback_state_long_float.release_args()
}

///|
let m_remote_control_client__set_transport_control_flags : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/RemoteControlClient", b"setTransportControlFlags", b"(I)V", false,
)

///|
/// Sets the flags for the media transport control buttons that this client supports.
/// Docs: <https://developer.android.com/reference/android/media/RemoteControlClient#setTransportControlFlags(int)>
pub fn RemoteControlClient::set_transport_control_flags(
  self : RemoteControlClient,
  transport_control_flags : Int32,
) -> Unit {
  m_remote_control_client__set_transport_control_flags.invoke_void_i32(
    self.0,
    transport_control_flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] RemoteControlClient::cast(
  obj : T,
) -> RemoteControlClient? {
  @JniRuntime.cast(obj.as_jobject())
}
