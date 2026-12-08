///|
/// A class that supports querying the video capabilities of a codec.
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.VideoCapabilities>
/// java: android.media.MediaCodecInfo$VideoCapabilities
pub struct MediaCodecInfo_VideoCapabilities(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MediaCodecInfo_VideoCapabilities with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MediaCodecInfo_VideoCapabilities with fn from_jobject(
  obj,
) {
  MediaCodecInfo_VideoCapabilities(obj)
}

///|
pub impl @JniRuntime.JavaObject for MediaCodecInfo_VideoCapabilities with fn static_class_name() {
  Some(b"android/media/MediaCodecInfo$VideoCapabilities")
}

///|
pub impl Eq for MediaCodecInfo_VideoCapabilities with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MediaCodecInfo_VideoCapabilities with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MediaCodecInfo_VideoCapabilities with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MediaCodecInfo_VideoCapabilities with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MediaCodecInfo_VideoCapabilities with Eq::{equal, not_equal}

///|
pub extend MediaCodecInfo_VideoCapabilities with Hash::{hash_combine, hash}

///|
pub extend MediaCodecInfo_VideoCapabilities with Show::{output, to_string}

///|
pub impl @debug.Debug for MediaCodecInfo_VideoCapabilities with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MediaCodecInfo_VideoCapabilities",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MediaCodecInfo_VideoCapabilities with @debug.Debug::{to_repr}

///|
pub(open) trait IsMediaCodecInfo_VideoCapabilities {
  fn as_media_codec_info_video_capabilities(Self) -> MediaCodecInfo_VideoCapabilities
}

///|
pub impl IsMediaCodecInfo_VideoCapabilities for MediaCodecInfo_VideoCapabilities with fn as_media_codec_info_video_capabilities(
  self,
) {
  self
}

///|
pub extend MediaCodecInfo_VideoCapabilities with IsMediaCodecInfo_VideoCapabilities::{
  as_media_codec_info_video_capabilities,
}

///|
pub impl @JavaLang.IsObject for MediaCodecInfo_VideoCapabilities with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MediaCodecInfo_VideoCapabilities with @JavaLang.IsObject::{as_object}

///|
let m_media_codec_info_video_capabilities__are_size_and_rate_supported : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCodecInfo$VideoCapabilities", b"areSizeAndRateSupported",
  b"(IID)Z", false,
)

///|
/// Returns whether a given video size (`width` and `height`) and `frameRate` combination is supported.
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.VideoCapabilities#areSizeAndRateSupported(int,%20int,%20double)>
pub fn MediaCodecInfo_VideoCapabilities::are_size_and_rate_supported(
  self : MediaCodecInfo_VideoCapabilities,
  width : Int32,
  height : Int32,
  frame_rate : Double,
) -> Bool {
  let args = m_media_codec_info_video_capabilities__are_size_and_rate_supported.borrow_args(
    3,
  )
  args.set_i32(0, width)
  args.set_i32(1, height)
  args.set_f64(2, frame_rate)
  let value = m_media_codec_info_video_capabilities__are_size_and_rate_supported.invoke_bool(
    self.0,
    args,
  )
  m_media_codec_info_video_capabilities__are_size_and_rate_supported.release_args()
  value
}

///|
let m_media_codec_info_video_capabilities__bitrate_range : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCodecInfo$VideoCapabilities", b"getBitrateRange", b"()Landroid/util/Range;",
  false,
)

///|
/// Returns the range of supported bitrates in bits/second.
/// signature: ()Landroid/util/Range<Ljava/lang/Integer;>;
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.VideoCapabilities#getBitrateRange()>
pub fn MediaCodecInfo_VideoCapabilities::bitrate_range(
  self : MediaCodecInfo_VideoCapabilities,
) -> @AndroidUtil.Range[@JavaLang.Integer]? {
  let value = m_media_codec_info_video_capabilities__bitrate_range.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidUtil.Range::from_jobject(obj))
  }
}

///|
let m_media_codec_info_video_capabilities__get_achievable_frame_rates_for : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCodecInfo$VideoCapabilities", b"getAchievableFrameRatesFor",
  b"(II)Landroid/util/Range;", false,
)

///|
/// Returns the range of achievable video frame rates for a video size.
/// signature: (II)Landroid/util/Range<Ljava/lang/Double;>;
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.VideoCapabilities#getAchievableFrameRatesFor(int,%20int)>
pub fn MediaCodecInfo_VideoCapabilities::get_achievable_frame_rates_for(
  self : MediaCodecInfo_VideoCapabilities,
  width : Int32,
  height : Int32,
) -> @AndroidUtil.Range[@JavaLang.JDouble]? {
  let value = m_media_codec_info_video_capabilities__get_achievable_frame_rates_for.invoke_obj_i32_i32(
    self.0,
    width,
    height,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidUtil.Range::from_jobject(obj))
  }
}

///|
let m_media_codec_info_video_capabilities__get_supported_frame_rates_for : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCodecInfo$VideoCapabilities", b"getSupportedFrameRatesFor",
  b"(II)Landroid/util/Range;", false,
)

///|
/// Returns the range of supported video frame rates for a video size.
/// signature: (II)Landroid/util/Range<Ljava/lang/Double;>;
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.VideoCapabilities#getSupportedFrameRatesFor(int,%20int)>
pub fn MediaCodecInfo_VideoCapabilities::get_supported_frame_rates_for(
  self : MediaCodecInfo_VideoCapabilities,
  width : Int32,
  height : Int32,
) -> @AndroidUtil.Range[@JavaLang.JDouble]? {
  let value = m_media_codec_info_video_capabilities__get_supported_frame_rates_for.invoke_obj_i32_i32(
    self.0,
    width,
    height,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidUtil.Range::from_jobject(obj))
  }
}

///|
let m_media_codec_info_video_capabilities__get_supported_heights_for : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCodecInfo$VideoCapabilities", b"getSupportedHeightsFor", b"(I)Landroid/util/Range;",
  false,
)

///|
/// Returns the range of supported video heights for a video width
/// signature: (I)Landroid/util/Range<Ljava/lang/Integer;>;
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.VideoCapabilities#getSupportedHeightsFor(int)>
pub fn MediaCodecInfo_VideoCapabilities::get_supported_heights_for(
  self : MediaCodecInfo_VideoCapabilities,
  width : Int32,
) -> @AndroidUtil.Range[@JavaLang.Integer]? {
  let value = m_media_codec_info_video_capabilities__get_supported_heights_for.invoke_obj_i32(
    self.0,
    width,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidUtil.Range::from_jobject(obj))
  }
}

///|
let m_media_codec_info_video_capabilities__get_supported_widths_for : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCodecInfo$VideoCapabilities", b"getSupportedWidthsFor", b"(I)Landroid/util/Range;",
  false,
)

///|
/// Returns the range of supported video widths for a video height.
/// signature: (I)Landroid/util/Range<Ljava/lang/Integer;>;
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.VideoCapabilities#getSupportedWidthsFor(int)>
pub fn MediaCodecInfo_VideoCapabilities::get_supported_widths_for(
  self : MediaCodecInfo_VideoCapabilities,
  height : Int32,
) -> @AndroidUtil.Range[@JavaLang.Integer]? {
  let value = m_media_codec_info_video_capabilities__get_supported_widths_for.invoke_obj_i32(
    self.0,
    height,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidUtil.Range::from_jobject(obj))
  }
}

///|
let m_media_codec_info_video_capabilities__height_alignment : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCodecInfo$VideoCapabilities", b"getHeightAlignment", b"()I",
  false,
)

///|
/// Returns the alignment requirement for video height (in pixels).
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.VideoCapabilities#getHeightAlignment()>
pub fn MediaCodecInfo_VideoCapabilities::height_alignment(
  self : MediaCodecInfo_VideoCapabilities,
) -> Int32 {
  let value = m_media_codec_info_video_capabilities__height_alignment.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_media_codec_info_video_capabilities__is_size_supported : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCodecInfo$VideoCapabilities", b"isSizeSupported", b"(II)Z",
  false,
)

///|
/// Returns whether a given video size (`width` and `height`) is supported.
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.VideoCapabilities#isSizeSupported(int,%20int)>
pub fn MediaCodecInfo_VideoCapabilities::is_size_supported(
  self : MediaCodecInfo_VideoCapabilities,
  width : Int32,
  height : Int32,
) -> Bool {
  let args = m_media_codec_info_video_capabilities__is_size_supported.borrow_args(
    2,
  )
  args.set_i32(0, width)
  args.set_i32(1, height)
  let value = m_media_codec_info_video_capabilities__is_size_supported.invoke_bool(
    self.0,
    args,
  )
  m_media_codec_info_video_capabilities__is_size_supported.release_args()
  value
}

///|
let m_media_codec_info_video_capabilities__supported_frame_rates : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCodecInfo$VideoCapabilities", b"getSupportedFrameRates", b"()Landroid/util/Range;",
  false,
)

///|
/// Returns the range of supported frame rates.
/// signature: ()Landroid/util/Range<Ljava/lang/Integer;>;
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.VideoCapabilities#getSupportedFrameRates()>
pub fn MediaCodecInfo_VideoCapabilities::supported_frame_rates(
  self : MediaCodecInfo_VideoCapabilities,
) -> @AndroidUtil.Range[@JavaLang.Integer]? {
  let value = m_media_codec_info_video_capabilities__supported_frame_rates.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidUtil.Range::from_jobject(obj))
  }
}

///|
let m_media_codec_info_video_capabilities__supported_heights : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCodecInfo$VideoCapabilities", b"getSupportedHeights", b"()Landroid/util/Range;",
  false,
)

///|
/// Returns the range of supported video heights.
/// signature: ()Landroid/util/Range<Ljava/lang/Integer;>;
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.VideoCapabilities#getSupportedHeights()>
pub fn MediaCodecInfo_VideoCapabilities::supported_heights(
  self : MediaCodecInfo_VideoCapabilities,
) -> @AndroidUtil.Range[@JavaLang.Integer]? {
  let value = m_media_codec_info_video_capabilities__supported_heights.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidUtil.Range::from_jobject(obj))
  }
}

///|
let m_media_codec_info_video_capabilities__supported_performance_points : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCodecInfo$VideoCapabilities", b"getSupportedPerformancePoints",
  b"()Ljava/util/List;", false,
)

///|
/// Returns the supported performance points.
/// signature: ()Ljava/util/List<Landroid/media/MediaCodecInfo$VideoCapabilities$PerformancePoint;>;
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.VideoCapabilities#getSupportedPerformancePoints()>
pub fn MediaCodecInfo_VideoCapabilities::supported_performance_points(
  self : MediaCodecInfo_VideoCapabilities,
) -> @JavaUtil.List[MediaCodecInfo_VideoCapabilities_PerformancePoint]? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_media_codec_info_video_capabilities__supported_performance_points.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.List::from_jobject(obj))
  }
}

///|
pub fn MediaCodecInfo_VideoCapabilities::supported_performance_points_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_media_codec_info_video_capabilities__supported_widths : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCodecInfo$VideoCapabilities", b"getSupportedWidths", b"()Landroid/util/Range;",
  false,
)

///|
/// Returns the range of supported video widths.
/// signature: ()Landroid/util/Range<Ljava/lang/Integer;>;
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.VideoCapabilities#getSupportedWidths()>
pub fn MediaCodecInfo_VideoCapabilities::supported_widths(
  self : MediaCodecInfo_VideoCapabilities,
) -> @AndroidUtil.Range[@JavaLang.Integer]? {
  let value = m_media_codec_info_video_capabilities__supported_widths.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidUtil.Range::from_jobject(obj))
  }
}

///|
let m_media_codec_info_video_capabilities__width_alignment : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCodecInfo$VideoCapabilities", b"getWidthAlignment", b"()I",
  false,
)

///|
/// Returns the alignment requirement for video width (in pixels).
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.VideoCapabilities#getWidthAlignment()>
pub fn MediaCodecInfo_VideoCapabilities::width_alignment(
  self : MediaCodecInfo_VideoCapabilities,
) -> Int32 {
  let value = m_media_codec_info_video_capabilities__width_alignment.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] MediaCodecInfo_VideoCapabilities::cast(
  obj : T,
) -> MediaCodecInfo_VideoCapabilities? {
  @JniRuntime.cast(obj.as_jobject())
}
