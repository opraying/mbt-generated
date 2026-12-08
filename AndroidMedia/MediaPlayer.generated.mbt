///|
/// MediaPlayer class can be used to control playback of audio/video files and streams.
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer>
/// java: android.media.MediaPlayer
pub struct MediaPlayer(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MediaPlayer with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MediaPlayer with fn from_jobject(obj) {
  MediaPlayer(obj)
}

///|
pub impl @JniRuntime.JavaObject for MediaPlayer with fn static_class_name() {
  Some(b"android/media/MediaPlayer")
}

///|
pub impl Eq for MediaPlayer with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MediaPlayer with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MediaPlayer with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MediaPlayer with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MediaPlayer with Eq::{equal, not_equal}

///|
pub extend MediaPlayer with Hash::{hash_combine, hash}

///|
pub extend MediaPlayer with Show::{output, to_string}

///|
pub impl @debug.Debug for MediaPlayer with fn to_repr(self) {
  @debug.Repr::opaque_("MediaPlayer", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend MediaPlayer with @debug.Debug::{to_repr}

///|
pub(open) trait IsMediaPlayer {
  fn as_media_player(Self) -> MediaPlayer
}

///|
pub impl IsMediaPlayer for MediaPlayer with fn as_media_player(self) {
  self
}

///|
pub extend MediaPlayer with IsMediaPlayer::{as_media_player}

///|
pub impl IsAudioRouting for MediaPlayer with fn as_audio_routing(self) {
  AudioRouting::from_jobject(self.0)
}

///|
pub extend MediaPlayer with IsAudioRouting::{as_audio_routing}

///|
pub impl IsVolumeAutomation for MediaPlayer with fn as_volume_automation(self) {
  VolumeAutomation::from_jobject(self.0)
}

///|
pub extend MediaPlayer with IsVolumeAutomation::{as_volume_automation}

///|
pub impl @JavaLang.IsObject for MediaPlayer with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MediaPlayer with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer#MEDIA_ERROR_IO>
pub const MediaPlayer_MEDIA_ERROR_IO : Int32 = -1004

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer#MEDIA_ERROR_MALFORMED>
pub const MediaPlayer_MEDIA_ERROR_MALFORMED : Int32 = -1007

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer#MEDIA_ERROR_NOT_VALID_FOR_PROGRESSIVE_PLAYBACK>
pub const MediaPlayer_MEDIA_ERROR_NOT_VALID_FOR_PROGRESSIVE_PLAYBACK : Int32 = 200

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer#MEDIA_ERROR_SERVER_DIED>
pub const MediaPlayer_MEDIA_ERROR_SERVER_DIED : Int32 = 100

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer#MEDIA_ERROR_TIMED_OUT>
pub const MediaPlayer_MEDIA_ERROR_TIMED_OUT : Int32 = -110

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer#MEDIA_ERROR_UNKNOWN>
pub const MediaPlayer_MEDIA_ERROR_UNKNOWN : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer#MEDIA_ERROR_UNSUPPORTED>
pub const MediaPlayer_MEDIA_ERROR_UNSUPPORTED : Int32 = -1010

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer#MEDIA_INFO_AUDIO_NOT_PLAYING>
pub const MediaPlayer_MEDIA_INFO_AUDIO_NOT_PLAYING : Int32 = 804

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer#MEDIA_INFO_BAD_INTERLEAVING>
pub const MediaPlayer_MEDIA_INFO_BAD_INTERLEAVING : Int32 = 800

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer#MEDIA_INFO_BUFFERING_END>
pub const MediaPlayer_MEDIA_INFO_BUFFERING_END : Int32 = 702

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer#MEDIA_INFO_BUFFERING_START>
pub const MediaPlayer_MEDIA_INFO_BUFFERING_START : Int32 = 701

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer#MEDIA_INFO_METADATA_UPDATE>
pub const MediaPlayer_MEDIA_INFO_METADATA_UPDATE : Int32 = 802

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer#MEDIA_INFO_NOT_SEEKABLE>
pub const MediaPlayer_MEDIA_INFO_NOT_SEEKABLE : Int32 = 801

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer#MEDIA_INFO_STARTED_AS_NEXT>
pub const MediaPlayer_MEDIA_INFO_STARTED_AS_NEXT : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer#MEDIA_INFO_SUBTITLE_TIMED_OUT>
pub const MediaPlayer_MEDIA_INFO_SUBTITLE_TIMED_OUT : Int32 = 902

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer#MEDIA_INFO_UNKNOWN>
pub const MediaPlayer_MEDIA_INFO_UNKNOWN : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer#MEDIA_INFO_UNSUPPORTED_SUBTITLE>
pub const MediaPlayer_MEDIA_INFO_UNSUPPORTED_SUBTITLE : Int32 = 901

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer#MEDIA_INFO_VIDEO_NOT_PLAYING>
pub const MediaPlayer_MEDIA_INFO_VIDEO_NOT_PLAYING : Int32 = 805

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer#MEDIA_INFO_VIDEO_RENDERING_START>
pub const MediaPlayer_MEDIA_INFO_VIDEO_RENDERING_START : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer#MEDIA_INFO_VIDEO_TRACK_LAGGING>
pub const MediaPlayer_MEDIA_INFO_VIDEO_TRACK_LAGGING : Int32 = 700

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer#MEDIA_MIMETYPE_TEXT_SUBRIP>
pub const MediaPlayer_MEDIA_MIMETYPE_TEXT_SUBRIP : String = "application/x-subrip"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer#PREPARE_DRM_STATUS_PREPARATION_ERROR>
pub const MediaPlayer_PREPARE_DRM_STATUS_PREPARATION_ERROR : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer#PREPARE_DRM_STATUS_PROVISIONING_NETWORK_ERROR>
pub const MediaPlayer_PREPARE_DRM_STATUS_PROVISIONING_NETWORK_ERROR : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer#PREPARE_DRM_STATUS_PROVISIONING_SERVER_ERROR>
pub const MediaPlayer_PREPARE_DRM_STATUS_PROVISIONING_SERVER_ERROR : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer#PREPARE_DRM_STATUS_SUCCESS>
pub const MediaPlayer_PREPARE_DRM_STATUS_SUCCESS : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer#SEEK_CLOSEST>
pub const MediaPlayer_SEEK_CLOSEST : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer#SEEK_CLOSEST_SYNC>
pub const MediaPlayer_SEEK_CLOSEST_SYNC : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer#SEEK_NEXT_SYNC>
pub const MediaPlayer_SEEK_NEXT_SYNC : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer#SEEK_PREVIOUS_SYNC>
pub const MediaPlayer_SEEK_PREVIOUS_SYNC : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer#VIDEO_SCALING_MODE_SCALE_TO_FIT>
pub const MediaPlayer_VIDEO_SCALING_MODE_SCALE_TO_FIT : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer#VIDEO_SCALING_MODE_SCALE_TO_FIT_WITH_CROPPING>
pub const MediaPlayer_VIDEO_SCALING_MODE_SCALE_TO_FIT_WITH_CROPPING : Int32 = 2

///|
let m_media_player__add_on_routing_changed_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaPlayer", b"addOnRoutingChangedListener", b"(Landroid/media/AudioRouting$OnRoutingChangedListener;Landroid/os/Handler;)V",
  false,
)

///|
/// Adds an `AudioRouting.OnRoutingChangedListener` to receive notifications of routing changes on this MediaPlayer.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer#addOnRoutingChangedListener(android.media.AudioRouting.OnRoutingChangedListener,%20android.os.Handler)>
pub fn[T0 : IsAudioRouting_OnRoutingChangedListener, T1 : @AndroidOs.IsHandler] MediaPlayer::add_on_routing_changed_listener(
  self : MediaPlayer,
  listener : T0,
  handler : T1,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  m_media_player__add_on_routing_changed_listener.invoke_void_obj_obj(
    self.0,
    listener.as_audio_routing_on_routing_changed_listener().as_jobject(),
    handler.as_handler().as_jobject(),
  )
}

///|
pub fn MediaPlayer::add_on_routing_changed_listener_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_media_player__add_timed_text_source : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaPlayer", b"addTimedTextSource", b"(Ljava/io/FileDescriptor;Ljava/lang/String;)V",
  false,
)

///|
/// Adds an external timed text source file (FileDescriptor).
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer#addTimedTextSource(java.io.FileDescriptor,%20java.lang.String)>
pub fn[T : @JavaIo.IsFileDescriptor] MediaPlayer::add_timed_text_source(
  self : MediaPlayer,
  fd : T,
  mime_type : String,
) -> Unit {
  let args = m_media_player__add_timed_text_source.borrow_args(2)
  let held0 = fd.as_file_descriptor().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, mime_type)
  m_media_player__add_timed_text_source.invoke_void(self.0, args)
  args.drop_locals()
  m_media_player__add_timed_text_source.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_media_player__add_timed_text_source_context_uri_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaPlayer", b"addTimedTextSource", b"(Landroid/content/Context;Landroid/net/Uri;Ljava/lang/String;)V",
  false,
)

///|
/// Adds an external timed text source file (Uri).
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer#addTimedTextSource(android.content.Context,%20android.net.Uri,%20java.lang.String)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidNet.IsUri] MediaPlayer::add_timed_text_source_context_uri_string(
  self : MediaPlayer,
  context : T0,
  uri : T1,
  mime_type : String,
) -> Unit raise @JniRuntime.JniError {
  let args = m_media_player__add_timed_text_source_context_uri_string.borrow_args(
    3,
  )
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = uri.as_uri().as_jobject()
  args.set_obj(1, held1)
  args.set_string(2, mime_type)
  m_media_player__add_timed_text_source_context_uri_string.invoke_void(
    self.0,
    args,
  )
  args.drop_locals()
  m_media_player__add_timed_text_source_context_uri_string.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
}

///|
let m_media_player__add_timed_text_source_long_long_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaPlayer", b"addTimedTextSource", b"(Ljava/io/FileDescriptor;JJLjava/lang/String;)V",
  false,
)

///|
/// Adds an external timed text file (FileDescriptor).
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer#addTimedTextSource(java.io.FileDescriptor,%20long,%20long,%20java.lang.String)>
pub fn[T : @JavaIo.IsFileDescriptor] MediaPlayer::add_timed_text_source_long_long_string(
  self : MediaPlayer,
  fd : T,
  offset : Int64,
  length : Int64,
  mime : String,
) -> Unit {
  let args = m_media_player__add_timed_text_source_long_long_string.borrow_args(
    4,
  )
  let held0 = fd.as_file_descriptor().as_jobject()
  args.set_obj(0, held0)
  args.set_i64(1, offset)
  args.set_i64(2, length)
  args.set_string(3, mime)
  m_media_player__add_timed_text_source_long_long_string.invoke_void(
    self.0,
    args,
  )
  args.drop_locals()
  m_media_player__add_timed_text_source_long_long_string.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_media_player__add_timed_text_source_string_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaPlayer", b"addTimedTextSource", b"(Ljava/lang/String;Ljava/lang/String;)V",
  false,
)

///|
/// Adds an external timed text source file.
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer#addTimedTextSource(java.lang.String,%20java.lang.String)>
pub fn MediaPlayer::add_timed_text_source_string_string(
  self : MediaPlayer,
  path : String,
  mime_type : String,
) -> Unit raise @JniRuntime.JniError {
  let args = m_media_player__add_timed_text_source_string_string.borrow_args(2)
  args.set_string(0, path)
  args.set_string(1, mime_type)
  m_media_player__add_timed_text_source_string_string.invoke_void(self.0, args)
  args.drop_locals()
  m_media_player__add_timed_text_source_string_string.release_args()
  @JniRuntime.check_jni()
}

///|
let m_media_player__attach_aux_effect : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaPlayer", b"attachAuxEffect", b"(I)V", false,
)

///|
/// Attaches an auxiliary effect to the player.
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer#attachAuxEffect(int)>
pub fn MediaPlayer::attach_aux_effect(
  self : MediaPlayer,
  effect_id : Int32,
) -> Unit {
  m_media_player__attach_aux_effect.invoke_void_i32(self.0, effect_id)
}

///|
let m_media_player__audio_session_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaPlayer", b"getAudioSessionId", b"()I", false,
)

///|
/// Returns the audio session ID.
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer#getAudioSessionId()>
pub fn MediaPlayer::audio_session_id(self : MediaPlayer) -> Int32 {
  let value = m_media_player__audio_session_id.invoke_i32_0(self.0)
  value
}

///|
let m_media_player__clear_on_media_time_discontinuity_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaPlayer", b"clearOnMediaTimeDiscontinuityListener", b"()V",
  false,
)

///|
/// Clears the listener previously set with `#setOnMediaTimeDiscontinuityListener(OnMediaTimeDiscontinuityListener)` or `#setOnMediaTimeDiscontinuityListener(OnMediaTimeDiscontinuityListener, Handler)`
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer#clearOnMediaTimeDiscontinuityListener()>
pub fn MediaPlayer::clear_on_media_time_discontinuity_listener(
  self : MediaPlayer,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  m_media_player__clear_on_media_time_discontinuity_listener.invoke_void_0(
    self.0,
  )
}

///|
pub fn MediaPlayer::clear_on_media_time_discontinuity_listener_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_media_player__clear_on_subtitle_data_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaPlayer", b"clearOnSubtitleDataListener", b"()V", false,
)

///|
/// Clears the listener previously set with `#setOnSubtitleDataListener(OnSubtitleDataListener)` or `#setOnSubtitleDataListener(OnSubtitleDataListener, Handler)`.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer#clearOnSubtitleDataListener()>
pub fn MediaPlayer::clear_on_subtitle_data_listener(
  self : MediaPlayer,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  m_media_player__clear_on_subtitle_data_listener.invoke_void_0(self.0)
}

///|
pub fn MediaPlayer::clear_on_subtitle_data_listener_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_media_player__create : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaPlayer", b"create", b"(Landroid/content/Context;Landroid/net/Uri;)Landroid/media/MediaPlayer;",
  true,
)

///|
/// Convenience method to create a MediaPlayer for a given Uri.
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer#create(android.content.Context,%20android.net.Uri)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidNet.IsUri] MediaPlayer::create(
  context : T0,
  uri : T1,
) -> MediaPlayer? {
  let args = m_media_player__create.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = uri.as_uri().as_jobject()
  args.set_obj(1, held1)
  let value = m_media_player__create.invoke_static_obj(args)
  m_media_player__create.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(MediaPlayer::from_jobject(obj))
  }
}

///|
let m_media_player__create_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaPlayer", b"create", b"(Landroid/content/Context;I)Landroid/media/MediaPlayer;",
  true,
)

///|
/// Convenience method to create a MediaPlayer for a given resource id.
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer#create(android.content.Context,%20int)>
pub fn[T : @AndroidContent.IsContext] MediaPlayer::create_int(
  context : T,
  resid : Int32,
) -> MediaPlayer? {
  let args = m_media_player__create_int.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, resid)
  let value = m_media_player__create_int.invoke_static_obj(args)
  m_media_player__create_int.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(MediaPlayer::from_jobject(obj))
  }
}

///|
let m_media_player__create_int_audio_attributes_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaPlayer", b"create", b"(Landroid/content/Context;ILandroid/media/AudioAttributes;I)Landroid/media/MediaPlayer;",
  true,
)

///|
/// Same factory method as `#create(Context, int)` but that lets you specify the audio attributes and session ID to be used by the new MediaPlayer instance.
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer#create(android.content.Context,%20int,%20android.media.AudioAttributes,%20int)>
pub fn[T0 : @AndroidContent.IsContext, T2 : IsAudioAttributes] MediaPlayer::create_int_audio_attributes_int(
  context : T0,
  resid : Int32,
  audio_attributes : T2,
  audio_session_id : Int32,
) -> MediaPlayer? {
  let args = m_media_player__create_int_audio_attributes_int.borrow_args(4)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, resid)
  let held2 = audio_attributes.as_audio_attributes().as_jobject()
  args.set_obj(2, held2)
  args.set_i32(3, audio_session_id)
  let value = m_media_player__create_int_audio_attributes_int.invoke_static_obj(
    args,
  )
  m_media_player__create_int_audio_attributes_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(MediaPlayer::from_jobject(obj))
  }
}

///|
let m_media_player__create_surface_holder : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaPlayer", b"create", b"(Landroid/content/Context;Landroid/net/Uri;Landroid/view/SurfaceHolder;)Landroid/media/MediaPlayer;",
  true,
)

///|
/// Convenience method to create a MediaPlayer for a given Uri.
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer#create(android.content.Context,%20android.net.Uri,%20android.view.SurfaceHolder)>
pub fn[
  T0 : @AndroidContent.IsContext,
  T1 : @AndroidNet.IsUri,
  T2 : @AndroidView.IsSurfaceHolder,
] MediaPlayer::create_surface_holder(
  context : T0,
  uri : T1,
  holder : T2,
) -> MediaPlayer? {
  let args = m_media_player__create_surface_holder.borrow_args(3)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = uri.as_uri().as_jobject()
  args.set_obj(1, held1)
  let held2 = holder.as_surface_holder().as_jobject()
  args.set_obj(2, held2)
  let value = m_media_player__create_surface_holder.invoke_static_obj(args)
  m_media_player__create_surface_holder.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(MediaPlayer::from_jobject(obj))
  }
}

///|
let m_media_player__create_surface_holder_audio_attributes_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaPlayer", b"create", b"(Landroid/content/Context;Landroid/net/Uri;Landroid/view/SurfaceHolder;Landroid/media/AudioAttributes;I)Landroid/media/MediaPlayer;",
  true,
)

///|
/// Same factory method as `#create(Context, Uri, SurfaceHolder)` but that lets you specify the audio attributes and session ID to be used by the new MediaPlayer instance.
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer#create(android.content.Context,%20android.net.Uri,%20android.view.SurfaceHolder,%20android.media.AudioAttributes,%20int)>
pub fn[
  T0 : @AndroidContent.IsContext,
  T1 : @AndroidNet.IsUri,
  T2 : @AndroidView.IsSurfaceHolder,
  T3 : IsAudioAttributes,
] MediaPlayer::create_surface_holder_audio_attributes_int(
  context : T0,
  uri : T1,
  holder : T2,
  audio_attributes : T3,
  audio_session_id : Int32,
) -> MediaPlayer? {
  let args = m_media_player__create_surface_holder_audio_attributes_int.borrow_args(
    5,
  )
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = uri.as_uri().as_jobject()
  args.set_obj(1, held1)
  let held2 = holder.as_surface_holder().as_jobject()
  args.set_obj(2, held2)
  let held3 = audio_attributes.as_audio_attributes().as_jobject()
  args.set_obj(3, held3)
  args.set_i32(4, audio_session_id)
  let value = m_media_player__create_surface_holder_audio_attributes_int.invoke_static_obj(
    args,
  )
  m_media_player__create_surface_holder_audio_attributes_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  match value {
    None => None
    Some(obj) => Some(MediaPlayer::from_jobject(obj))
  }
}

///|
let m_media_player__create_volume_shaper : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaPlayer", b"createVolumeShaper", b"(Landroid/media/VolumeShaper$Configuration;)Landroid/media/VolumeShaper;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer#createVolumeShaper(android.media.VolumeShaper.Configuration)>
pub fn[T : IsVolumeShaper_Configuration] MediaPlayer::create_volume_shaper(
  self : MediaPlayer,
  configuration : T,
) -> VolumeShaper {
  let value = m_media_player__create_volume_shaper.invoke_obj_obj(
    self.0,
    configuration.as_volume_shaper_configuration().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      VolumeShaper::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => VolumeShaper::from_jobject(obj)
  }
}

///|
let m_media_player__current_position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaPlayer", b"getCurrentPosition", b"()I", false,
)

///|
/// Gets the current playback position.
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer#getCurrentPosition()>
pub fn MediaPlayer::current_position(self : MediaPlayer) -> Int32 {
  let value = m_media_player__current_position.invoke_i32_0(self.0)
  value
}

///|
let m_media_player__deselect_track : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaPlayer", b"deselectTrack", b"(I)V", false,
)

///|
/// Deselect a track.
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer#deselectTrack(int)>
pub fn MediaPlayer::deselect_track(self : MediaPlayer, index : Int32) -> Unit {
  m_media_player__deselect_track.invoke_void_i32(self.0, index)
}

///|
let m_media_player__drm_info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaPlayer", b"getDrmInfo", b"()Landroid/media/MediaPlayer$DrmInfo;",
  false,
)

///|
/// Retrieves the DRM Info associated with the current source
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer#getDrmInfo()>
pub fn MediaPlayer::drm_info(self : MediaPlayer) -> MediaPlayer_DrmInfo? {
  let value = m_media_player__drm_info.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(MediaPlayer_DrmInfo::from_jobject(obj))
  }
}

///|
let m_media_player__duration : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaPlayer", b"getDuration", b"()I", false,
)

///|
/// Gets the duration of the file.
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer#getDuration()>
pub fn MediaPlayer::duration(self : MediaPlayer) -> Int32 {
  let value = m_media_player__duration.invoke_i32_0(self.0)
  value
}

///|
let m_media_player__finalize : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaPlayer", b"finalize", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer#finalize()>
pub fn MediaPlayer::finalize(self : MediaPlayer) -> Unit {
  m_media_player__finalize.invoke_void_0(self.0)
}

///|
let m_media_player__get_drm_property_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaPlayer", b"getDrmPropertyString", b"(Ljava/lang/String;)Ljava/lang/String;",
  false,
)

///|
/// Read a DRM engine plugin String property value, given the property name string.
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer#getDrmPropertyString(java.lang.String)>
pub fn MediaPlayer::get_drm_property_string(
  self : MediaPlayer,
  property_name : String,
) -> String raise @JniRuntime.JniError {
  let args = m_media_player__get_drm_property_string.borrow_args(1)
  args.set_string(0, property_name)
  let value = m_media_player__get_drm_property_string.invoke_string(
    self.0,
    args,
  )
  args.drop_locals()
  m_media_player__get_drm_property_string.release_args()
  @JniRuntime.check_jni()
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_media_player__get_key_request : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaPlayer", b"getKeyRequest", b"([B[BLjava/lang/String;ILjava/util/Map;)Landroid/media/MediaDrm$KeyRequest;",
  false,
)

///|
/// A key request/response exchange occurs between the app and a license server to obtain or release keys used to decrypt encrypted content.
/// signature: ([B[BLjava/lang/String;ILjava/util/Map<Ljava/lang/String;Ljava/lang/String;>;)Landroid/media/MediaDrm$KeyRequest;
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer#getKeyRequest(byte[],%20byte[],%20java.lang.String,%20int,%20java.util.Map)>
pub fn[T : @JavaUtil.IsMap] MediaPlayer::get_key_request(
  self : MediaPlayer,
  key_set_id : @JniRuntime.JByteArray?,
  init_data : @JniRuntime.JByteArray?,
  mime_type : String?,
  key_type : Int32,
  optional_parameters : T?,
) -> MediaDrm_KeyRequest raise @JniRuntime.JniError {
  let args = m_media_player__get_key_request.borrow_args(5)
  let held0 = match key_set_id {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(0, held0)
  let held1 = match init_data {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(1, held1)
  args.set_string_opt(2, mime_type)
  args.set_i32(3, key_type)
  let held4 = match optional_parameters {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_map().as_jobject()
  }
  args.set_obj(4, held4)
  let value = m_media_player__get_key_request.invoke_obj(self.0, args)
  args.drop_locals()
  m_media_player__get_key_request.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held4)
  @JniRuntime.check_jni()
  match value {
    None => {
      @JniRuntime.abort_null()
      MediaDrm_KeyRequest::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => MediaDrm_KeyRequest::from_jobject(obj)
  }
}

///|
let m_media_player__get_selected_track : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaPlayer", b"getSelectedTrack", b"(I)I", false,
)

///|
/// Returns the index of the audio, video, or subtitle track currently selected for playback, The return value is an index into the array returned by `#getTrackInfo()`, and can be used
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer#getSelectedTrack(int)>
pub fn MediaPlayer::get_selected_track(
  self : MediaPlayer,
  track_type : Int32,
) -> Int32 {
  let value = m_media_player__get_selected_track.invoke_i32_i32(
    self.0,
    track_type,
  )
  value
}

///|
let m_media_player__is_looping : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaPlayer", b"isLooping", b"()Z", false,
)

///|
/// Checks whether the MediaPlayer is looping or non-looping.
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer#isLooping()>
pub fn MediaPlayer::is_looping(self : MediaPlayer) -> Bool {
  let value = m_media_player__is_looping.invoke_bool_0(self.0)
  value
}

///|
let m_media_player__is_playing : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaPlayer", b"isPlaying", b"()Z", false,
)

///|
/// Checks whether the MediaPlayer is playing.
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer#isPlaying()>
pub fn MediaPlayer::is_playing(self : MediaPlayer) -> Bool {
  let value = m_media_player__is_playing.invoke_bool_0(self.0)
  value
}

///|
let m_media_player__metrics : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaPlayer", b"getMetrics", b"()Landroid/os/PersistableBundle;",
  false,
)

///|
/// Return Metrics data about the current player.
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer#getMetrics()>
pub fn MediaPlayer::metrics(
  self : MediaPlayer,
) -> @AndroidOs.PersistableBundle? {
  let value = m_media_player__metrics.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidOs.PersistableBundle::from_jobject(obj))
  }
}

///|
let m_media_player__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaPlayer", b"<init>", b"()V", false,
)

///|
/// Default constructor.
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer#MediaPlayer()>
pub fn MediaPlayer::new() -> MediaPlayer {
  let made = m_media_player__new.invoke_new_0()
  match made {
    Some(obj) => MediaPlayer::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      MediaPlayer::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_media_player__new_context : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaPlayer", b"<init>", b"(Landroid/content/Context;)V", false,
)

///|
/// Default constructor with context.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer#MediaPlayer(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] MediaPlayer::new_context(
  context : T,
) -> MediaPlayer raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let made = m_media_player__new_context.invoke_new_obj(
    context.as_context().as_jobject(),
  )
  match made {
    Some(obj) => MediaPlayer::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      MediaPlayer::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn MediaPlayer::new_context_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_media_player__pause : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaPlayer", b"pause", b"()V", false,
)

///|
/// Pauses playback. Call start() to resume.
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer#pause()>
pub fn MediaPlayer::pause(self : MediaPlayer) -> Unit {
  m_media_player__pause.invoke_void_0(self.0)
}

///|
let m_media_player__playback_params : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaPlayer", b"getPlaybackParams", b"()Landroid/media/PlaybackParams;",
  false,
)

///|
/// Gets the playback params, containing the current playback rate.
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer#getPlaybackParams()>
pub fn MediaPlayer::playback_params(self : MediaPlayer) -> PlaybackParams {
  let value = m_media_player__playback_params.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      PlaybackParams::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => PlaybackParams::from_jobject(obj)
  }
}

///|
let m_media_player__preferred_device : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaPlayer", b"getPreferredDevice", b"()Landroid/media/AudioDeviceInfo;",
  false,
)

///|
/// Returns the selected output specified by `#setPreferredDevice`.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer#getPreferredDevice()>
pub fn MediaPlayer::preferred_device(
  self : MediaPlayer,
) -> AudioDeviceInfo? raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_media_player__preferred_device.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(AudioDeviceInfo::from_jobject(obj))
  }
}

///|
pub fn MediaPlayer::preferred_device_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_media_player__prepare : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaPlayer", b"prepare", b"()V", false,
)

///|
/// Prepares the player for playback, synchronously.
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer#prepare()>
pub fn MediaPlayer::prepare(
  self : MediaPlayer,
) -> Unit raise @JniRuntime.JniError {
  m_media_player__prepare.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_media_player__prepare_async : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaPlayer", b"prepareAsync", b"()V", false,
)

///|
/// Prepares the player for playback, asynchronously.
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer#prepareAsync()>
pub fn MediaPlayer::prepare_async(self : MediaPlayer) -> Unit {
  m_media_player__prepare_async.invoke_void_0(self.0)
}

///|
let m_media_player__prepare_drm : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaPlayer", b"prepareDrm", b"(Ljava/util/UUID;)V", false,
)

///|
/// Prepares the DRM for the current source
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer#prepareDrm(java.util.UUID)>
pub fn[T : @JavaUtil.IsUUID] MediaPlayer::prepare_drm(
  self : MediaPlayer,
  uuid : T,
) -> Unit raise @JniRuntime.JniError {
  m_media_player__prepare_drm.invoke_void_obj(
    self.0,
    uuid.as_uuid().as_jobject(),
  )
  @JniRuntime.check_jni()
}

///|
let m_media_player__provide_key_response : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaPlayer", b"provideKeyResponse", b"([B[B)[B", false,
)

///|
/// A key response is received from the license server by the app, then it is provided to the DRM engine plugin using provideKeyResponse.
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer#provideKeyResponse(byte[],%20byte[])>
pub fn MediaPlayer::provide_key_response(
  self : MediaPlayer,
  key_set_id : @JniRuntime.JByteArray?,
  response : @JniRuntime.JByteArray,
) -> @JniRuntime.JByteArray? raise @JniRuntime.JniError {
  let held0 = match key_set_id {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  let value = m_media_player__provide_key_response.invoke_obj_obj_obj(
    self.0,
    held0,
    response.as_jobject(),
  )
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
  }
}

///|
let m_media_player__release : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaPlayer", b"release", b"()V", false,
)

///|
/// Releases resources associated with this MediaPlayer object.
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer#release()>
pub fn MediaPlayer::release(self : MediaPlayer) -> Unit {
  m_media_player__release.invoke_void_0(self.0)
}

///|
let m_media_player__release_drm : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaPlayer", b"releaseDrm", b"()V", false,
)

///|
/// Releases the DRM session
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer#releaseDrm()>
pub fn MediaPlayer::release_drm(
  self : MediaPlayer,
) -> Unit raise @JniRuntime.JniError {
  m_media_player__release_drm.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_media_player__remove_on_routing_changed_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaPlayer", b"removeOnRoutingChangedListener", b"(Landroid/media/AudioRouting$OnRoutingChangedListener;)V",
  false,
)

///|
/// Removes an `AudioRouting.OnRoutingChangedListener` which has been previously added to receive rerouting notifications.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer#removeOnRoutingChangedListener(android.media.AudioRouting.OnRoutingChangedListener)>
pub fn[T : IsAudioRouting_OnRoutingChangedListener] MediaPlayer::remove_on_routing_changed_listener(
  self : MediaPlayer,
  listener : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  m_media_player__remove_on_routing_changed_listener.invoke_void_obj(
    self.0,
    listener.as_audio_routing_on_routing_changed_listener().as_jobject(),
  )
}

///|
pub fn MediaPlayer::remove_on_routing_changed_listener_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_media_player__reset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaPlayer", b"reset", b"()V", false,
)

///|
/// Resets the MediaPlayer to its uninitialized state.
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer#reset()>
pub fn MediaPlayer::reset(self : MediaPlayer) -> Unit {
  m_media_player__reset.invoke_void_0(self.0)
}

///|
let m_media_player__restore_keys : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaPlayer", b"restoreKeys", b"([B)V", false,
)

///|
/// Restore persisted offline keys into a new session.
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer#restoreKeys(byte[])>
pub fn MediaPlayer::restore_keys(
  self : MediaPlayer,
  key_set_id : @JniRuntime.JByteArray,
) -> Unit raise @JniRuntime.JniError {
  m_media_player__restore_keys.invoke_void_obj(self.0, key_set_id.as_jobject())
  @JniRuntime.check_jni()
}

///|
let m_media_player__routed_device : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaPlayer", b"getRoutedDevice", b"()Landroid/media/AudioDeviceInfo;",
  false,
)

///|
/// Returns an `AudioDeviceInfo` identifying the current routing of this MediaPlayer Note: The query is only valid if the MediaPlayer is currently playing.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer#getRoutedDevice()>
pub fn MediaPlayer::routed_device(
  self : MediaPlayer,
) -> AudioDeviceInfo? raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_media_player__routed_device.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(AudioDeviceInfo::from_jobject(obj))
  }
}

///|
pub fn MediaPlayer::routed_device_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_media_player__seek_to : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaPlayer", b"seekTo", b"(I)V", false,
)

///|
/// Seeks to specified time position.
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer#seekTo(int)>
pub fn MediaPlayer::seek_to(self : MediaPlayer, msec : Int32) -> Unit {
  m_media_player__seek_to.invoke_void_i32(self.0, msec)
}

///|
let m_media_player__seek_to_long_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaPlayer", b"seekTo", b"(JI)V", false,
)

///|
/// Moves the media to specified time position by considering the given mode.
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer#seekTo(long,%20int)>
pub fn MediaPlayer::seek_to_long_int(
  self : MediaPlayer,
  msec : Int64,
  mode : Int32,
) -> Unit {
  let args = m_media_player__seek_to_long_int.borrow_args(2)
  args.set_i64(0, msec)
  args.set_i32(1, mode)
  m_media_player__seek_to_long_int.invoke_void(self.0, args)
  m_media_player__seek_to_long_int.release_args()
}

///|
let m_media_player__select_track : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaPlayer", b"selectTrack", b"(I)V", false,
)

///|
/// Selects a track.
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer#selectTrack(int)>
pub fn MediaPlayer::select_track(self : MediaPlayer, index : Int32) -> Unit {
  m_media_player__select_track.invoke_void_i32(self.0, index)
}

///|
let m_media_player__set_audio_attributes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaPlayer", b"setAudioAttributes", b"(Landroid/media/AudioAttributes;)V",
  false,
)

///|
/// Sets the audio attributes for this MediaPlayer.
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer#setAudioAttributes(android.media.AudioAttributes)>
pub fn[T : IsAudioAttributes] MediaPlayer::set_audio_attributes(
  self : MediaPlayer,
  attributes : T,
) -> Unit {
  m_media_player__set_audio_attributes.invoke_void_obj(
    self.0,
    attributes.as_audio_attributes().as_jobject(),
  )
}

///|
let m_media_player__set_audio_session_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaPlayer", b"setAudioSessionId", b"(I)V", false,
)

///|
/// Sets the audio session ID.
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer#setAudioSessionId(int)>
pub fn MediaPlayer::set_audio_session_id(
  self : MediaPlayer,
  session_id : Int32,
) -> Unit {
  m_media_player__set_audio_session_id.invoke_void_i32(self.0, session_id)
}

///|
let m_media_player__set_audio_stream_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaPlayer", b"setAudioStreamType", b"(I)V", false,
)

///|
/// Sets the audio stream type for this MediaPlayer.
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer#setAudioStreamType(int)>
pub fn MediaPlayer::set_audio_stream_type(
  self : MediaPlayer,
  streamtype : Int32,
) -> Unit {
  m_media_player__set_audio_stream_type.invoke_void_i32(self.0, streamtype)
}

///|
let m_media_player__set_aux_effect_send_level : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaPlayer", b"setAuxEffectSendLevel", b"(F)V", false,
)

///|
/// Sets the send level of the player to the attached auxiliary effect.
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer#setAuxEffectSendLevel(float)>
pub fn MediaPlayer::set_aux_effect_send_level(
  self : MediaPlayer,
  level : Float,
) -> Unit {
  m_media_player__set_aux_effect_send_level.invoke_void_f32(self.0, level)
}

///|
let m_media_player__set_data_source : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaPlayer", b"setDataSource", b"(Ljava/io/FileDescriptor;)V",
  false,
)

///|
/// Sets the data source (FileDescriptor) to use.
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer#setDataSource(java.io.FileDescriptor)>
pub fn[T : @JavaIo.IsFileDescriptor] MediaPlayer::set_data_source(
  self : MediaPlayer,
  fd : T,
) -> Unit raise @JniRuntime.JniError {
  m_media_player__set_data_source.invoke_void_obj(
    self.0,
    fd.as_file_descriptor().as_jobject(),
  )
  @JniRuntime.check_jni()
}

///|
let m_media_player__set_data_source_asset_file_descriptor : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaPlayer", b"setDataSource", b"(Landroid/content/res/AssetFileDescriptor;)V",
  false,
)

///|
/// Sets the data source (AssetFileDescriptor) to use.
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer#setDataSource(android.content.res.AssetFileDescriptor)>
pub fn[T : @AndroidContentRes.IsAssetFileDescriptor] MediaPlayer::set_data_source_asset_file_descriptor(
  self : MediaPlayer,
  afd : T,
) -> Unit raise @JniRuntime.JniError {
  m_media_player__set_data_source_asset_file_descriptor.invoke_void_obj(
    self.0,
    afd.as_asset_file_descriptor().as_jobject(),
  )
  @JniRuntime.check_jni()
}

///|
let m_media_player__set_data_source_context_uri : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaPlayer", b"setDataSource", b"(Landroid/content/Context;Landroid/net/Uri;)V",
  false,
)

///|
/// Sets the data source as a content Uri.
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer#setDataSource(android.content.Context,%20android.net.Uri)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidNet.IsUri] MediaPlayer::set_data_source_context_uri(
  self : MediaPlayer,
  context : T0,
  uri : T1,
) -> Unit raise @JniRuntime.JniError {
  m_media_player__set_data_source_context_uri.invoke_void_obj_obj(
    self.0,
    context.as_context().as_jobject(),
    uri.as_uri().as_jobject(),
  )
  @JniRuntime.check_jni()
}

///|
let m_media_player__set_data_source_context_uri_map : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaPlayer", b"setDataSource", b"(Landroid/content/Context;Landroid/net/Uri;Ljava/util/Map;)V",
  false,
)

///|
/// Sets the data source as a content Uri.
/// signature: (Landroid/content/Context;Landroid/net/Uri;Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;)V
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer#setDataSource(android.content.Context,%20android.net.Uri,%20java.util.Map)>
pub fn[
  T0 : @AndroidContent.IsContext,
  T1 : @AndroidNet.IsUri,
  T2 : @JavaUtil.IsMap,
] MediaPlayer::set_data_source_context_uri_map(
  self : MediaPlayer,
  context : T0,
  uri : T1,
  headers : T2?,
) -> Unit raise @JniRuntime.JniError {
  let args = m_media_player__set_data_source_context_uri_map.borrow_args(3)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = uri.as_uri().as_jobject()
  args.set_obj(1, held1)
  let held2 = match headers {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_map().as_jobject()
  }
  args.set_obj(2, held2)
  m_media_player__set_data_source_context_uri_map.invoke_void(self.0, args)
  m_media_player__set_data_source_context_uri_map.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.check_jni()
}

///|
let m_media_player__set_data_source_context_uri_map_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaPlayer", b"setDataSource", b"(Landroid/content/Context;Landroid/net/Uri;Ljava/util/Map;Ljava/util/List;)V",
  false,
)

///|
/// Sets the data source as a content Uri.
/// signature: (Landroid/content/Context;Landroid/net/Uri;Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;Ljava/util/List<Ljava/net/HttpCookie;>;)V
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer#setDataSource(android.content.Context,%20android.net.Uri,%20java.util.Map,%20java.util.List)>
pub fn[
  T0 : @AndroidContent.IsContext,
  T1 : @AndroidNet.IsUri,
  T2 : @JavaUtil.IsMap,
  T3 : @JavaUtil.IsList,
] MediaPlayer::set_data_source_context_uri_map_list(
  self : MediaPlayer,
  context : T0,
  uri : T1,
  headers : T2?,
  cookies : T3?,
) -> Unit raise @JniRuntime.JniError {
  let args = m_media_player__set_data_source_context_uri_map_list.borrow_args(4)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = uri.as_uri().as_jobject()
  args.set_obj(1, held1)
  let held2 = match headers {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_map().as_jobject()
  }
  args.set_obj(2, held2)
  let held3 = match cookies {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_list().as_jobject()
  }
  args.set_obj(3, held3)
  m_media_player__set_data_source_context_uri_map_list.invoke_void(self.0, args)
  m_media_player__set_data_source_context_uri_map_list.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.check_jni()
}

///|
let m_media_player__set_data_source_long_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaPlayer", b"setDataSource", b"(Ljava/io/FileDescriptor;JJ)V",
  false,
)

///|
/// Sets the data source (FileDescriptor) to use.
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer#setDataSource(java.io.FileDescriptor,%20long,%20long)>
pub fn[T : @JavaIo.IsFileDescriptor] MediaPlayer::set_data_source_long_long(
  self : MediaPlayer,
  fd : T,
  offset : Int64,
  length : Int64,
) -> Unit raise @JniRuntime.JniError {
  let args = m_media_player__set_data_source_long_long.borrow_args(3)
  let held0 = fd.as_file_descriptor().as_jobject()
  args.set_obj(0, held0)
  args.set_i64(1, offset)
  args.set_i64(2, length)
  m_media_player__set_data_source_long_long.invoke_void(self.0, args)
  m_media_player__set_data_source_long_long.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.check_jni()
}

///|
let m_media_player__set_data_source_media_data_source : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaPlayer", b"setDataSource", b"(Landroid/media/MediaDataSource;)V",
  false,
)

///|
/// Sets the data source (MediaDataSource) to use.
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer#setDataSource(android.media.MediaDataSource)>
pub fn[T : IsMediaDataSource] MediaPlayer::set_data_source_media_data_source(
  self : MediaPlayer,
  data_source : T,
) -> Unit {
  m_media_player__set_data_source_media_data_source.invoke_void_obj(
    self.0,
    data_source.as_media_data_source().as_jobject(),
  )
}

///|
let m_media_player__set_data_source_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaPlayer", b"setDataSource", b"(Ljava/lang/String;)V", false,
)

///|
/// Sets the data source (file-path or http/rtsp URL) to use.
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer#setDataSource(java.lang.String)>
pub fn MediaPlayer::set_data_source_string(
  self : MediaPlayer,
  path : String,
) -> Unit raise @JniRuntime.JniError {
  let args = m_media_player__set_data_source_string.borrow_args(1)
  args.set_string(0, path)
  m_media_player__set_data_source_string.invoke_void(self.0, args)
  args.drop_locals()
  m_media_player__set_data_source_string.release_args()
  @JniRuntime.check_jni()
}

///|
let m_media_player__set_display : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaPlayer", b"setDisplay", b"(Landroid/view/SurfaceHolder;)V",
  false,
)

///|
/// Sets the `SurfaceHolder` to use for displaying the video portion of the media.
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer#setDisplay(android.view.SurfaceHolder)>
pub fn[T : @AndroidView.IsSurfaceHolder] MediaPlayer::set_display(
  self : MediaPlayer,
  sh : T,
) -> Unit {
  m_media_player__set_display.invoke_void_obj(
    self.0,
    sh.as_surface_holder().as_jobject(),
  )
}

///|
let m_media_player__set_drm_property_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaPlayer", b"setDrmPropertyString", b"(Ljava/lang/String;Ljava/lang/String;)V",
  false,
)

///|
/// Set a DRM engine plugin String property value.
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer#setDrmPropertyString(java.lang.String,%20java.lang.String)>
pub fn MediaPlayer::set_drm_property_string(
  self : MediaPlayer,
  property_name : String,
  value : String,
) -> Unit raise @JniRuntime.JniError {
  let args = m_media_player__set_drm_property_string.borrow_args(2)
  args.set_string(0, property_name)
  args.set_string(1, value)
  m_media_player__set_drm_property_string.invoke_void(self.0, args)
  args.drop_locals()
  m_media_player__set_drm_property_string.release_args()
  @JniRuntime.check_jni()
}

///|
let m_media_player__set_looping : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaPlayer", b"setLooping", b"(Z)V", false,
)

///|
/// Sets the player to be looping or non-looping.
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer#setLooping(boolean)>
pub fn MediaPlayer::set_looping(self : MediaPlayer, looping : Bool) -> Unit {
  m_media_player__set_looping.invoke_void_bool(self.0, looping)
}

///|
let m_media_player__set_next_media_player : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaPlayer", b"setNextMediaPlayer", b"(Landroid/media/MediaPlayer;)V",
  false,
)

///|
/// Set the MediaPlayer to start when this MediaPlayer finishes playback (i.e.
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer#setNextMediaPlayer(android.media.MediaPlayer)>
pub fn[T : IsMediaPlayer] MediaPlayer::set_next_media_player(
  self : MediaPlayer,
  next : T,
) -> Unit {
  m_media_player__set_next_media_player.invoke_void_obj(
    self.0,
    next.as_media_player().as_jobject(),
  )
}

///|
let m_media_player__set_on_buffering_update_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaPlayer", b"setOnBufferingUpdateListener", b"(Landroid/media/MediaPlayer$OnBufferingUpdateListener;)V",
  false,
)

///|
/// Register a callback to be invoked when the status of a network stream's buffer has changed.
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer#setOnBufferingUpdateListener(android.media.MediaPlayer.OnBufferingUpdateListener)>
pub fn[T : IsMediaPlayer_OnBufferingUpdateListener] MediaPlayer::set_on_buffering_update_listener(
  self : MediaPlayer,
  listener : T,
) -> Unit {
  m_media_player__set_on_buffering_update_listener.invoke_void_obj(
    self.0,
    listener.as_media_player_on_buffering_update_listener().as_jobject(),
  )
}

///|
let m_media_player__set_on_completion_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaPlayer", b"setOnCompletionListener", b"(Landroid/media/MediaPlayer$OnCompletionListener;)V",
  false,
)

///|
/// Register a callback to be invoked when the end of a media source has been reached during playback.
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer#setOnCompletionListener(android.media.MediaPlayer.OnCompletionListener)>
pub fn[T : IsMediaPlayer_OnCompletionListener] MediaPlayer::set_on_completion_listener(
  self : MediaPlayer,
  listener : T,
) -> Unit {
  m_media_player__set_on_completion_listener.invoke_void_obj(
    self.0,
    listener.as_media_player_on_completion_listener().as_jobject(),
  )
}

///|
let m_media_player__set_on_drm_config_helper : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaPlayer", b"setOnDrmConfigHelper", b"(Landroid/media/MediaPlayer$OnDrmConfigHelper;)V",
  false,
)

///|
/// Register a callback to be invoked for configuration of the DRM object before the session is created.
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer#setOnDrmConfigHelper(android.media.MediaPlayer.OnDrmConfigHelper)>
pub fn[T : IsMediaPlayer_OnDrmConfigHelper] MediaPlayer::set_on_drm_config_helper(
  self : MediaPlayer,
  listener : T,
) -> Unit {
  m_media_player__set_on_drm_config_helper.invoke_void_obj(
    self.0,
    listener.as_media_player_on_drm_config_helper().as_jobject(),
  )
}

///|
let m_media_player__set_on_drm_info_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaPlayer", b"setOnDrmInfoListener", b"(Landroid/media/MediaPlayer$OnDrmInfoListener;)V",
  false,
)

///|
/// Register a callback to be invoked when the DRM info is known.
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer#setOnDrmInfoListener(android.media.MediaPlayer.OnDrmInfoListener)>
pub fn[T : IsMediaPlayer_OnDrmInfoListener] MediaPlayer::set_on_drm_info_listener(
  self : MediaPlayer,
  listener : T,
) -> Unit {
  m_media_player__set_on_drm_info_listener.invoke_void_obj(
    self.0,
    listener.as_media_player_on_drm_info_listener().as_jobject(),
  )
}

///|
let m_media_player__set_on_drm_info_listener_handler : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaPlayer", b"setOnDrmInfoListener", b"(Landroid/media/MediaPlayer$OnDrmInfoListener;Landroid/os/Handler;)V",
  false,
)

///|
/// Register a callback to be invoked when the DRM info is known.
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer#setOnDrmInfoListener(android.media.MediaPlayer.OnDrmInfoListener,%20android.os.Handler)>
pub fn[T0 : IsMediaPlayer_OnDrmInfoListener, T1 : @AndroidOs.IsHandler] MediaPlayer::set_on_drm_info_listener_handler(
  self : MediaPlayer,
  listener : T0,
  handler : T1,
) -> Unit {
  m_media_player__set_on_drm_info_listener_handler.invoke_void_obj_obj(
    self.0,
    listener.as_media_player_on_drm_info_listener().as_jobject(),
    handler.as_handler().as_jobject(),
  )
}

///|
let m_media_player__set_on_drm_prepared_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaPlayer", b"setOnDrmPreparedListener", b"(Landroid/media/MediaPlayer$OnDrmPreparedListener;)V",
  false,
)

///|
/// Register a callback to be invoked when the DRM object is prepared.
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer#setOnDrmPreparedListener(android.media.MediaPlayer.OnDrmPreparedListener)>
pub fn[T : IsMediaPlayer_OnDrmPreparedListener] MediaPlayer::set_on_drm_prepared_listener(
  self : MediaPlayer,
  listener : T,
) -> Unit {
  m_media_player__set_on_drm_prepared_listener.invoke_void_obj(
    self.0,
    listener.as_media_player_on_drm_prepared_listener().as_jobject(),
  )
}

///|
let m_media_player__set_on_drm_prepared_listener_handler : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaPlayer", b"setOnDrmPreparedListener", b"(Landroid/media/MediaPlayer$OnDrmPreparedListener;Landroid/os/Handler;)V",
  false,
)

///|
/// Register a callback to be invoked when the DRM object is prepared.
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer#setOnDrmPreparedListener(android.media.MediaPlayer.OnDrmPreparedListener,%20android.os.Handler)>
pub fn[T0 : IsMediaPlayer_OnDrmPreparedListener, T1 : @AndroidOs.IsHandler] MediaPlayer::set_on_drm_prepared_listener_handler(
  self : MediaPlayer,
  listener : T0,
  handler : T1,
) -> Unit {
  m_media_player__set_on_drm_prepared_listener_handler.invoke_void_obj_obj(
    self.0,
    listener.as_media_player_on_drm_prepared_listener().as_jobject(),
    handler.as_handler().as_jobject(),
  )
}

///|
let m_media_player__set_on_error_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaPlayer", b"setOnErrorListener", b"(Landroid/media/MediaPlayer$OnErrorListener;)V",
  false,
)

///|
/// Register a callback to be invoked when an error has happened during an asynchronous operation.
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer#setOnErrorListener(android.media.MediaPlayer.OnErrorListener)>
pub fn[T : IsMediaPlayer_OnErrorListener] MediaPlayer::set_on_error_listener(
  self : MediaPlayer,
  listener : T,
) -> Unit {
  m_media_player__set_on_error_listener.invoke_void_obj(
    self.0,
    listener.as_media_player_on_error_listener().as_jobject(),
  )
}

///|
let m_media_player__set_on_info_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaPlayer", b"setOnInfoListener", b"(Landroid/media/MediaPlayer$OnInfoListener;)V",
  false,
)

///|
/// Register a callback to be invoked when an info/warning is available.
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer#setOnInfoListener(android.media.MediaPlayer.OnInfoListener)>
pub fn[T : IsMediaPlayer_OnInfoListener] MediaPlayer::set_on_info_listener(
  self : MediaPlayer,
  listener : T,
) -> Unit {
  m_media_player__set_on_info_listener.invoke_void_obj(
    self.0,
    listener.as_media_player_on_info_listener().as_jobject(),
  )
}

///|
let m_media_player__set_on_media_time_discontinuity_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaPlayer", b"setOnMediaTimeDiscontinuityListener", b"(Landroid/media/MediaPlayer$OnMediaTimeDiscontinuityListener;)V",
  false,
)

///|
/// Sets the listener to be invoked when a media time discontinuity is encountered.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer#setOnMediaTimeDiscontinuityListener(android.media.MediaPlayer.OnMediaTimeDiscontinuityListener)>
pub fn[T : IsMediaPlayer_OnMediaTimeDiscontinuityListener] MediaPlayer::set_on_media_time_discontinuity_listener(
  self : MediaPlayer,
  listener : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  m_media_player__set_on_media_time_discontinuity_listener.invoke_void_obj(
    self.0,
    listener.as_media_player_on_media_time_discontinuity_listener().as_jobject(),
  )
}

///|
pub fn MediaPlayer::set_on_media_time_discontinuity_listener_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_media_player__set_on_media_time_discontinuity_listener_handler : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaPlayer", b"setOnMediaTimeDiscontinuityListener", b"(Landroid/media/MediaPlayer$OnMediaTimeDiscontinuityListener;Landroid/os/Handler;)V",
  false,
)

///|
/// Sets the listener to be invoked when a media time discontinuity is encountered.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer#setOnMediaTimeDiscontinuityListener(android.media.MediaPlayer.OnMediaTimeDiscontinuityListener,%20android.os.Handler)>
pub fn[
  T0 : IsMediaPlayer_OnMediaTimeDiscontinuityListener,
  T1 : @AndroidOs.IsHandler,
] MediaPlayer::set_on_media_time_discontinuity_listener_handler(
  self : MediaPlayer,
  listener : T0,
  handler : T1,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  m_media_player__set_on_media_time_discontinuity_listener_handler.invoke_void_obj_obj(
    self.0,
    listener.as_media_player_on_media_time_discontinuity_listener().as_jobject(),
    handler.as_handler().as_jobject(),
  )
}

///|
pub fn MediaPlayer::set_on_media_time_discontinuity_listener_handler_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_media_player__set_on_prepared_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaPlayer", b"setOnPreparedListener", b"(Landroid/media/MediaPlayer$OnPreparedListener;)V",
  false,
)

///|
/// Register a callback to be invoked when the media source is ready for playback.
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer#setOnPreparedListener(android.media.MediaPlayer.OnPreparedListener)>
pub fn[T : IsMediaPlayer_OnPreparedListener] MediaPlayer::set_on_prepared_listener(
  self : MediaPlayer,
  listener : T,
) -> Unit {
  m_media_player__set_on_prepared_listener.invoke_void_obj(
    self.0,
    listener.as_media_player_on_prepared_listener().as_jobject(),
  )
}

///|
let m_media_player__set_on_seek_complete_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaPlayer", b"setOnSeekCompleteListener", b"(Landroid/media/MediaPlayer$OnSeekCompleteListener;)V",
  false,
)

///|
/// Register a callback to be invoked when a seek operation has been completed.
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer#setOnSeekCompleteListener(android.media.MediaPlayer.OnSeekCompleteListener)>
pub fn[T : IsMediaPlayer_OnSeekCompleteListener] MediaPlayer::set_on_seek_complete_listener(
  self : MediaPlayer,
  listener : T,
) -> Unit {
  m_media_player__set_on_seek_complete_listener.invoke_void_obj(
    self.0,
    listener.as_media_player_on_seek_complete_listener().as_jobject(),
  )
}

///|
let m_media_player__set_on_subtitle_data_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaPlayer", b"setOnSubtitleDataListener", b"(Landroid/media/MediaPlayer$OnSubtitleDataListener;)V",
  false,
)

///|
/// Sets the listener to be invoked when a subtitle track has new data available.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer#setOnSubtitleDataListener(android.media.MediaPlayer.OnSubtitleDataListener)>
pub fn[T : IsMediaPlayer_OnSubtitleDataListener] MediaPlayer::set_on_subtitle_data_listener(
  self : MediaPlayer,
  listener : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  m_media_player__set_on_subtitle_data_listener.invoke_void_obj(
    self.0,
    listener.as_media_player_on_subtitle_data_listener().as_jobject(),
  )
}

///|
pub fn MediaPlayer::set_on_subtitle_data_listener_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_media_player__set_on_subtitle_data_listener_handler : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaPlayer", b"setOnSubtitleDataListener", b"(Landroid/media/MediaPlayer$OnSubtitleDataListener;Landroid/os/Handler;)V",
  false,
)

///|
/// Sets the listener to be invoked when a subtitle track has new data available.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer#setOnSubtitleDataListener(android.media.MediaPlayer.OnSubtitleDataListener,%20android.os.Handler)>
pub fn[T0 : IsMediaPlayer_OnSubtitleDataListener, T1 : @AndroidOs.IsHandler] MediaPlayer::set_on_subtitle_data_listener_handler(
  self : MediaPlayer,
  listener : T0,
  handler : T1,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  m_media_player__set_on_subtitle_data_listener_handler.invoke_void_obj_obj(
    self.0,
    listener.as_media_player_on_subtitle_data_listener().as_jobject(),
    handler.as_handler().as_jobject(),
  )
}

///|
pub fn MediaPlayer::set_on_subtitle_data_listener_handler_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_media_player__set_on_timed_meta_data_available_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaPlayer", b"setOnTimedMetaDataAvailableListener", b"(Landroid/media/MediaPlayer$OnTimedMetaDataAvailableListener;)V",
  false,
)

///|
/// Register a callback to be invoked when a selected track has timed metadata available.
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer#setOnTimedMetaDataAvailableListener(android.media.MediaPlayer.OnTimedMetaDataAvailableListener)>
pub fn[T : IsMediaPlayer_OnTimedMetaDataAvailableListener] MediaPlayer::set_on_timed_meta_data_available_listener(
  self : MediaPlayer,
  listener : T,
) -> Unit {
  m_media_player__set_on_timed_meta_data_available_listener.invoke_void_obj(
    self.0,
    listener
    .as_media_player_on_timed_meta_data_available_listener()
    .as_jobject(),
  )
}

///|
let m_media_player__set_on_timed_text_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaPlayer", b"setOnTimedTextListener", b"(Landroid/media/MediaPlayer$OnTimedTextListener;)V",
  false,
)

///|
/// Register a callback to be invoked when a timed text is available for display.
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer#setOnTimedTextListener(android.media.MediaPlayer.OnTimedTextListener)>
pub fn[T : IsMediaPlayer_OnTimedTextListener] MediaPlayer::set_on_timed_text_listener(
  self : MediaPlayer,
  listener : T,
) -> Unit {
  m_media_player__set_on_timed_text_listener.invoke_void_obj(
    self.0,
    listener.as_media_player_on_timed_text_listener().as_jobject(),
  )
}

///|
let m_media_player__set_on_video_size_changed_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaPlayer", b"setOnVideoSizeChangedListener", b"(Landroid/media/MediaPlayer$OnVideoSizeChangedListener;)V",
  false,
)

///|
/// Register a callback to be invoked when the video size is known or updated.
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer#setOnVideoSizeChangedListener(android.media.MediaPlayer.OnVideoSizeChangedListener)>
pub fn[T : IsMediaPlayer_OnVideoSizeChangedListener] MediaPlayer::set_on_video_size_changed_listener(
  self : MediaPlayer,
  listener : T,
) -> Unit {
  m_media_player__set_on_video_size_changed_listener.invoke_void_obj(
    self.0,
    listener.as_media_player_on_video_size_changed_listener().as_jobject(),
  )
}

///|
let m_media_player__set_playback_params : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaPlayer", b"setPlaybackParams", b"(Landroid/media/PlaybackParams;)V",
  false,
)

///|
/// Sets playback rate using `PlaybackParams`.
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer#setPlaybackParams(android.media.PlaybackParams)>
pub fn[T : IsPlaybackParams] MediaPlayer::set_playback_params(
  self : MediaPlayer,
  params : T,
) -> Unit {
  m_media_player__set_playback_params.invoke_void_obj(
    self.0,
    params.as_playback_params().as_jobject(),
  )
}

///|
let m_media_player__set_preferred_device : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaPlayer", b"setPreferredDevice", b"(Landroid/media/AudioDeviceInfo;)Z",
  false,
)

///|
/// Specifies an audio device (via an `AudioDeviceInfo` object) to route the output from this MediaPlayer.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer#setPreferredDevice(android.media.AudioDeviceInfo)>
pub fn[T : IsAudioDeviceInfo] MediaPlayer::set_preferred_device(
  self : MediaPlayer,
  device_info : T,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_media_player__set_preferred_device.invoke_bool_obj(
    self.0,
    device_info.as_audio_device_info().as_jobject(),
  )
  value
}

///|
pub fn MediaPlayer::set_preferred_device_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_media_player__set_screen_on_while_playing : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaPlayer", b"setScreenOnWhilePlaying", b"(Z)V", false,
)

///|
/// Control whether we should use the attached SurfaceHolder to keep the screen on while video playback is occurring.
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer#setScreenOnWhilePlaying(boolean)>
pub fn MediaPlayer::set_screen_on_while_playing(
  self : MediaPlayer,
  screen_on : Bool,
) -> Unit {
  m_media_player__set_screen_on_while_playing.invoke_void_bool(
    self.0,
    screen_on,
  )
}

///|
let m_media_player__set_surface : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaPlayer", b"setSurface", b"(Landroid/view/Surface;)V", false,
)

///|
/// Sets the `Surface` to be used as the sink for the video portion of the media.
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer#setSurface(android.view.Surface)>
pub fn[T : @AndroidView.IsSurface] MediaPlayer::set_surface(
  self : MediaPlayer,
  surface : T,
) -> Unit {
  m_media_player__set_surface.invoke_void_obj(
    self.0,
    surface.as_surface().as_jobject(),
  )
}

///|
let m_media_player__set_sync_params : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaPlayer", b"setSyncParams", b"(Landroid/media/SyncParams;)V",
  false,
)

///|
/// Sets A/V sync mode.
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer#setSyncParams(android.media.SyncParams)>
pub fn[T : IsSyncParams] MediaPlayer::set_sync_params(
  self : MediaPlayer,
  params : T,
) -> Unit {
  m_media_player__set_sync_params.invoke_void_obj(
    self.0,
    params.as_sync_params().as_jobject(),
  )
}

///|
let m_media_player__set_video_scaling_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaPlayer", b"setVideoScalingMode", b"(I)V", false,
)

///|
/// Sets video scaling mode.
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer#setVideoScalingMode(int)>
pub fn MediaPlayer::set_video_scaling_mode(
  self : MediaPlayer,
  mode : Int32,
) -> Unit {
  m_media_player__set_video_scaling_mode.invoke_void_i32(self.0, mode)
}

///|
let m_media_player__set_volume : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaPlayer", b"setVolume", b"(FF)V", false,
)

///|
/// Sets the volume on this player.
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer#setVolume(float,%20float)>
pub fn MediaPlayer::set_volume(
  self : MediaPlayer,
  left_volume : Float,
  right_volume : Float,
) -> Unit {
  m_media_player__set_volume.invoke_void_f32_f32(
    self.0,
    left_volume,
    right_volume,
  )
}

///|
let m_media_player__set_wake_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaPlayer", b"setWakeMode", b"(Landroid/content/Context;I)V",
  false,
)

///|
/// Set the low-level power management behavior for this MediaPlayer.
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer#setWakeMode(android.content.Context,%20int)>
pub fn[T : @AndroidContent.IsContext] MediaPlayer::set_wake_mode(
  self : MediaPlayer,
  context : T,
  mode : Int32,
) -> Unit {
  m_media_player__set_wake_mode.invoke_void_obj_i32(
    self.0,
    context.as_context().as_jobject(),
    mode,
  )
}

///|
let m_media_player__start : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaPlayer", b"start", b"()V", false,
)

///|
/// Starts or resumes playback.
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer#start()>
pub fn MediaPlayer::start(self : MediaPlayer) -> Unit {
  m_media_player__start.invoke_void_0(self.0)
}

///|
let m_media_player__stop : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaPlayer", b"stop", b"()V", false,
)

///|
/// Stops playback after playback has been started or paused.
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer#stop()>
pub fn MediaPlayer::stop(self : MediaPlayer) -> Unit {
  m_media_player__stop.invoke_void_0(self.0)
}

///|
let m_media_player__sync_params : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaPlayer", b"getSyncParams", b"()Landroid/media/SyncParams;",
  false,
)

///|
/// Gets the A/V sync mode.
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer#getSyncParams()>
pub fn MediaPlayer::sync_params(self : MediaPlayer) -> SyncParams {
  let value = m_media_player__sync_params.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      SyncParams::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => SyncParams::from_jobject(obj)
  }
}

///|
let m_media_player__timestamp : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaPlayer", b"getTimestamp", b"()Landroid/media/MediaTimestamp;",
  false,
)

///|
/// Get current playback position as a `MediaTimestamp`.
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer#getTimestamp()>
pub fn MediaPlayer::timestamp(self : MediaPlayer) -> MediaTimestamp? {
  let value = m_media_player__timestamp.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(MediaTimestamp::from_jobject(obj))
  }
}

///|
let m_media_player__track_info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaPlayer", b"getTrackInfo", b"()[Landroid/media/MediaPlayer$TrackInfo;",
  false,
)

///|
/// Returns an array of track information.
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer#getTrackInfo()>
pub fn MediaPlayer::track_info(
  self : MediaPlayer,
) -> @JniRuntime.JObjectArray[MediaPlayer_TrackInfo]? {
  let value = m_media_player__track_info.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_media_player__video_height : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaPlayer", b"getVideoHeight", b"()I", false,
)

///|
/// Returns the height of the video.
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer#getVideoHeight()>
pub fn MediaPlayer::video_height(self : MediaPlayer) -> Int32 {
  let value = m_media_player__video_height.invoke_i32_0(self.0)
  value
}

///|
let m_media_player__video_width : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaPlayer", b"getVideoWidth", b"()I", false,
)

///|
/// Returns the width of the video.
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer#getVideoWidth()>
pub fn MediaPlayer::video_width(self : MediaPlayer) -> Int32 {
  let value = m_media_player__video_width.invoke_i32_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] MediaPlayer::cast(obj : T) -> MediaPlayer? {
  @JniRuntime.cast(obj.as_jobject())
}
