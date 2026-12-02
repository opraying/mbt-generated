/// Defines the audio source.
/// Docs: <https://developer.android.com/reference/android/media/MediaRecorder.AudioSource>
/// java: android.media.MediaRecorder$AudioSource
pub struct MediaRecorder_AudioSource(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for MediaRecorder_AudioSource with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for MediaRecorder_AudioSource with from_jobject(obj) {
  MediaRecorder_AudioSource(obj)
}

pub impl @JniRuntime.JavaObject for MediaRecorder_AudioSource with static_class_name() {
  Some(b"android/media/MediaRecorder$AudioSource")
}

pub impl Eq for MediaRecorder_AudioSource with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for MediaRecorder_AudioSource with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for MediaRecorder_AudioSource with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend MediaRecorder_AudioSource with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend MediaRecorder_AudioSource with Eq::{equal, not_equal}

pub extend MediaRecorder_AudioSource with Hash::{hash_combine, hash}

pub extend MediaRecorder_AudioSource with Show::{output, to_string}

pub impl @debug.Debug for MediaRecorder_AudioSource with to_repr(self) {
  @debug.Repr::opaque_("MediaRecorder_AudioSource", @debug.Repr::literal(self.0.to_string()))
}

pub extend MediaRecorder_AudioSource with @debug.Debug::{to_repr}

pub(open) trait IsMediaRecorder_AudioSource {
  as_media_recorder_audio_source(Self) -> MediaRecorder_AudioSource
}

pub impl IsMediaRecorder_AudioSource for MediaRecorder_AudioSource with as_media_recorder_audio_source(self) {
  self
}

pub extend MediaRecorder_AudioSource with IsMediaRecorder_AudioSource::{as_media_recorder_audio_source}

pub impl @JavaLang.IsObject for MediaRecorder_AudioSource with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend MediaRecorder_AudioSource with @JavaLang.IsObject::{as_object}

/// Docs: <https://developer.android.com/reference/android/media/MediaRecorder.AudioSource#CAMCORDER>
pub const MediaRecorder_AudioSource_CAMCORDER : Int = 5

/// Docs: <https://developer.android.com/reference/android/media/MediaRecorder.AudioSource#DEFAULT>
pub const MediaRecorder_AudioSource_DEFAULT : Int = 0

/// Docs: <https://developer.android.com/reference/android/media/MediaRecorder.AudioSource#MIC>
pub const MediaRecorder_AudioSource_MIC : Int = 1

/// Docs: <https://developer.android.com/reference/android/media/MediaRecorder.AudioSource#REMOTE_SUBMIX>
pub const MediaRecorder_AudioSource_REMOTE_SUBMIX : Int = 8

/// Docs: <https://developer.android.com/reference/android/media/MediaRecorder.AudioSource#UNPROCESSED>
pub const MediaRecorder_AudioSource_UNPROCESSED : Int = 9

/// Docs: <https://developer.android.com/reference/android/media/MediaRecorder.AudioSource#VOICE_CALL>
pub const MediaRecorder_AudioSource_VOICE_CALL : Int = 4

/// Docs: <https://developer.android.com/reference/android/media/MediaRecorder.AudioSource#VOICE_COMMUNICATION>
pub const MediaRecorder_AudioSource_VOICE_COMMUNICATION : Int = 7

/// Docs: <https://developer.android.com/reference/android/media/MediaRecorder.AudioSource#VOICE_DOWNLINK>
pub const MediaRecorder_AudioSource_VOICE_DOWNLINK : Int = 3

/// Docs: <https://developer.android.com/reference/android/media/MediaRecorder.AudioSource#VOICE_PERFORMANCE>
pub const MediaRecorder_AudioSource_VOICE_PERFORMANCE : Int = 10

/// Docs: <https://developer.android.com/reference/android/media/MediaRecorder.AudioSource#VOICE_RECOGNITION>
pub const MediaRecorder_AudioSource_VOICE_RECOGNITION : Int = 6

/// Docs: <https://developer.android.com/reference/android/media/MediaRecorder.AudioSource#VOICE_UPLINK>
pub const MediaRecorder_AudioSource_VOICE_UPLINK : Int = 2

pub fn[T : @JniRuntime.JavaObject] MediaRecorder_AudioSource::cast(obj : T) -> MediaRecorder_AudioSource? {
  @JniRuntime.cast(obj.as_jobject())
}

