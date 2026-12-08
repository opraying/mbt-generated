///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioTrack.MetricsConstants>
/// java: android.media.AudioTrack$MetricsConstants
pub struct AudioTrack_MetricsConstants(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AudioTrack_MetricsConstants with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AudioTrack_MetricsConstants with fn from_jobject(
  obj,
) {
  AudioTrack_MetricsConstants(obj)
}

///|
pub impl @JniRuntime.JavaObject for AudioTrack_MetricsConstants with fn static_class_name() {
  Some(b"android/media/AudioTrack$MetricsConstants")
}

///|
pub impl Eq for AudioTrack_MetricsConstants with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AudioTrack_MetricsConstants with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AudioTrack_MetricsConstants with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AudioTrack_MetricsConstants with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AudioTrack_MetricsConstants with Eq::{equal, not_equal}

///|
pub extend AudioTrack_MetricsConstants with Hash::{hash_combine, hash}

///|
pub extend AudioTrack_MetricsConstants with Show::{output, to_string}

///|
pub impl @debug.Debug for AudioTrack_MetricsConstants with fn to_repr(self) {
  @debug.Repr::opaque_(
    "AudioTrack_MetricsConstants",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AudioTrack_MetricsConstants with @debug.Debug::{to_repr}

///|
pub(open) trait IsAudioTrack_MetricsConstants {
  fn as_audio_track_metrics_constants(Self) -> AudioTrack_MetricsConstants
}

///|
pub impl IsAudioTrack_MetricsConstants for AudioTrack_MetricsConstants with fn as_audio_track_metrics_constants(
  self,
) {
  self
}

///|
pub extend AudioTrack_MetricsConstants with IsAudioTrack_MetricsConstants::{
  as_audio_track_metrics_constants,
}

///|
pub impl @JavaLang.IsObject for AudioTrack_MetricsConstants with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AudioTrack_MetricsConstants with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioTrack.MetricsConstants#CHANNELMASK>
pub const AudioTrack_MetricsConstants_CHANNELMASK : String = "android.media.audiorecord.channelmask"

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioTrack.MetricsConstants#CONTENTTYPE>
pub const AudioTrack_MetricsConstants_CONTENTTYPE : String = "android.media.audiotrack.type"

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioTrack.MetricsConstants#SAMPLERATE>
pub const AudioTrack_MetricsConstants_SAMPLERATE : String = "android.media.audiorecord.samplerate"

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioTrack.MetricsConstants#STREAMTYPE>
pub const AudioTrack_MetricsConstants_STREAMTYPE : String = "android.media.audiotrack.streamtype"

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioTrack.MetricsConstants#USAGE>
pub const AudioTrack_MetricsConstants_USAGE : String = "android.media.audiotrack.usage"

///|
pub fn[T : @JniRuntime.JavaObject] AudioTrack_MetricsConstants::cast(
  obj : T,
) -> AudioTrack_MetricsConstants? {
  @JniRuntime.cast(obj.as_jobject())
}
