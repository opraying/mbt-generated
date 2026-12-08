///|
/// Docs: <https://developer.android.com/reference/android/media/MediaExtractor.MetricsConstants>
/// java: android.media.MediaExtractor$MetricsConstants
pub struct MediaExtractor_MetricsConstants(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MediaExtractor_MetricsConstants with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MediaExtractor_MetricsConstants with fn from_jobject(
  obj,
) {
  MediaExtractor_MetricsConstants(obj)
}

///|
pub impl @JniRuntime.JavaObject for MediaExtractor_MetricsConstants with fn static_class_name() {
  Some(b"android/media/MediaExtractor$MetricsConstants")
}

///|
pub impl Eq for MediaExtractor_MetricsConstants with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MediaExtractor_MetricsConstants with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MediaExtractor_MetricsConstants with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MediaExtractor_MetricsConstants with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MediaExtractor_MetricsConstants with Eq::{equal, not_equal}

///|
pub extend MediaExtractor_MetricsConstants with Hash::{hash_combine, hash}

///|
pub extend MediaExtractor_MetricsConstants with Show::{output, to_string}

///|
pub impl @debug.Debug for MediaExtractor_MetricsConstants with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MediaExtractor_MetricsConstants",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MediaExtractor_MetricsConstants with @debug.Debug::{to_repr}

///|
pub(open) trait IsMediaExtractor_MetricsConstants {
  fn as_media_extractor_metrics_constants(Self) -> MediaExtractor_MetricsConstants
}

///|
pub impl IsMediaExtractor_MetricsConstants for MediaExtractor_MetricsConstants with fn as_media_extractor_metrics_constants(
  self,
) {
  self
}

///|
pub extend MediaExtractor_MetricsConstants with IsMediaExtractor_MetricsConstants::{
  as_media_extractor_metrics_constants,
}

///|
pub impl @JavaLang.IsObject for MediaExtractor_MetricsConstants with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MediaExtractor_MetricsConstants with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaExtractor.MetricsConstants#FORMAT>
pub const MediaExtractor_MetricsConstants_FORMAT : String = "android.media.mediaextractor.fmt"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaExtractor.MetricsConstants#MIME_TYPE>
pub const MediaExtractor_MetricsConstants_MIME_TYPE : String = "android.media.mediaextractor.mime"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaExtractor.MetricsConstants#TRACKS>
pub const MediaExtractor_MetricsConstants_TRACKS : String = "android.media.mediaextractor.ntrk"

///|
pub fn[T : @JniRuntime.JavaObject] MediaExtractor_MetricsConstants::cast(
  obj : T,
) -> MediaExtractor_MetricsConstants? {
  @JniRuntime.cast(obj.as_jobject())
}
