///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec.MetricsConstants>
/// java: android.media.MediaCodec$MetricsConstants
pub struct MediaCodec_MetricsConstants(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MediaCodec_MetricsConstants with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MediaCodec_MetricsConstants with fn from_jobject(
  obj,
) {
  MediaCodec_MetricsConstants(obj)
}

///|
pub impl @JniRuntime.JavaObject for MediaCodec_MetricsConstants with fn static_class_name() {
  Some(b"android/media/MediaCodec$MetricsConstants")
}

///|
pub impl Eq for MediaCodec_MetricsConstants with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MediaCodec_MetricsConstants with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MediaCodec_MetricsConstants with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MediaCodec_MetricsConstants with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MediaCodec_MetricsConstants with Eq::{equal, not_equal}

///|
pub extend MediaCodec_MetricsConstants with Hash::{hash_combine, hash}

///|
pub extend MediaCodec_MetricsConstants with Show::{output, to_string}

///|
pub impl @debug.Debug for MediaCodec_MetricsConstants with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MediaCodec_MetricsConstants",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MediaCodec_MetricsConstants with @debug.Debug::{to_repr}

///|
pub(open) trait IsMediaCodec_MetricsConstants {
  fn as_media_codec_metrics_constants(Self) -> MediaCodec_MetricsConstants
}

///|
pub impl IsMediaCodec_MetricsConstants for MediaCodec_MetricsConstants with fn as_media_codec_metrics_constants(
  self,
) {
  self
}

///|
pub extend MediaCodec_MetricsConstants with IsMediaCodec_MetricsConstants::{
  as_media_codec_metrics_constants,
}

///|
pub impl @JavaLang.IsObject for MediaCodec_MetricsConstants with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MediaCodec_MetricsConstants with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec.MetricsConstants#CODEC>
pub const MediaCodec_MetricsConstants_CODEC : String = "android.media.mediacodec.codec"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec.MetricsConstants#ENCODER>
pub const MediaCodec_MetricsConstants_ENCODER : String = "android.media.mediacodec.encoder"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec.MetricsConstants#HEIGHT>
pub const MediaCodec_MetricsConstants_HEIGHT : String = "android.media.mediacodec.height"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec.MetricsConstants#MIME_TYPE>
pub const MediaCodec_MetricsConstants_MIME_TYPE : String = "android.media.mediacodec.mime"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec.MetricsConstants#MODE>
pub const MediaCodec_MetricsConstants_MODE : String = "android.media.mediacodec.mode"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec.MetricsConstants#MODE_AUDIO>
pub const MediaCodec_MetricsConstants_MODE_AUDIO : String = "audio"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec.MetricsConstants#MODE_VIDEO>
pub const MediaCodec_MetricsConstants_MODE_VIDEO : String = "video"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec.MetricsConstants#ROTATION>
pub const MediaCodec_MetricsConstants_ROTATION : String = "android.media.mediacodec.rotation"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec.MetricsConstants#SECURE>
pub const MediaCodec_MetricsConstants_SECURE : String = "android.media.mediacodec.secure"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec.MetricsConstants#WIDTH>
pub const MediaCodec_MetricsConstants_WIDTH : String = "android.media.mediacodec.width"

///|
pub fn[T : @JniRuntime.JavaObject] MediaCodec_MetricsConstants::cast(
  obj : T,
) -> MediaCodec_MetricsConstants? {
  @JniRuntime.cast(obj.as_jobject())
}
