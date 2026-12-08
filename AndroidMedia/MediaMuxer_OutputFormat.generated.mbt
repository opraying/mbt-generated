///|
/// Defines the output format.
/// Docs: <https://developer.android.com/reference/android/media/MediaMuxer.OutputFormat>
/// java: android.media.MediaMuxer$OutputFormat
pub struct MediaMuxer_OutputFormat(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MediaMuxer_OutputFormat with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MediaMuxer_OutputFormat with fn from_jobject(
  obj,
) {
  MediaMuxer_OutputFormat(obj)
}

///|
pub impl @JniRuntime.JavaObject for MediaMuxer_OutputFormat with fn static_class_name() {
  Some(b"android/media/MediaMuxer$OutputFormat")
}

///|
pub impl Eq for MediaMuxer_OutputFormat with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MediaMuxer_OutputFormat with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MediaMuxer_OutputFormat with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MediaMuxer_OutputFormat with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MediaMuxer_OutputFormat with Eq::{equal, not_equal}

///|
pub extend MediaMuxer_OutputFormat with Hash::{hash_combine, hash}

///|
pub extend MediaMuxer_OutputFormat with Show::{output, to_string}

///|
pub impl @debug.Debug for MediaMuxer_OutputFormat with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MediaMuxer_OutputFormat",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MediaMuxer_OutputFormat with @debug.Debug::{to_repr}

///|
pub(open) trait IsMediaMuxer_OutputFormat {
  fn as_media_muxer_output_format(Self) -> MediaMuxer_OutputFormat
}

///|
pub impl IsMediaMuxer_OutputFormat for MediaMuxer_OutputFormat with fn as_media_muxer_output_format(
  self,
) {
  self
}

///|
pub extend MediaMuxer_OutputFormat with IsMediaMuxer_OutputFormat::{
  as_media_muxer_output_format,
}

///|
pub impl @JavaLang.IsObject for MediaMuxer_OutputFormat with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MediaMuxer_OutputFormat with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaMuxer.OutputFormat#MUXER_OUTPUT_3GPP>
pub const MediaMuxer_OutputFormat_MUXER_OUTPUT_3GPP : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaMuxer.OutputFormat#MUXER_OUTPUT_HEIF>
pub const MediaMuxer_OutputFormat_MUXER_OUTPUT_HEIF : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaMuxer.OutputFormat#MUXER_OUTPUT_MPEG_4>
pub const MediaMuxer_OutputFormat_MUXER_OUTPUT_MPEG_4 : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaMuxer.OutputFormat#MUXER_OUTPUT_OGG>
pub const MediaMuxer_OutputFormat_MUXER_OUTPUT_OGG : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaMuxer.OutputFormat#MUXER_OUTPUT_WEBM>
pub const MediaMuxer_OutputFormat_MUXER_OUTPUT_WEBM : Int32 = 1

///|
pub fn[T : @JniRuntime.JavaObject] MediaMuxer_OutputFormat::cast(
  obj : T,
) -> MediaMuxer_OutputFormat? {
  @JniRuntime.cast(obj.as_jobject())
}
