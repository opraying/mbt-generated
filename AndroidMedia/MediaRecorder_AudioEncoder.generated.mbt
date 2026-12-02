/// Defines the audio encoding.
/// Docs: <https://developer.android.com/reference/android/media/MediaRecorder.AudioEncoder>
/// java: android.media.MediaRecorder$AudioEncoder
pub struct MediaRecorder_AudioEncoder(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for MediaRecorder_AudioEncoder with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for MediaRecorder_AudioEncoder with from_jobject(obj) {
  MediaRecorder_AudioEncoder(obj)
}

pub impl @JniRuntime.JavaObject for MediaRecorder_AudioEncoder with static_class_name() {
  Some(b"android/media/MediaRecorder$AudioEncoder")
}

pub impl Eq for MediaRecorder_AudioEncoder with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for MediaRecorder_AudioEncoder with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for MediaRecorder_AudioEncoder with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend MediaRecorder_AudioEncoder with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend MediaRecorder_AudioEncoder with Eq::{equal, not_equal}

pub extend MediaRecorder_AudioEncoder with Hash::{hash_combine, hash}

pub extend MediaRecorder_AudioEncoder with Show::{output, to_string}

pub impl @debug.Debug for MediaRecorder_AudioEncoder with to_repr(self) {
  @debug.Repr::opaque_("MediaRecorder_AudioEncoder", @debug.Repr::literal(self.0.to_string()))
}

pub extend MediaRecorder_AudioEncoder with @debug.Debug::{to_repr}

pub(open) trait IsMediaRecorder_AudioEncoder {
  as_media_recorder_audio_encoder(Self) -> MediaRecorder_AudioEncoder
}

pub impl IsMediaRecorder_AudioEncoder for MediaRecorder_AudioEncoder with as_media_recorder_audio_encoder(self) {
  self
}

pub extend MediaRecorder_AudioEncoder with IsMediaRecorder_AudioEncoder::{as_media_recorder_audio_encoder}

pub impl @JavaLang.IsObject for MediaRecorder_AudioEncoder with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend MediaRecorder_AudioEncoder with @JavaLang.IsObject::{as_object}

/// Docs: <https://developer.android.com/reference/android/media/MediaRecorder.AudioEncoder#AAC>
pub const MediaRecorder_AudioEncoder_AAC : Int = 3

/// Docs: <https://developer.android.com/reference/android/media/MediaRecorder.AudioEncoder#AAC_ELD>
pub const MediaRecorder_AudioEncoder_AAC_ELD : Int = 5

/// Docs: <https://developer.android.com/reference/android/media/MediaRecorder.AudioEncoder#AMR_NB>
pub const MediaRecorder_AudioEncoder_AMR_NB : Int = 1

/// Docs: <https://developer.android.com/reference/android/media/MediaRecorder.AudioEncoder#AMR_WB>
pub const MediaRecorder_AudioEncoder_AMR_WB : Int = 2

/// Docs: <https://developer.android.com/reference/android/media/MediaRecorder.AudioEncoder#DEFAULT>
pub const MediaRecorder_AudioEncoder_DEFAULT : Int = 0

/// Docs: <https://developer.android.com/reference/android/media/MediaRecorder.AudioEncoder#HE_AAC>
pub const MediaRecorder_AudioEncoder_HE_AAC : Int = 4

/// Docs: <https://developer.android.com/reference/android/media/MediaRecorder.AudioEncoder#OPUS>
pub const MediaRecorder_AudioEncoder_OPUS : Int = 7

/// Docs: <https://developer.android.com/reference/android/media/MediaRecorder.AudioEncoder#VORBIS>
pub const MediaRecorder_AudioEncoder_VORBIS : Int = 6

pub fn[T : @JniRuntime.JavaObject] MediaRecorder_AudioEncoder::cast(obj : T) -> MediaRecorder_AudioEncoder? {
  @JniRuntime.cast(obj.as_jobject())
}

