///|
/// Defines the video source.
/// Docs: <https://developer.android.com/reference/android/media/MediaRecorder.VideoSource>
/// java: android.media.MediaRecorder$VideoSource
pub struct MediaRecorder_VideoSource(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MediaRecorder_VideoSource with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MediaRecorder_VideoSource with fn from_jobject(
  obj,
) {
  MediaRecorder_VideoSource(obj)
}

///|
pub impl @JniRuntime.JavaObject for MediaRecorder_VideoSource with fn static_class_name() {
  Some(b"android/media/MediaRecorder$VideoSource")
}

///|
pub impl Eq for MediaRecorder_VideoSource with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MediaRecorder_VideoSource with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MediaRecorder_VideoSource with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MediaRecorder_VideoSource with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MediaRecorder_VideoSource with Eq::{equal, not_equal}

///|
pub extend MediaRecorder_VideoSource with Hash::{hash_combine, hash}

///|
pub extend MediaRecorder_VideoSource with Show::{output, to_string}

///|
pub impl @debug.Debug for MediaRecorder_VideoSource with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MediaRecorder_VideoSource",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MediaRecorder_VideoSource with @debug.Debug::{to_repr}

///|
pub(open) trait IsMediaRecorder_VideoSource {
  fn as_media_recorder_video_source(Self) -> MediaRecorder_VideoSource
}

///|
pub impl IsMediaRecorder_VideoSource for MediaRecorder_VideoSource with fn as_media_recorder_video_source(
  self,
) {
  self
}

///|
pub extend MediaRecorder_VideoSource with IsMediaRecorder_VideoSource::{
  as_media_recorder_video_source,
}

///|
pub impl @JavaLang.IsObject for MediaRecorder_VideoSource with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MediaRecorder_VideoSource with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaRecorder.VideoSource#CAMERA>
pub const MediaRecorder_VideoSource_CAMERA : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaRecorder.VideoSource#DEFAULT>
pub const MediaRecorder_VideoSource_DEFAULT : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaRecorder.VideoSource#SURFACE>
pub const MediaRecorder_VideoSource_SURFACE : Int32 = 2

///|
pub fn[T : @JniRuntime.JavaObject] MediaRecorder_VideoSource::cast(
  obj : T,
) -> MediaRecorder_VideoSource? {
  @JniRuntime.cast(obj.as_jobject())
}
