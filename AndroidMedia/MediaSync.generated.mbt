///|
/// MediaSync class can be used to synchronously play audio and video streams.
/// Docs: <https://developer.android.com/reference/android/media/MediaSync>
/// java: android.media.MediaSync
pub struct MediaSync(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MediaSync with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MediaSync with fn from_jobject(obj) {
  MediaSync(obj)
}

///|
pub impl @JniRuntime.JavaObject for MediaSync with fn static_class_name() {
  Some(b"android/media/MediaSync")
}

///|
pub impl Eq for MediaSync with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MediaSync with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MediaSync with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MediaSync with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MediaSync with Eq::{equal, not_equal}

///|
pub extend MediaSync with Hash::{hash_combine, hash}

///|
pub extend MediaSync with Show::{output, to_string}

///|
pub impl @debug.Debug for MediaSync with fn to_repr(self) {
  @debug.Repr::opaque_("MediaSync", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend MediaSync with @debug.Debug::{to_repr}

///|
pub(open) trait IsMediaSync {
  fn as_media_sync(Self) -> MediaSync
}

///|
pub impl IsMediaSync for MediaSync with fn as_media_sync(self) {
  self
}

///|
pub extend MediaSync with IsMediaSync::{as_media_sync}

///|
pub impl @JavaLang.IsObject for MediaSync with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MediaSync with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaSync#MEDIASYNC_ERROR_AUDIOTRACK_FAIL>
pub const MediaSync_MEDIASYNC_ERROR_AUDIOTRACK_FAIL : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaSync#MEDIASYNC_ERROR_SURFACE_FAIL>
pub const MediaSync_MEDIASYNC_ERROR_SURFACE_FAIL : Int32 = 2

///|
let m_media_sync__create_input_surface : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaSync", b"createInputSurface", b"()Landroid/view/Surface;",
  false,
)

///|
/// Requests a Surface to use as the input.
/// Docs: <https://developer.android.com/reference/android/media/MediaSync#createInputSurface()>
pub fn MediaSync::create_input_surface(
  self : MediaSync,
) -> @AndroidView.Surface {
  let value = m_media_sync__create_input_surface.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidView.Surface::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidView.Surface::from_jobject(obj)
  }
}

///|
let m_media_sync__finalize : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaSync", b"finalize", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaSync#finalize()>
pub fn MediaSync::finalize(self : MediaSync) -> Unit {
  m_media_sync__finalize.invoke_void_0(self.0)
}

///|
let m_media_sync__flush : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaSync", b"flush", b"()V", false,
)

///|
/// Flushes all buffers from the sync object.
/// Docs: <https://developer.android.com/reference/android/media/MediaSync#flush()>
pub fn MediaSync::flush(self : MediaSync) -> Unit {
  m_media_sync__flush.invoke_void_0(self.0)
}

///|
let m_media_sync__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaSync", b"<init>", b"()V", false,
)

///|
/// Class constructor. On creation, MediaSync is paused, i.e., playback rate is 0.0f.
/// Docs: <https://developer.android.com/reference/android/media/MediaSync#MediaSync()>
pub fn MediaSync::new() -> MediaSync {
  let made = m_media_sync__new.invoke_new_0()
  match made {
    Some(obj) => MediaSync::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      MediaSync::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_media_sync__playback_params : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaSync", b"getPlaybackParams", b"()Landroid/media/PlaybackParams;",
  false,
)

///|
/// Gets the playback rate using `PlaybackParams`.
/// Docs: <https://developer.android.com/reference/android/media/MediaSync#getPlaybackParams()>
pub fn MediaSync::playback_params(self : MediaSync) -> PlaybackParams {
  let value = m_media_sync__playback_params.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      PlaybackParams::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => PlaybackParams::from_jobject(obj)
  }
}

///|
let m_media_sync__queue_audio : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaSync", b"queueAudio", b"(Ljava/nio/ByteBuffer;IJ)V", false,
)

///|
/// Queues the audio data asynchronously for playback (AudioTrack must be in streaming mode).
/// Docs: <https://developer.android.com/reference/android/media/MediaSync#queueAudio(java.nio.ByteBuffer,%20int,%20long)>
pub fn[T : @JavaNio.IsByteBuffer] MediaSync::queue_audio(
  self : MediaSync,
  audio_data : T,
  buffer_id : Int32,
  presentation_time_us : Int64,
) -> Unit {
  let args = m_media_sync__queue_audio.borrow_args(3)
  let held0 = audio_data.as_byte_buffer().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, buffer_id)
  args.set_i64(2, presentation_time_us)
  m_media_sync__queue_audio.invoke_void(self.0, args)
  m_media_sync__queue_audio.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_media_sync__release : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaSync", b"release", b"()V", false,
)

///|
/// Make sure you call this when you're done to free up any opened component instance instead of relying on the garbage collector to do this for you at some point in the future.
/// Docs: <https://developer.android.com/reference/android/media/MediaSync#release()>
pub fn MediaSync::release(self : MediaSync) -> Unit {
  m_media_sync__release.invoke_void_0(self.0)
}

///|
let m_media_sync__set_audio_track : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaSync", b"setAudioTrack", b"(Landroid/media/AudioTrack;)V",
  false,
)

///|
/// Sets the audio track for MediaSync.
/// Docs: <https://developer.android.com/reference/android/media/MediaSync#setAudioTrack(android.media.AudioTrack)>
pub fn[T : IsAudioTrack] MediaSync::set_audio_track(
  self : MediaSync,
  audio_track : T?,
) -> Unit {
  let held0 = match audio_track {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_audio_track().as_jobject()
  }
  m_media_sync__set_audio_track.invoke_void_obj(self.0, held0)
}

///|
let m_media_sync__set_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaSync", b"setCallback", b"(Landroid/media/MediaSync$Callback;Landroid/os/Handler;)V",
  false,
)

///|
/// Sets an asynchronous callback for actionable MediaSync events.
/// Docs: <https://developer.android.com/reference/android/media/MediaSync#setCallback(android.media.MediaSync.Callback,%20android.os.Handler)>
pub fn[T0 : IsMediaSync_Callback, T1 : @AndroidOs.IsHandler] MediaSync::set_callback(
  self : MediaSync,
  cb : T0?,
  handler : T1?,
) -> Unit {
  let held0 = match cb {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_media_sync_callback().as_jobject()
  }
  let held1 = match handler {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_handler().as_jobject()
  }
  m_media_sync__set_callback.invoke_void_obj_obj(self.0, held0, held1)
}

///|
let m_media_sync__set_on_error_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaSync", b"setOnErrorListener", b"(Landroid/media/MediaSync$OnErrorListener;Landroid/os/Handler;)V",
  false,
)

///|
/// Sets an asynchronous callback for error events.
/// Docs: <https://developer.android.com/reference/android/media/MediaSync#setOnErrorListener(android.media.MediaSync.OnErrorListener,%20android.os.Handler)>
pub fn[T0 : IsMediaSync_OnErrorListener, T1 : @AndroidOs.IsHandler] MediaSync::set_on_error_listener(
  self : MediaSync,
  listener : T0?,
  handler : T1?,
) -> Unit {
  let held0 = match listener {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_media_sync_on_error_listener().as_jobject()
  }
  let held1 = match handler {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_handler().as_jobject()
  }
  m_media_sync__set_on_error_listener.invoke_void_obj_obj(self.0, held0, held1)
}

///|
let m_media_sync__set_playback_params : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaSync", b"setPlaybackParams", b"(Landroid/media/PlaybackParams;)V",
  false,
)

///|
/// Sets playback rate using `PlaybackParams`.
/// Docs: <https://developer.android.com/reference/android/media/MediaSync#setPlaybackParams(android.media.PlaybackParams)>
pub fn[T : IsPlaybackParams] MediaSync::set_playback_params(
  self : MediaSync,
  params : T,
) -> Unit {
  m_media_sync__set_playback_params.invoke_void_obj(
    self.0,
    params.as_playback_params().as_jobject(),
  )
}

///|
let m_media_sync__set_surface : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaSync", b"setSurface", b"(Landroid/view/Surface;)V", false,
)

///|
/// Sets the output surface for MediaSync.
/// Docs: <https://developer.android.com/reference/android/media/MediaSync#setSurface(android.view.Surface)>
pub fn[T : @AndroidView.IsSurface] MediaSync::set_surface(
  self : MediaSync,
  surface : T?,
) -> Unit {
  let held0 = match surface {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_surface().as_jobject()
  }
  m_media_sync__set_surface.invoke_void_obj(self.0, held0)
}

///|
let m_media_sync__set_sync_params : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaSync", b"setSyncParams", b"(Landroid/media/SyncParams;)V",
  false,
)

///|
/// Sets A/V sync mode.
/// Docs: <https://developer.android.com/reference/android/media/MediaSync#setSyncParams(android.media.SyncParams)>
pub fn[T : IsSyncParams] MediaSync::set_sync_params(
  self : MediaSync,
  params : T,
) -> Unit {
  m_media_sync__set_sync_params.invoke_void_obj(
    self.0,
    params.as_sync_params().as_jobject(),
  )
}

///|
let m_media_sync__sync_params : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaSync", b"getSyncParams", b"()Landroid/media/SyncParams;",
  false,
)

///|
/// Gets the A/V sync mode.
/// Docs: <https://developer.android.com/reference/android/media/MediaSync#getSyncParams()>
pub fn MediaSync::sync_params(self : MediaSync) -> SyncParams {
  let value = m_media_sync__sync_params.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      SyncParams::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => SyncParams::from_jobject(obj)
  }
}

///|
let m_media_sync__timestamp : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaSync", b"getTimestamp", b"()Landroid/media/MediaTimestamp;",
  false,
)

///|
/// Get current playback position.
/// Docs: <https://developer.android.com/reference/android/media/MediaSync#getTimestamp()>
pub fn MediaSync::timestamp(self : MediaSync) -> MediaTimestamp? {
  let value = m_media_sync__timestamp.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(MediaTimestamp::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] MediaSync::cast(obj : T) -> MediaSync? {
  @JniRuntime.cast(obj.as_jobject())
}
