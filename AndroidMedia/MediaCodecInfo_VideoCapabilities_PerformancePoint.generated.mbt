///|
/// Video performance points are a set of standard performance points defined by number of pixels, pixel rate and frame rate.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.VideoCapabilities.PerformancePoint>
/// java: android.media.MediaCodecInfo$VideoCapabilities$PerformancePoint
pub struct MediaCodecInfo_VideoCapabilities_PerformancePoint(
  @JniRuntime.JObject,
)

///|
pub impl @JniRuntime.JavaObject for MediaCodecInfo_VideoCapabilities_PerformancePoint with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MediaCodecInfo_VideoCapabilities_PerformancePoint with fn from_jobject(
  obj,
) {
  MediaCodecInfo_VideoCapabilities_PerformancePoint(obj)
}

///|
pub impl @JniRuntime.JavaObject for MediaCodecInfo_VideoCapabilities_PerformancePoint with fn static_class_name() {
  Some(b"android/media/MediaCodecInfo$VideoCapabilities$PerformancePoint")
}

///|
pub impl Eq for MediaCodecInfo_VideoCapabilities_PerformancePoint with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for MediaCodecInfo_VideoCapabilities_PerformancePoint with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MediaCodecInfo_VideoCapabilities_PerformancePoint with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MediaCodecInfo_VideoCapabilities_PerformancePoint with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MediaCodecInfo_VideoCapabilities_PerformancePoint with Eq::{
  equal,
  not_equal,
}

///|
pub extend MediaCodecInfo_VideoCapabilities_PerformancePoint with Hash::{
  hash_combine,
  hash,
}

///|
pub extend MediaCodecInfo_VideoCapabilities_PerformancePoint with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for MediaCodecInfo_VideoCapabilities_PerformancePoint with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "MediaCodecInfo_VideoCapabilities_PerformancePoint",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MediaCodecInfo_VideoCapabilities_PerformancePoint with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsMediaCodecInfo_VideoCapabilities_PerformancePoint {
  fn as_media_codec_info_video_capabilities_performance_point(Self) -> MediaCodecInfo_VideoCapabilities_PerformancePoint
}

///|
pub impl IsMediaCodecInfo_VideoCapabilities_PerformancePoint for MediaCodecInfo_VideoCapabilities_PerformancePoint with fn as_media_codec_info_video_capabilities_performance_point(
  self,
) {
  self
}

///|
pub extend MediaCodecInfo_VideoCapabilities_PerformancePoint with IsMediaCodecInfo_VideoCapabilities_PerformancePoint::{
  as_media_codec_info_video_capabilities_performance_point,
}

///|
pub impl @JavaLang.IsObject for MediaCodecInfo_VideoCapabilities_PerformancePoint with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MediaCodecInfo_VideoCapabilities_PerformancePoint with @JavaLang.IsObject::{
  as_object,
}

///|
let f_media_codec_info_video_capabilities_performance_point__fhd_100 : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/media/MediaCodecInfo$VideoCapabilities$PerformancePoint", b"FHD_100",
  b"Landroid/media/MediaCodecInfo$VideoCapabilities$PerformancePoint;", true,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.VideoCapabilities.PerformancePoint#FHD_100>
pub fn MediaCodecInfo_VideoCapabilities_PerformancePoint::get_fhd_100() -> MediaCodecInfo_VideoCapabilities_PerformancePoint raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  match
    f_media_codec_info_video_capabilities_performance_point__fhd_100.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      MediaCodecInfo_VideoCapabilities_PerformancePoint::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      MediaCodecInfo_VideoCapabilities_PerformancePoint::from_jobject(obj)
  }
}

///|
pub fn MediaCodecInfo_VideoCapabilities_PerformancePoint::fhd_100_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let f_media_codec_info_video_capabilities_performance_point__fhd_120 : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/media/MediaCodecInfo$VideoCapabilities$PerformancePoint", b"FHD_120",
  b"Landroid/media/MediaCodecInfo$VideoCapabilities$PerformancePoint;", true,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.VideoCapabilities.PerformancePoint#FHD_120>
pub fn MediaCodecInfo_VideoCapabilities_PerformancePoint::get_fhd_120() -> MediaCodecInfo_VideoCapabilities_PerformancePoint raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  match
    f_media_codec_info_video_capabilities_performance_point__fhd_120.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      MediaCodecInfo_VideoCapabilities_PerformancePoint::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      MediaCodecInfo_VideoCapabilities_PerformancePoint::from_jobject(obj)
  }
}

///|
pub fn MediaCodecInfo_VideoCapabilities_PerformancePoint::fhd_120_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let f_media_codec_info_video_capabilities_performance_point__fhd_200 : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/media/MediaCodecInfo$VideoCapabilities$PerformancePoint", b"FHD_200",
  b"Landroid/media/MediaCodecInfo$VideoCapabilities$PerformancePoint;", true,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.VideoCapabilities.PerformancePoint#FHD_200>
pub fn MediaCodecInfo_VideoCapabilities_PerformancePoint::get_fhd_200() -> MediaCodecInfo_VideoCapabilities_PerformancePoint raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  match
    f_media_codec_info_video_capabilities_performance_point__fhd_200.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      MediaCodecInfo_VideoCapabilities_PerformancePoint::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      MediaCodecInfo_VideoCapabilities_PerformancePoint::from_jobject(obj)
  }
}

///|
pub fn MediaCodecInfo_VideoCapabilities_PerformancePoint::fhd_200_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let f_media_codec_info_video_capabilities_performance_point__fhd_24 : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/media/MediaCodecInfo$VideoCapabilities$PerformancePoint", b"FHD_24",
  b"Landroid/media/MediaCodecInfo$VideoCapabilities$PerformancePoint;", true,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.VideoCapabilities.PerformancePoint#FHD_24>
pub fn MediaCodecInfo_VideoCapabilities_PerformancePoint::get_fhd_24() -> MediaCodecInfo_VideoCapabilities_PerformancePoint raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  match
    f_media_codec_info_video_capabilities_performance_point__fhd_24.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      MediaCodecInfo_VideoCapabilities_PerformancePoint::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      MediaCodecInfo_VideoCapabilities_PerformancePoint::from_jobject(obj)
  }
}

///|
pub fn MediaCodecInfo_VideoCapabilities_PerformancePoint::fhd_24_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let f_media_codec_info_video_capabilities_performance_point__fhd_240 : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/media/MediaCodecInfo$VideoCapabilities$PerformancePoint", b"FHD_240",
  b"Landroid/media/MediaCodecInfo$VideoCapabilities$PerformancePoint;", true,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.VideoCapabilities.PerformancePoint#FHD_240>
pub fn MediaCodecInfo_VideoCapabilities_PerformancePoint::get_fhd_240() -> MediaCodecInfo_VideoCapabilities_PerformancePoint raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  match
    f_media_codec_info_video_capabilities_performance_point__fhd_240.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      MediaCodecInfo_VideoCapabilities_PerformancePoint::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      MediaCodecInfo_VideoCapabilities_PerformancePoint::from_jobject(obj)
  }
}

///|
pub fn MediaCodecInfo_VideoCapabilities_PerformancePoint::fhd_240_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let f_media_codec_info_video_capabilities_performance_point__fhd_25 : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/media/MediaCodecInfo$VideoCapabilities$PerformancePoint", b"FHD_25",
  b"Landroid/media/MediaCodecInfo$VideoCapabilities$PerformancePoint;", true,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.VideoCapabilities.PerformancePoint#FHD_25>
pub fn MediaCodecInfo_VideoCapabilities_PerformancePoint::get_fhd_25() -> MediaCodecInfo_VideoCapabilities_PerformancePoint raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  match
    f_media_codec_info_video_capabilities_performance_point__fhd_25.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      MediaCodecInfo_VideoCapabilities_PerformancePoint::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      MediaCodecInfo_VideoCapabilities_PerformancePoint::from_jobject(obj)
  }
}

///|
pub fn MediaCodecInfo_VideoCapabilities_PerformancePoint::fhd_25_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let f_media_codec_info_video_capabilities_performance_point__fhd_30 : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/media/MediaCodecInfo$VideoCapabilities$PerformancePoint", b"FHD_30",
  b"Landroid/media/MediaCodecInfo$VideoCapabilities$PerformancePoint;", true,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.VideoCapabilities.PerformancePoint#FHD_30>
pub fn MediaCodecInfo_VideoCapabilities_PerformancePoint::get_fhd_30() -> MediaCodecInfo_VideoCapabilities_PerformancePoint raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  match
    f_media_codec_info_video_capabilities_performance_point__fhd_30.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      MediaCodecInfo_VideoCapabilities_PerformancePoint::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      MediaCodecInfo_VideoCapabilities_PerformancePoint::from_jobject(obj)
  }
}

///|
pub fn MediaCodecInfo_VideoCapabilities_PerformancePoint::fhd_30_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let f_media_codec_info_video_capabilities_performance_point__fhd_50 : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/media/MediaCodecInfo$VideoCapabilities$PerformancePoint", b"FHD_50",
  b"Landroid/media/MediaCodecInfo$VideoCapabilities$PerformancePoint;", true,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.VideoCapabilities.PerformancePoint#FHD_50>
pub fn MediaCodecInfo_VideoCapabilities_PerformancePoint::get_fhd_50() -> MediaCodecInfo_VideoCapabilities_PerformancePoint raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  match
    f_media_codec_info_video_capabilities_performance_point__fhd_50.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      MediaCodecInfo_VideoCapabilities_PerformancePoint::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      MediaCodecInfo_VideoCapabilities_PerformancePoint::from_jobject(obj)
  }
}

///|
pub fn MediaCodecInfo_VideoCapabilities_PerformancePoint::fhd_50_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let f_media_codec_info_video_capabilities_performance_point__fhd_60 : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/media/MediaCodecInfo$VideoCapabilities$PerformancePoint", b"FHD_60",
  b"Landroid/media/MediaCodecInfo$VideoCapabilities$PerformancePoint;", true,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.VideoCapabilities.PerformancePoint#FHD_60>
pub fn MediaCodecInfo_VideoCapabilities_PerformancePoint::get_fhd_60() -> MediaCodecInfo_VideoCapabilities_PerformancePoint raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  match
    f_media_codec_info_video_capabilities_performance_point__fhd_60.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      MediaCodecInfo_VideoCapabilities_PerformancePoint::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      MediaCodecInfo_VideoCapabilities_PerformancePoint::from_jobject(obj)
  }
}

///|
pub fn MediaCodecInfo_VideoCapabilities_PerformancePoint::fhd_60_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let f_media_codec_info_video_capabilities_performance_point__hd_100 : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/media/MediaCodecInfo$VideoCapabilities$PerformancePoint", b"HD_100",
  b"Landroid/media/MediaCodecInfo$VideoCapabilities$PerformancePoint;", true,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.VideoCapabilities.PerformancePoint#HD_100>
pub fn MediaCodecInfo_VideoCapabilities_PerformancePoint::get_hd_100() -> MediaCodecInfo_VideoCapabilities_PerformancePoint raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  match
    f_media_codec_info_video_capabilities_performance_point__hd_100.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      MediaCodecInfo_VideoCapabilities_PerformancePoint::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      MediaCodecInfo_VideoCapabilities_PerformancePoint::from_jobject(obj)
  }
}

///|
pub fn MediaCodecInfo_VideoCapabilities_PerformancePoint::hd_100_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let f_media_codec_info_video_capabilities_performance_point__hd_120 : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/media/MediaCodecInfo$VideoCapabilities$PerformancePoint", b"HD_120",
  b"Landroid/media/MediaCodecInfo$VideoCapabilities$PerformancePoint;", true,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.VideoCapabilities.PerformancePoint#HD_120>
pub fn MediaCodecInfo_VideoCapabilities_PerformancePoint::get_hd_120() -> MediaCodecInfo_VideoCapabilities_PerformancePoint raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  match
    f_media_codec_info_video_capabilities_performance_point__hd_120.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      MediaCodecInfo_VideoCapabilities_PerformancePoint::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      MediaCodecInfo_VideoCapabilities_PerformancePoint::from_jobject(obj)
  }
}

///|
pub fn MediaCodecInfo_VideoCapabilities_PerformancePoint::hd_120_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let f_media_codec_info_video_capabilities_performance_point__hd_200 : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/media/MediaCodecInfo$VideoCapabilities$PerformancePoint", b"HD_200",
  b"Landroid/media/MediaCodecInfo$VideoCapabilities$PerformancePoint;", true,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.VideoCapabilities.PerformancePoint#HD_200>
pub fn MediaCodecInfo_VideoCapabilities_PerformancePoint::get_hd_200() -> MediaCodecInfo_VideoCapabilities_PerformancePoint raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  match
    f_media_codec_info_video_capabilities_performance_point__hd_200.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      MediaCodecInfo_VideoCapabilities_PerformancePoint::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      MediaCodecInfo_VideoCapabilities_PerformancePoint::from_jobject(obj)
  }
}

///|
pub fn MediaCodecInfo_VideoCapabilities_PerformancePoint::hd_200_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let f_media_codec_info_video_capabilities_performance_point__hd_24 : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/media/MediaCodecInfo$VideoCapabilities$PerformancePoint", b"HD_24", b"Landroid/media/MediaCodecInfo$VideoCapabilities$PerformancePoint;",
  true,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.VideoCapabilities.PerformancePoint#HD_24>
pub fn MediaCodecInfo_VideoCapabilities_PerformancePoint::get_hd_24() -> MediaCodecInfo_VideoCapabilities_PerformancePoint raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  match
    f_media_codec_info_video_capabilities_performance_point__hd_24.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      MediaCodecInfo_VideoCapabilities_PerformancePoint::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      MediaCodecInfo_VideoCapabilities_PerformancePoint::from_jobject(obj)
  }
}

///|
pub fn MediaCodecInfo_VideoCapabilities_PerformancePoint::hd_24_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let f_media_codec_info_video_capabilities_performance_point__hd_240 : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/media/MediaCodecInfo$VideoCapabilities$PerformancePoint", b"HD_240",
  b"Landroid/media/MediaCodecInfo$VideoCapabilities$PerformancePoint;", true,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.VideoCapabilities.PerformancePoint#HD_240>
pub fn MediaCodecInfo_VideoCapabilities_PerformancePoint::get_hd_240() -> MediaCodecInfo_VideoCapabilities_PerformancePoint raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  match
    f_media_codec_info_video_capabilities_performance_point__hd_240.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      MediaCodecInfo_VideoCapabilities_PerformancePoint::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      MediaCodecInfo_VideoCapabilities_PerformancePoint::from_jobject(obj)
  }
}

///|
pub fn MediaCodecInfo_VideoCapabilities_PerformancePoint::hd_240_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let f_media_codec_info_video_capabilities_performance_point__hd_25 : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/media/MediaCodecInfo$VideoCapabilities$PerformancePoint", b"HD_25", b"Landroid/media/MediaCodecInfo$VideoCapabilities$PerformancePoint;",
  true,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.VideoCapabilities.PerformancePoint#HD_25>
pub fn MediaCodecInfo_VideoCapabilities_PerformancePoint::get_hd_25() -> MediaCodecInfo_VideoCapabilities_PerformancePoint raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  match
    f_media_codec_info_video_capabilities_performance_point__hd_25.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      MediaCodecInfo_VideoCapabilities_PerformancePoint::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      MediaCodecInfo_VideoCapabilities_PerformancePoint::from_jobject(obj)
  }
}

///|
pub fn MediaCodecInfo_VideoCapabilities_PerformancePoint::hd_25_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let f_media_codec_info_video_capabilities_performance_point__hd_30 : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/media/MediaCodecInfo$VideoCapabilities$PerformancePoint", b"HD_30", b"Landroid/media/MediaCodecInfo$VideoCapabilities$PerformancePoint;",
  true,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.VideoCapabilities.PerformancePoint#HD_30>
pub fn MediaCodecInfo_VideoCapabilities_PerformancePoint::get_hd_30() -> MediaCodecInfo_VideoCapabilities_PerformancePoint raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  match
    f_media_codec_info_video_capabilities_performance_point__hd_30.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      MediaCodecInfo_VideoCapabilities_PerformancePoint::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      MediaCodecInfo_VideoCapabilities_PerformancePoint::from_jobject(obj)
  }
}

///|
pub fn MediaCodecInfo_VideoCapabilities_PerformancePoint::hd_30_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let f_media_codec_info_video_capabilities_performance_point__hd_50 : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/media/MediaCodecInfo$VideoCapabilities$PerformancePoint", b"HD_50", b"Landroid/media/MediaCodecInfo$VideoCapabilities$PerformancePoint;",
  true,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.VideoCapabilities.PerformancePoint#HD_50>
pub fn MediaCodecInfo_VideoCapabilities_PerformancePoint::get_hd_50() -> MediaCodecInfo_VideoCapabilities_PerformancePoint raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  match
    f_media_codec_info_video_capabilities_performance_point__hd_50.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      MediaCodecInfo_VideoCapabilities_PerformancePoint::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      MediaCodecInfo_VideoCapabilities_PerformancePoint::from_jobject(obj)
  }
}

///|
pub fn MediaCodecInfo_VideoCapabilities_PerformancePoint::hd_50_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let f_media_codec_info_video_capabilities_performance_point__hd_60 : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/media/MediaCodecInfo$VideoCapabilities$PerformancePoint", b"HD_60", b"Landroid/media/MediaCodecInfo$VideoCapabilities$PerformancePoint;",
  true,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.VideoCapabilities.PerformancePoint#HD_60>
pub fn MediaCodecInfo_VideoCapabilities_PerformancePoint::get_hd_60() -> MediaCodecInfo_VideoCapabilities_PerformancePoint raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  match
    f_media_codec_info_video_capabilities_performance_point__hd_60.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      MediaCodecInfo_VideoCapabilities_PerformancePoint::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      MediaCodecInfo_VideoCapabilities_PerformancePoint::from_jobject(obj)
  }
}

///|
pub fn MediaCodecInfo_VideoCapabilities_PerformancePoint::hd_60_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let f_media_codec_info_video_capabilities_performance_point__sd_24 : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/media/MediaCodecInfo$VideoCapabilities$PerformancePoint", b"SD_24", b"Landroid/media/MediaCodecInfo$VideoCapabilities$PerformancePoint;",
  true,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.VideoCapabilities.PerformancePoint#SD_24>
pub fn MediaCodecInfo_VideoCapabilities_PerformancePoint::get_sd_24() -> MediaCodecInfo_VideoCapabilities_PerformancePoint raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  match
    f_media_codec_info_video_capabilities_performance_point__sd_24.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      MediaCodecInfo_VideoCapabilities_PerformancePoint::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      MediaCodecInfo_VideoCapabilities_PerformancePoint::from_jobject(obj)
  }
}

///|
pub fn MediaCodecInfo_VideoCapabilities_PerformancePoint::sd_24_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let f_media_codec_info_video_capabilities_performance_point__sd_25 : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/media/MediaCodecInfo$VideoCapabilities$PerformancePoint", b"SD_25", b"Landroid/media/MediaCodecInfo$VideoCapabilities$PerformancePoint;",
  true,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.VideoCapabilities.PerformancePoint#SD_25>
pub fn MediaCodecInfo_VideoCapabilities_PerformancePoint::get_sd_25() -> MediaCodecInfo_VideoCapabilities_PerformancePoint raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  match
    f_media_codec_info_video_capabilities_performance_point__sd_25.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      MediaCodecInfo_VideoCapabilities_PerformancePoint::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      MediaCodecInfo_VideoCapabilities_PerformancePoint::from_jobject(obj)
  }
}

///|
pub fn MediaCodecInfo_VideoCapabilities_PerformancePoint::sd_25_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let f_media_codec_info_video_capabilities_performance_point__sd_30 : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/media/MediaCodecInfo$VideoCapabilities$PerformancePoint", b"SD_30", b"Landroid/media/MediaCodecInfo$VideoCapabilities$PerformancePoint;",
  true,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.VideoCapabilities.PerformancePoint#SD_30>
pub fn MediaCodecInfo_VideoCapabilities_PerformancePoint::get_sd_30() -> MediaCodecInfo_VideoCapabilities_PerformancePoint raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  match
    f_media_codec_info_video_capabilities_performance_point__sd_30.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      MediaCodecInfo_VideoCapabilities_PerformancePoint::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      MediaCodecInfo_VideoCapabilities_PerformancePoint::from_jobject(obj)
  }
}

///|
pub fn MediaCodecInfo_VideoCapabilities_PerformancePoint::sd_30_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let f_media_codec_info_video_capabilities_performance_point__sd_48 : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/media/MediaCodecInfo$VideoCapabilities$PerformancePoint", b"SD_48", b"Landroid/media/MediaCodecInfo$VideoCapabilities$PerformancePoint;",
  true,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.VideoCapabilities.PerformancePoint#SD_48>
pub fn MediaCodecInfo_VideoCapabilities_PerformancePoint::get_sd_48() -> MediaCodecInfo_VideoCapabilities_PerformancePoint raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  match
    f_media_codec_info_video_capabilities_performance_point__sd_48.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      MediaCodecInfo_VideoCapabilities_PerformancePoint::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      MediaCodecInfo_VideoCapabilities_PerformancePoint::from_jobject(obj)
  }
}

///|
pub fn MediaCodecInfo_VideoCapabilities_PerformancePoint::sd_48_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let f_media_codec_info_video_capabilities_performance_point__sd_50 : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/media/MediaCodecInfo$VideoCapabilities$PerformancePoint", b"SD_50", b"Landroid/media/MediaCodecInfo$VideoCapabilities$PerformancePoint;",
  true,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.VideoCapabilities.PerformancePoint#SD_50>
pub fn MediaCodecInfo_VideoCapabilities_PerformancePoint::get_sd_50() -> MediaCodecInfo_VideoCapabilities_PerformancePoint raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  match
    f_media_codec_info_video_capabilities_performance_point__sd_50.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      MediaCodecInfo_VideoCapabilities_PerformancePoint::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      MediaCodecInfo_VideoCapabilities_PerformancePoint::from_jobject(obj)
  }
}

///|
pub fn MediaCodecInfo_VideoCapabilities_PerformancePoint::sd_50_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let f_media_codec_info_video_capabilities_performance_point__sd_60 : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/media/MediaCodecInfo$VideoCapabilities$PerformancePoint", b"SD_60", b"Landroid/media/MediaCodecInfo$VideoCapabilities$PerformancePoint;",
  true,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.VideoCapabilities.PerformancePoint#SD_60>
pub fn MediaCodecInfo_VideoCapabilities_PerformancePoint::get_sd_60() -> MediaCodecInfo_VideoCapabilities_PerformancePoint raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  match
    f_media_codec_info_video_capabilities_performance_point__sd_60.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      MediaCodecInfo_VideoCapabilities_PerformancePoint::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      MediaCodecInfo_VideoCapabilities_PerformancePoint::from_jobject(obj)
  }
}

///|
pub fn MediaCodecInfo_VideoCapabilities_PerformancePoint::sd_60_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let f_media_codec_info_video_capabilities_performance_point__uhd_100 : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/media/MediaCodecInfo$VideoCapabilities$PerformancePoint", b"UHD_100",
  b"Landroid/media/MediaCodecInfo$VideoCapabilities$PerformancePoint;", true,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.VideoCapabilities.PerformancePoint#UHD_100>
pub fn MediaCodecInfo_VideoCapabilities_PerformancePoint::get_uhd_100() -> MediaCodecInfo_VideoCapabilities_PerformancePoint raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  match
    f_media_codec_info_video_capabilities_performance_point__uhd_100.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      MediaCodecInfo_VideoCapabilities_PerformancePoint::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      MediaCodecInfo_VideoCapabilities_PerformancePoint::from_jobject(obj)
  }
}

///|
pub fn MediaCodecInfo_VideoCapabilities_PerformancePoint::uhd_100_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let f_media_codec_info_video_capabilities_performance_point__uhd_120 : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/media/MediaCodecInfo$VideoCapabilities$PerformancePoint", b"UHD_120",
  b"Landroid/media/MediaCodecInfo$VideoCapabilities$PerformancePoint;", true,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.VideoCapabilities.PerformancePoint#UHD_120>
pub fn MediaCodecInfo_VideoCapabilities_PerformancePoint::get_uhd_120() -> MediaCodecInfo_VideoCapabilities_PerformancePoint raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  match
    f_media_codec_info_video_capabilities_performance_point__uhd_120.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      MediaCodecInfo_VideoCapabilities_PerformancePoint::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      MediaCodecInfo_VideoCapabilities_PerformancePoint::from_jobject(obj)
  }
}

///|
pub fn MediaCodecInfo_VideoCapabilities_PerformancePoint::uhd_120_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let f_media_codec_info_video_capabilities_performance_point__uhd_200 : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/media/MediaCodecInfo$VideoCapabilities$PerformancePoint", b"UHD_200",
  b"Landroid/media/MediaCodecInfo$VideoCapabilities$PerformancePoint;", true,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.VideoCapabilities.PerformancePoint#UHD_200>
pub fn MediaCodecInfo_VideoCapabilities_PerformancePoint::get_uhd_200() -> MediaCodecInfo_VideoCapabilities_PerformancePoint raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  match
    f_media_codec_info_video_capabilities_performance_point__uhd_200.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      MediaCodecInfo_VideoCapabilities_PerformancePoint::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      MediaCodecInfo_VideoCapabilities_PerformancePoint::from_jobject(obj)
  }
}

///|
pub fn MediaCodecInfo_VideoCapabilities_PerformancePoint::uhd_200_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let f_media_codec_info_video_capabilities_performance_point__uhd_24 : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/media/MediaCodecInfo$VideoCapabilities$PerformancePoint", b"UHD_24",
  b"Landroid/media/MediaCodecInfo$VideoCapabilities$PerformancePoint;", true,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.VideoCapabilities.PerformancePoint#UHD_24>
pub fn MediaCodecInfo_VideoCapabilities_PerformancePoint::get_uhd_24() -> MediaCodecInfo_VideoCapabilities_PerformancePoint raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  match
    f_media_codec_info_video_capabilities_performance_point__uhd_24.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      MediaCodecInfo_VideoCapabilities_PerformancePoint::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      MediaCodecInfo_VideoCapabilities_PerformancePoint::from_jobject(obj)
  }
}

///|
pub fn MediaCodecInfo_VideoCapabilities_PerformancePoint::uhd_24_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let f_media_codec_info_video_capabilities_performance_point__uhd_240 : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/media/MediaCodecInfo$VideoCapabilities$PerformancePoint", b"UHD_240",
  b"Landroid/media/MediaCodecInfo$VideoCapabilities$PerformancePoint;", true,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.VideoCapabilities.PerformancePoint#UHD_240>
pub fn MediaCodecInfo_VideoCapabilities_PerformancePoint::get_uhd_240() -> MediaCodecInfo_VideoCapabilities_PerformancePoint raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  match
    f_media_codec_info_video_capabilities_performance_point__uhd_240.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      MediaCodecInfo_VideoCapabilities_PerformancePoint::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      MediaCodecInfo_VideoCapabilities_PerformancePoint::from_jobject(obj)
  }
}

///|
pub fn MediaCodecInfo_VideoCapabilities_PerformancePoint::uhd_240_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let f_media_codec_info_video_capabilities_performance_point__uhd_25 : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/media/MediaCodecInfo$VideoCapabilities$PerformancePoint", b"UHD_25",
  b"Landroid/media/MediaCodecInfo$VideoCapabilities$PerformancePoint;", true,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.VideoCapabilities.PerformancePoint#UHD_25>
pub fn MediaCodecInfo_VideoCapabilities_PerformancePoint::get_uhd_25() -> MediaCodecInfo_VideoCapabilities_PerformancePoint raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  match
    f_media_codec_info_video_capabilities_performance_point__uhd_25.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      MediaCodecInfo_VideoCapabilities_PerformancePoint::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      MediaCodecInfo_VideoCapabilities_PerformancePoint::from_jobject(obj)
  }
}

///|
pub fn MediaCodecInfo_VideoCapabilities_PerformancePoint::uhd_25_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let f_media_codec_info_video_capabilities_performance_point__uhd_30 : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/media/MediaCodecInfo$VideoCapabilities$PerformancePoint", b"UHD_30",
  b"Landroid/media/MediaCodecInfo$VideoCapabilities$PerformancePoint;", true,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.VideoCapabilities.PerformancePoint#UHD_30>
pub fn MediaCodecInfo_VideoCapabilities_PerformancePoint::get_uhd_30() -> MediaCodecInfo_VideoCapabilities_PerformancePoint raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  match
    f_media_codec_info_video_capabilities_performance_point__uhd_30.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      MediaCodecInfo_VideoCapabilities_PerformancePoint::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      MediaCodecInfo_VideoCapabilities_PerformancePoint::from_jobject(obj)
  }
}

///|
pub fn MediaCodecInfo_VideoCapabilities_PerformancePoint::uhd_30_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let f_media_codec_info_video_capabilities_performance_point__uhd_50 : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/media/MediaCodecInfo$VideoCapabilities$PerformancePoint", b"UHD_50",
  b"Landroid/media/MediaCodecInfo$VideoCapabilities$PerformancePoint;", true,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.VideoCapabilities.PerformancePoint#UHD_50>
pub fn MediaCodecInfo_VideoCapabilities_PerformancePoint::get_uhd_50() -> MediaCodecInfo_VideoCapabilities_PerformancePoint raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  match
    f_media_codec_info_video_capabilities_performance_point__uhd_50.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      MediaCodecInfo_VideoCapabilities_PerformancePoint::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      MediaCodecInfo_VideoCapabilities_PerformancePoint::from_jobject(obj)
  }
}

///|
pub fn MediaCodecInfo_VideoCapabilities_PerformancePoint::uhd_50_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let f_media_codec_info_video_capabilities_performance_point__uhd_60 : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/media/MediaCodecInfo$VideoCapabilities$PerformancePoint", b"UHD_60",
  b"Landroid/media/MediaCodecInfo$VideoCapabilities$PerformancePoint;", true,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.VideoCapabilities.PerformancePoint#UHD_60>
pub fn MediaCodecInfo_VideoCapabilities_PerformancePoint::get_uhd_60() -> MediaCodecInfo_VideoCapabilities_PerformancePoint raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  match
    f_media_codec_info_video_capabilities_performance_point__uhd_60.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      MediaCodecInfo_VideoCapabilities_PerformancePoint::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      MediaCodecInfo_VideoCapabilities_PerformancePoint::from_jobject(obj)
  }
}

///|
pub fn MediaCodecInfo_VideoCapabilities_PerformancePoint::uhd_60_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_media_codec_info_video_capabilities_performance_point__covers : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCodecInfo$VideoCapabilities$PerformancePoint", b"covers",
  b"(Landroid/media/MediaCodecInfo$VideoCapabilities$PerformancePoint;)Z", false,
)

///|
/// Checks whether the performance point covers another performance point.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.VideoCapabilities.PerformancePoint#covers(android.media.MediaCodecInfo.VideoCapabilities.PerformancePoint)>
pub fn[T : IsMediaCodecInfo_VideoCapabilities_PerformancePoint] MediaCodecInfo_VideoCapabilities_PerformancePoint::covers(
  self : MediaCodecInfo_VideoCapabilities_PerformancePoint,
  other : T,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_media_codec_info_video_capabilities_performance_point__covers.invoke_bool_obj(
    self.0,
    other
    .as_media_codec_info_video_capabilities_performance_point()
    .as_jobject(),
  )
  value
}

///|
pub fn MediaCodecInfo_VideoCapabilities_PerformancePoint::covers_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_media_codec_info_video_capabilities_performance_point__covers_media_format : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCodecInfo$VideoCapabilities$PerformancePoint", b"covers",
  b"(Landroid/media/MediaFormat;)Z", false,
)

///|
/// Checks whether the performance point covers a media format.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.VideoCapabilities.PerformancePoint#covers(android.media.MediaFormat)>
pub fn[T : IsMediaFormat] MediaCodecInfo_VideoCapabilities_PerformancePoint::covers_media_format(
  self : MediaCodecInfo_VideoCapabilities_PerformancePoint,
  format : T,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_media_codec_info_video_capabilities_performance_point__covers_media_format.invoke_bool_obj(
    self.0,
    format.as_media_format().as_jobject(),
  )
  value
}

///|
pub fn MediaCodecInfo_VideoCapabilities_PerformancePoint::covers_media_format_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_media_codec_info_video_capabilities_performance_point__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCodecInfo$VideoCapabilities$PerformancePoint", b"equals",
  b"(Ljava/lang/Object;)Z", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.VideoCapabilities.PerformancePoint#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] MediaCodecInfo_VideoCapabilities_PerformancePoint::equals(
  self : MediaCodecInfo_VideoCapabilities_PerformancePoint,
  o : T,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_media_codec_info_video_capabilities_performance_point__equals.invoke_bool_obj(
    self.0,
    o.as_object().as_jobject(),
  )
  value
}

///|
pub fn MediaCodecInfo_VideoCapabilities_PerformancePoint::equals_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_media_codec_info_video_capabilities_performance_point__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCodecInfo$VideoCapabilities$PerformancePoint", b"hashCode",
  b"()I", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.VideoCapabilities.PerformancePoint#hashCode()>
pub fn MediaCodecInfo_VideoCapabilities_PerformancePoint::hash_code(
  self : MediaCodecInfo_VideoCapabilities_PerformancePoint,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_media_codec_info_video_capabilities_performance_point__hash_code.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn MediaCodecInfo_VideoCapabilities_PerformancePoint::hash_code_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_media_codec_info_video_capabilities_performance_point__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCodecInfo$VideoCapabilities$PerformancePoint", b"<init>",
  b"(III)V", false,
)

///|
/// Create a performance point for a given frame size and frame rate.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.VideoCapabilities.PerformancePoint#PerformancePoint(int,%20int,%20int)>
pub fn MediaCodecInfo_VideoCapabilities_PerformancePoint::new(
  width : Int32,
  height : Int32,
  frame_rate : Int32,
) -> MediaCodecInfo_VideoCapabilities_PerformancePoint raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_media_codec_info_video_capabilities_performance_point__new.borrow_args(
    3,
  )
  args.set_i32(0, width)
  args.set_i32(1, height)
  args.set_i32(2, frame_rate)
  let made = m_media_codec_info_video_capabilities_performance_point__new.invoke_new(
    args,
  )
  m_media_codec_info_video_capabilities_performance_point__new.release_args()
  match made {
    Some(obj) =>
      MediaCodecInfo_VideoCapabilities_PerformancePoint::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      MediaCodecInfo_VideoCapabilities_PerformancePoint::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
pub fn MediaCodecInfo_VideoCapabilities_PerformancePoint::new_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_media_codec_info_video_capabilities_performance_point__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCodecInfo$VideoCapabilities$PerformancePoint", b"toString",
  b"()Ljava/lang/String;", false,
)

///|
/// Convert to a debug string
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.VideoCapabilities.PerformancePoint#toString()>
pub fn MediaCodecInfo_VideoCapabilities_PerformancePoint::to_string_(
  self : MediaCodecInfo_VideoCapabilities_PerformancePoint,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_media_codec_info_video_capabilities_performance_point__to_string_.invoke_string_0(
    self.0,
  )
  value
}

///|
pub fn MediaCodecInfo_VideoCapabilities_PerformancePoint::to_string__available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
pub fn[T : @JniRuntime.JavaObject] MediaCodecInfo_VideoCapabilities_PerformancePoint::cast(
  obj : T,
) -> MediaCodecInfo_VideoCapabilities_PerformancePoint? {
  @JniRuntime.cast(obj.as_jobject())
}
