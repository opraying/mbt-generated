///|
/// Defines the output format.
/// Docs: <https://developer.android.com/reference/android/media/MediaRecorder.OutputFormat>
/// java: android.media.MediaRecorder$OutputFormat
pub struct MediaRecorder_OutputFormat(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MediaRecorder_OutputFormat with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MediaRecorder_OutputFormat with fn from_jobject(
  obj,
) {
  MediaRecorder_OutputFormat(obj)
}

///|
pub impl @JniRuntime.JavaObject for MediaRecorder_OutputFormat with fn static_class_name() {
  Some(b"android/media/MediaRecorder$OutputFormat")
}

///|
pub impl Eq for MediaRecorder_OutputFormat with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MediaRecorder_OutputFormat with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MediaRecorder_OutputFormat with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MediaRecorder_OutputFormat with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MediaRecorder_OutputFormat with Eq::{equal, not_equal}

///|
pub extend MediaRecorder_OutputFormat with Hash::{hash_combine, hash}

///|
pub extend MediaRecorder_OutputFormat with Show::{output, to_string}

///|
pub impl @debug.Debug for MediaRecorder_OutputFormat with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MediaRecorder_OutputFormat",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MediaRecorder_OutputFormat with @debug.Debug::{to_repr}

///|
pub(open) trait IsMediaRecorder_OutputFormat {
  fn as_media_recorder_output_format(Self) -> MediaRecorder_OutputFormat
}

///|
pub impl IsMediaRecorder_OutputFormat for MediaRecorder_OutputFormat with fn as_media_recorder_output_format(
  self,
) {
  self
}

///|
pub extend MediaRecorder_OutputFormat with IsMediaRecorder_OutputFormat::{
  as_media_recorder_output_format,
}

///|
pub impl @JavaLang.IsObject for MediaRecorder_OutputFormat with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MediaRecorder_OutputFormat with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaRecorder.OutputFormat#AAC_ADTS>
pub const MediaRecorder_OutputFormat_AAC_ADTS : Int32 = 6

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaRecorder.OutputFormat#AMR_NB>
pub const MediaRecorder_OutputFormat_AMR_NB : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaRecorder.OutputFormat#AMR_WB>
pub const MediaRecorder_OutputFormat_AMR_WB : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaRecorder.OutputFormat#DEFAULT>
pub const MediaRecorder_OutputFormat_DEFAULT : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaRecorder.OutputFormat#MPEG_2_TS>
pub const MediaRecorder_OutputFormat_MPEG_2_TS : Int32 = 8

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaRecorder.OutputFormat#MPEG_4>
pub const MediaRecorder_OutputFormat_MPEG_4 : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaRecorder.OutputFormat#OGG>
pub const MediaRecorder_OutputFormat_OGG : Int32 = 11

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaRecorder.OutputFormat#RAW_AMR>
pub const MediaRecorder_OutputFormat_RAW_AMR : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaRecorder.OutputFormat#THREE_GPP>
pub const MediaRecorder_OutputFormat_THREE_GPP : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaRecorder.OutputFormat#WEBM>
pub const MediaRecorder_OutputFormat_WEBM : Int32 = 9

///|
pub fn[T : @JniRuntime.JavaObject] MediaRecorder_OutputFormat::cast(
  obj : T,
) -> MediaRecorder_OutputFormat? {
  @JniRuntime.cast(obj.as_jobject())
}
