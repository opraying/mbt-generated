///|
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer.MetricsConstants>
/// java: android.media.MediaPlayer$MetricsConstants
pub struct MediaPlayer_MetricsConstants(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MediaPlayer_MetricsConstants with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MediaPlayer_MetricsConstants with fn from_jobject(
  obj,
) {
  MediaPlayer_MetricsConstants(obj)
}

///|
pub impl @JniRuntime.JavaObject for MediaPlayer_MetricsConstants with fn static_class_name() {
  Some(b"android/media/MediaPlayer$MetricsConstants")
}

///|
pub impl Eq for MediaPlayer_MetricsConstants with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MediaPlayer_MetricsConstants with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MediaPlayer_MetricsConstants with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MediaPlayer_MetricsConstants with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MediaPlayer_MetricsConstants with Eq::{equal, not_equal}

///|
pub extend MediaPlayer_MetricsConstants with Hash::{hash_combine, hash}

///|
pub extend MediaPlayer_MetricsConstants with Show::{output, to_string}

///|
pub impl @debug.Debug for MediaPlayer_MetricsConstants with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MediaPlayer_MetricsConstants",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MediaPlayer_MetricsConstants with @debug.Debug::{to_repr}

///|
pub(open) trait IsMediaPlayer_MetricsConstants {
  fn as_media_player_metrics_constants(Self) -> MediaPlayer_MetricsConstants
}

///|
pub impl IsMediaPlayer_MetricsConstants for MediaPlayer_MetricsConstants with fn as_media_player_metrics_constants(
  self,
) {
  self
}

///|
pub extend MediaPlayer_MetricsConstants with IsMediaPlayer_MetricsConstants::{
  as_media_player_metrics_constants,
}

///|
pub impl @JavaLang.IsObject for MediaPlayer_MetricsConstants with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MediaPlayer_MetricsConstants with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer.MetricsConstants#CODEC_AUDIO>
pub const MediaPlayer_MetricsConstants_CODEC_AUDIO : String = "android.media.mediaplayer.audio.codec"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer.MetricsConstants#CODEC_VIDEO>
pub const MediaPlayer_MetricsConstants_CODEC_VIDEO : String = "android.media.mediaplayer.video.codec"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer.MetricsConstants#DURATION>
pub const MediaPlayer_MetricsConstants_DURATION : String = "android.media.mediaplayer.durationMs"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer.MetricsConstants#ERRORS>
pub const MediaPlayer_MetricsConstants_ERRORS : String = "android.media.mediaplayer.err"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer.MetricsConstants#ERROR_CODE>
pub const MediaPlayer_MetricsConstants_ERROR_CODE : String = "android.media.mediaplayer.errcode"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer.MetricsConstants#FRAMES>
pub const MediaPlayer_MetricsConstants_FRAMES : String = "android.media.mediaplayer.frames"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer.MetricsConstants#FRAMES_DROPPED>
pub const MediaPlayer_MetricsConstants_FRAMES_DROPPED : String = "android.media.mediaplayer.dropped"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer.MetricsConstants#HEIGHT>
pub const MediaPlayer_MetricsConstants_HEIGHT : String = "android.media.mediaplayer.height"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer.MetricsConstants#MIME_TYPE_AUDIO>
pub const MediaPlayer_MetricsConstants_MIME_TYPE_AUDIO : String = "android.media.mediaplayer.audio.mime"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer.MetricsConstants#MIME_TYPE_VIDEO>
pub const MediaPlayer_MetricsConstants_MIME_TYPE_VIDEO : String = "android.media.mediaplayer.video.mime"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer.MetricsConstants#PLAYING>
pub const MediaPlayer_MetricsConstants_PLAYING : String = "android.media.mediaplayer.playingMs"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer.MetricsConstants#WIDTH>
pub const MediaPlayer_MetricsConstants_WIDTH : String = "android.media.mediaplayer.width"

///|
pub fn[T : @JniRuntime.JavaObject] MediaPlayer_MetricsConstants::cast(
  obj : T,
) -> MediaPlayer_MetricsConstants? {
  @JniRuntime.cast(obj.as_jobject())
}
