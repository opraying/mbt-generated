/// Defines the video encoding.
/// Docs: <https://developer.android.com/reference/android/media/MediaRecorder.VideoEncoder>
/// java: android.media.MediaRecorder$VideoEncoder
pub struct MediaRecorder_VideoEncoder(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for MediaRecorder_VideoEncoder with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for MediaRecorder_VideoEncoder with from_jobject(obj) {
  MediaRecorder_VideoEncoder(obj)
}

pub impl @JniRuntime.JavaObject for MediaRecorder_VideoEncoder with static_class_name() {
  Some(b"android/media/MediaRecorder$VideoEncoder")
}

pub impl Eq for MediaRecorder_VideoEncoder with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for MediaRecorder_VideoEncoder with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for MediaRecorder_VideoEncoder with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend MediaRecorder_VideoEncoder with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend MediaRecorder_VideoEncoder with Eq::{equal, not_equal}

pub extend MediaRecorder_VideoEncoder with Hash::{hash_combine, hash}

pub extend MediaRecorder_VideoEncoder with Show::{output, to_string}

pub impl @debug.Debug for MediaRecorder_VideoEncoder with to_repr(self) {
  @debug.Repr::opaque_("MediaRecorder_VideoEncoder", @debug.Repr::literal(self.0.to_string()))
}

pub extend MediaRecorder_VideoEncoder with @debug.Debug::{to_repr}

pub(open) trait IsMediaRecorder_VideoEncoder {
  as_media_recorder_video_encoder(Self) -> MediaRecorder_VideoEncoder
}

pub impl IsMediaRecorder_VideoEncoder for MediaRecorder_VideoEncoder with as_media_recorder_video_encoder(self) {
  self
}

pub extend MediaRecorder_VideoEncoder with IsMediaRecorder_VideoEncoder::{as_media_recorder_video_encoder}

pub impl @JavaLang.IsObject for MediaRecorder_VideoEncoder with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend MediaRecorder_VideoEncoder with @JavaLang.IsObject::{as_object}

/// Docs: <https://developer.android.com/reference/android/media/MediaRecorder.VideoEncoder#AV1>
pub const MediaRecorder_VideoEncoder_AV1 : Int = 8

/// Docs: <https://developer.android.com/reference/android/media/MediaRecorder.VideoEncoder#DEFAULT>
pub const MediaRecorder_VideoEncoder_DEFAULT : Int = 0

/// Docs: <https://developer.android.com/reference/android/media/MediaRecorder.VideoEncoder#DOLBY_VISION>
pub const MediaRecorder_VideoEncoder_DOLBY_VISION : Int = 7

/// Docs: <https://developer.android.com/reference/android/media/MediaRecorder.VideoEncoder#H263>
pub const MediaRecorder_VideoEncoder_H263 : Int = 1

/// Docs: <https://developer.android.com/reference/android/media/MediaRecorder.VideoEncoder#H264>
pub const MediaRecorder_VideoEncoder_H264 : Int = 2

/// Docs: <https://developer.android.com/reference/android/media/MediaRecorder.VideoEncoder#HEVC>
pub const MediaRecorder_VideoEncoder_HEVC : Int = 5

/// Docs: <https://developer.android.com/reference/android/media/MediaRecorder.VideoEncoder#MPEG_4_SP>
pub const MediaRecorder_VideoEncoder_MPEG_4_SP : Int = 3

/// Docs: <https://developer.android.com/reference/android/media/MediaRecorder.VideoEncoder#VP8>
pub const MediaRecorder_VideoEncoder_VP8 : Int = 4

/// Docs: <https://developer.android.com/reference/android/media/MediaRecorder.VideoEncoder#VP9>
pub const MediaRecorder_VideoEncoder_VP9 : Int = 6

pub fn[T : @JniRuntime.JavaObject] MediaRecorder_VideoEncoder::cast(obj : T) -> MediaRecorder_VideoEncoder? {
  @JniRuntime.cast(obj.as_jobject())
}

