///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioRecord.MetricsConstants>
/// java: android.media.AudioRecord$MetricsConstants
pub struct AudioRecord_MetricsConstants(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AudioRecord_MetricsConstants with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AudioRecord_MetricsConstants with fn from_jobject(
  obj,
) {
  AudioRecord_MetricsConstants(obj)
}

///|
pub impl @JniRuntime.JavaObject for AudioRecord_MetricsConstants with fn static_class_name() {
  Some(b"android/media/AudioRecord$MetricsConstants")
}

///|
pub impl Eq for AudioRecord_MetricsConstants with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AudioRecord_MetricsConstants with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AudioRecord_MetricsConstants with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AudioRecord_MetricsConstants with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AudioRecord_MetricsConstants with Eq::{equal, not_equal}

///|
pub extend AudioRecord_MetricsConstants with Hash::{hash_combine, hash}

///|
pub extend AudioRecord_MetricsConstants with Show::{output, to_string}

///|
pub impl @debug.Debug for AudioRecord_MetricsConstants with fn to_repr(self) {
  @debug.Repr::opaque_(
    "AudioRecord_MetricsConstants",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AudioRecord_MetricsConstants with @debug.Debug::{to_repr}

///|
pub(open) trait IsAudioRecord_MetricsConstants {
  fn as_audio_record_metrics_constants(Self) -> AudioRecord_MetricsConstants
}

///|
pub impl IsAudioRecord_MetricsConstants for AudioRecord_MetricsConstants with fn as_audio_record_metrics_constants(
  self,
) {
  self
}

///|
pub extend AudioRecord_MetricsConstants with IsAudioRecord_MetricsConstants::{
  as_audio_record_metrics_constants,
}

///|
pub impl @JavaLang.IsObject for AudioRecord_MetricsConstants with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AudioRecord_MetricsConstants with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioRecord.MetricsConstants#CHANNELS>
pub const AudioRecord_MetricsConstants_CHANNELS : String = "android.media.audiorecord.channels"

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioRecord.MetricsConstants#ENCODING>
pub const AudioRecord_MetricsConstants_ENCODING : String = "android.media.audiorecord.encoding"

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioRecord.MetricsConstants#LATENCY>
pub const AudioRecord_MetricsConstants_LATENCY : String = "android.media.audiorecord.latency"

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioRecord.MetricsConstants#SAMPLERATE>
pub const AudioRecord_MetricsConstants_SAMPLERATE : String = "android.media.audiorecord.samplerate"

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioRecord.MetricsConstants#SOURCE>
pub const AudioRecord_MetricsConstants_SOURCE : String = "android.media.audiorecord.source"

///|
pub fn[T : @JniRuntime.JavaObject] AudioRecord_MetricsConstants::cast(
  obj : T,
) -> AudioRecord_MetricsConstants? {
  @JniRuntime.cast(obj.as_jobject())
}
