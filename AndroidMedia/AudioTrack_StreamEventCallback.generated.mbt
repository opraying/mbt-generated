/// Abstract class to receive event notifications about the stream playback in offloaded mode.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioTrack.StreamEventCallback>
/// java: android.media.AudioTrack$StreamEventCallback
pub struct AudioTrack_StreamEventCallback(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for AudioTrack_StreamEventCallback with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for AudioTrack_StreamEventCallback with from_jobject(obj) {
  AudioTrack_StreamEventCallback(obj)
}

pub impl @JniRuntime.JavaObject for AudioTrack_StreamEventCallback with static_class_name() {
  Some(b"android/media/AudioTrack$StreamEventCallback")
}

pub impl Eq for AudioTrack_StreamEventCallback with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for AudioTrack_StreamEventCallback with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for AudioTrack_StreamEventCallback with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend AudioTrack_StreamEventCallback with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend AudioTrack_StreamEventCallback with Eq::{equal, not_equal}

pub extend AudioTrack_StreamEventCallback with Hash::{hash_combine, hash}

pub extend AudioTrack_StreamEventCallback with Show::{output, to_string}

pub impl @debug.Debug for AudioTrack_StreamEventCallback with to_repr(self) {
  @debug.Repr::opaque_("AudioTrack_StreamEventCallback", @debug.Repr::literal(self.0.to_string()))
}

pub extend AudioTrack_StreamEventCallback with @debug.Debug::{to_repr}

pub(open) trait IsAudioTrack_StreamEventCallback {
  as_audio_track_stream_event_callback(Self) -> AudioTrack_StreamEventCallback
}

pub impl IsAudioTrack_StreamEventCallback for AudioTrack_StreamEventCallback with as_audio_track_stream_event_callback(self) {
  self
}

pub extend AudioTrack_StreamEventCallback with IsAudioTrack_StreamEventCallback::{as_audio_track_stream_event_callback}

pub impl @JavaLang.IsObject for AudioTrack_StreamEventCallback with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend AudioTrack_StreamEventCallback with @JavaLang.IsObject::{as_object}

let m_audio_track_stream_event_callback__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/media/AudioTrack$StreamEventCallback", b"<init>", b"()V", false)
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioTrack.StreamEventCallback#StreamEventCallback()>
pub fn AudioTrack_StreamEventCallback::new() -> AudioTrack_StreamEventCallback raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let made = m_audio_track_stream_event_callback__new.invoke_new_0()
  match made {
    Some(obj) => AudioTrack_StreamEventCallback::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AudioTrack_StreamEventCallback::from_jobject(@JniRuntime.null_object())
    }
  }
}
pub fn AudioTrack_StreamEventCallback::new_available() -> Bool {
  @JniRuntime.api_available(29)
}

let m_audio_track_stream_event_callback__on_data_request : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/media/AudioTrack$StreamEventCallback", b"onDataRequest", b"(Landroid/media/AudioTrack;I)V", false)
/// Called when more audio data can be written without blocking on an offloaded track.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioTrack.StreamEventCallback#onDataRequest(android.media.AudioTrack,%20int)>
pub fn[T : IsAudioTrack] AudioTrack_StreamEventCallback::on_data_request(self : AudioTrack_StreamEventCallback, track : T, size_in_frames : Int) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_audio_track_stream_event_callback__on_data_request.borrow_args(2)
  let held0 = track.as_audio_track().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, size_in_frames)
  m_audio_track_stream_event_callback__on_data_request.invoke_void(self.0, args)
  m_audio_track_stream_event_callback__on_data_request.release_args()
  @JniRuntime.keepalive(held0)
}
pub fn AudioTrack_StreamEventCallback::on_data_request_available() -> Bool {
  @JniRuntime.api_available(29)
}

let m_audio_track_stream_event_callback__on_presentation_ended : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/media/AudioTrack$StreamEventCallback", b"onPresentationEnded", b"(Landroid/media/AudioTrack;)V", false)
/// Called when all the buffers of an offloaded track that were queued in the audio system (e.g.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioTrack.StreamEventCallback#onPresentationEnded(android.media.AudioTrack)>
pub fn[T : IsAudioTrack] AudioTrack_StreamEventCallback::on_presentation_ended(self : AudioTrack_StreamEventCallback, track : T) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_audio_track_stream_event_callback__on_presentation_ended.invoke_void_obj(self.0, track.as_audio_track().as_jobject())
}
pub fn AudioTrack_StreamEventCallback::on_presentation_ended_available() -> Bool {
  @JniRuntime.api_available(29)
}

let m_audio_track_stream_event_callback__on_tear_down : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/media/AudioTrack$StreamEventCallback", b"onTearDown", b"(Landroid/media/AudioTrack;)V", false)
/// Called when an offloaded track is no longer valid and has been discarded by the system.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioTrack.StreamEventCallback#onTearDown(android.media.AudioTrack)>
pub fn[T : IsAudioTrack] AudioTrack_StreamEventCallback::on_tear_down(self : AudioTrack_StreamEventCallback, track : T) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_audio_track_stream_event_callback__on_tear_down.invoke_void_obj(self.0, track.as_audio_track().as_jobject())
}
pub fn AudioTrack_StreamEventCallback::on_tear_down_available() -> Bool {
  @JniRuntime.api_available(29)
}

pub fn[T : @JniRuntime.JavaObject] AudioTrack_StreamEventCallback::cast(obj : T) -> AudioTrack_StreamEventCallback? {
  @JniRuntime.cast(obj.as_jobject())
}

