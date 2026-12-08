///|
/// Docs: <https://developer.android.com/reference/android/media/MediaRecorder.MetricsConstants>
/// java: android.media.MediaRecorder$MetricsConstants
pub struct MediaRecorder_MetricsConstants(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MediaRecorder_MetricsConstants with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MediaRecorder_MetricsConstants with fn from_jobject(
  obj,
) {
  MediaRecorder_MetricsConstants(obj)
}

///|
pub impl @JniRuntime.JavaObject for MediaRecorder_MetricsConstants with fn static_class_name() {
  Some(b"android/media/MediaRecorder$MetricsConstants")
}

///|
pub impl Eq for MediaRecorder_MetricsConstants with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MediaRecorder_MetricsConstants with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MediaRecorder_MetricsConstants with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MediaRecorder_MetricsConstants with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MediaRecorder_MetricsConstants with Eq::{equal, not_equal}

///|
pub extend MediaRecorder_MetricsConstants with Hash::{hash_combine, hash}

///|
pub extend MediaRecorder_MetricsConstants with Show::{output, to_string}

///|
pub impl @debug.Debug for MediaRecorder_MetricsConstants with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MediaRecorder_MetricsConstants",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MediaRecorder_MetricsConstants with @debug.Debug::{to_repr}

///|
pub(open) trait IsMediaRecorder_MetricsConstants {
  fn as_media_recorder_metrics_constants(Self) -> MediaRecorder_MetricsConstants
}

///|
pub impl IsMediaRecorder_MetricsConstants for MediaRecorder_MetricsConstants with fn as_media_recorder_metrics_constants(
  self,
) {
  self
}

///|
pub extend MediaRecorder_MetricsConstants with IsMediaRecorder_MetricsConstants::{
  as_media_recorder_metrics_constants,
}

///|
pub impl @JavaLang.IsObject for MediaRecorder_MetricsConstants with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MediaRecorder_MetricsConstants with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaRecorder.MetricsConstants#AUDIO_BITRATE>
pub const MediaRecorder_MetricsConstants_AUDIO_BITRATE : String = "android.media.mediarecorder.audio-bitrate"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaRecorder.MetricsConstants#AUDIO_CHANNELS>
pub const MediaRecorder_MetricsConstants_AUDIO_CHANNELS : String = "android.media.mediarecorder.audio-channels"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaRecorder.MetricsConstants#AUDIO_SAMPLERATE>
pub const MediaRecorder_MetricsConstants_AUDIO_SAMPLERATE : String = "android.media.mediarecorder.audio-samplerate"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaRecorder.MetricsConstants#AUDIO_TIMESCALE>
pub const MediaRecorder_MetricsConstants_AUDIO_TIMESCALE : String = "android.media.mediarecorder.audio-timescale"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaRecorder.MetricsConstants#CAPTURE_FPS>
pub const MediaRecorder_MetricsConstants_CAPTURE_FPS : String = "android.media.mediarecorder.capture-fps"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaRecorder.MetricsConstants#CAPTURE_FPS_ENABLE>
pub const MediaRecorder_MetricsConstants_CAPTURE_FPS_ENABLE : String = "android.media.mediarecorder.capture-fpsenable"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaRecorder.MetricsConstants#FRAMERATE>
pub const MediaRecorder_MetricsConstants_FRAMERATE : String = "android.media.mediarecorder.frame-rate"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaRecorder.MetricsConstants#HEIGHT>
pub const MediaRecorder_MetricsConstants_HEIGHT : String = "android.media.mediarecorder.height"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaRecorder.MetricsConstants#MOVIE_TIMESCALE>
pub const MediaRecorder_MetricsConstants_MOVIE_TIMESCALE : String = "android.media.mediarecorder.movie-timescale"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaRecorder.MetricsConstants#ROTATION>
pub const MediaRecorder_MetricsConstants_ROTATION : String = "android.media.mediarecorder.rotation"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaRecorder.MetricsConstants#VIDEO_BITRATE>
pub const MediaRecorder_MetricsConstants_VIDEO_BITRATE : String = "android.media.mediarecorder.video-bitrate"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaRecorder.MetricsConstants#VIDEO_IFRAME_INTERVAL>
pub const MediaRecorder_MetricsConstants_VIDEO_IFRAME_INTERVAL : String = "android.media.mediarecorder.video-iframe-interval"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaRecorder.MetricsConstants#VIDEO_LEVEL>
pub const MediaRecorder_MetricsConstants_VIDEO_LEVEL : String = "android.media.mediarecorder.video-encoder-level"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaRecorder.MetricsConstants#VIDEO_PROFILE>
pub const MediaRecorder_MetricsConstants_VIDEO_PROFILE : String = "android.media.mediarecorder.video-encoder-profile"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaRecorder.MetricsConstants#VIDEO_TIMESCALE>
pub const MediaRecorder_MetricsConstants_VIDEO_TIMESCALE : String = "android.media.mediarecorder.video-timescale"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaRecorder.MetricsConstants#WIDTH>
pub const MediaRecorder_MetricsConstants_WIDTH : String = "android.media.mediarecorder.width"

///|
pub fn[T : @JniRuntime.JavaObject] MediaRecorder_MetricsConstants::cast(
  obj : T,
) -> MediaRecorder_MetricsConstants? {
  @JniRuntime.cast(obj.as_jobject())
}
