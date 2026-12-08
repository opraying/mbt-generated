///|
/// A class that supports querying the audio capabilities of a codec.
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.AudioCapabilities>
/// java: android.media.MediaCodecInfo$AudioCapabilities
pub struct MediaCodecInfo_AudioCapabilities(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MediaCodecInfo_AudioCapabilities with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MediaCodecInfo_AudioCapabilities with fn from_jobject(
  obj,
) {
  MediaCodecInfo_AudioCapabilities(obj)
}

///|
pub impl @JniRuntime.JavaObject for MediaCodecInfo_AudioCapabilities with fn static_class_name() {
  Some(b"android/media/MediaCodecInfo$AudioCapabilities")
}

///|
pub impl Eq for MediaCodecInfo_AudioCapabilities with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MediaCodecInfo_AudioCapabilities with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MediaCodecInfo_AudioCapabilities with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MediaCodecInfo_AudioCapabilities with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MediaCodecInfo_AudioCapabilities with Eq::{equal, not_equal}

///|
pub extend MediaCodecInfo_AudioCapabilities with Hash::{hash_combine, hash}

///|
pub extend MediaCodecInfo_AudioCapabilities with Show::{output, to_string}

///|
pub impl @debug.Debug for MediaCodecInfo_AudioCapabilities with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MediaCodecInfo_AudioCapabilities",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MediaCodecInfo_AudioCapabilities with @debug.Debug::{to_repr}

///|
pub(open) trait IsMediaCodecInfo_AudioCapabilities {
  fn as_media_codec_info_audio_capabilities(Self) -> MediaCodecInfo_AudioCapabilities
}

///|
pub impl IsMediaCodecInfo_AudioCapabilities for MediaCodecInfo_AudioCapabilities with fn as_media_codec_info_audio_capabilities(
  self,
) {
  self
}

///|
pub extend MediaCodecInfo_AudioCapabilities with IsMediaCodecInfo_AudioCapabilities::{
  as_media_codec_info_audio_capabilities,
}

///|
pub impl @JavaLang.IsObject for MediaCodecInfo_AudioCapabilities with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MediaCodecInfo_AudioCapabilities with @JavaLang.IsObject::{as_object}

///|
let m_media_codec_info_audio_capabilities__bitrate_range : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCodecInfo$AudioCapabilities", b"getBitrateRange", b"()Landroid/util/Range;",
  false,
)

///|
/// Returns the range of supported bitrates in bits/second.
/// signature: ()Landroid/util/Range<Ljava/lang/Integer;>;
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.AudioCapabilities#getBitrateRange()>
pub fn MediaCodecInfo_AudioCapabilities::bitrate_range(
  self : MediaCodecInfo_AudioCapabilities,
) -> @AndroidUtil.Range[@JavaLang.Integer]? {
  let value = m_media_codec_info_audio_capabilities__bitrate_range.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidUtil.Range::from_jobject(obj))
  }
}

///|
let m_media_codec_info_audio_capabilities__input_channel_count_ranges : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCodecInfo$AudioCapabilities", b"getInputChannelCountRanges",
  b"()[Landroid/util/Range;", false,
)

///|
/// signature: ()[Landroid/util/Range<Ljava/lang/Integer;>;
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.AudioCapabilities#getInputChannelCountRanges()>
pub fn MediaCodecInfo_AudioCapabilities::input_channel_count_ranges(
  self : MediaCodecInfo_AudioCapabilities,
) -> @JniRuntime.JObjectArray[@AndroidUtil.Range[@JavaLang.Integer]] raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_media_codec_info_audio_capabilities__input_channel_count_ranges.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JObjectArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JObjectArray::from_jobject(obj)
  }
}

///|
pub fn MediaCodecInfo_AudioCapabilities::input_channel_count_ranges_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_media_codec_info_audio_capabilities__is_sample_rate_supported : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCodecInfo$AudioCapabilities", b"isSampleRateSupported", b"(I)Z",
  false,
)

///|
/// Query whether the sample rate is supported by the codec.
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.AudioCapabilities#isSampleRateSupported(int)>
pub fn MediaCodecInfo_AudioCapabilities::is_sample_rate_supported(
  self : MediaCodecInfo_AudioCapabilities,
  sample_rate : Int32,
) -> Bool {
  let value = m_media_codec_info_audio_capabilities__is_sample_rate_supported.invoke_bool_i32(
    self.0,
    sample_rate,
  )
  value
}

///|
let m_media_codec_info_audio_capabilities__max_input_channel_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCodecInfo$AudioCapabilities", b"getMaxInputChannelCount",
  b"()I", false,
)

///|
/// Returns the maximum number of input channels supported.
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.AudioCapabilities#getMaxInputChannelCount()>
pub fn MediaCodecInfo_AudioCapabilities::max_input_channel_count(
  self : MediaCodecInfo_AudioCapabilities,
) -> Int32 {
  let value = m_media_codec_info_audio_capabilities__max_input_channel_count.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_media_codec_info_audio_capabilities__min_input_channel_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCodecInfo$AudioCapabilities", b"getMinInputChannelCount",
  b"()I", false,
)

///|
/// Returns the minimum number of input channels supported.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.AudioCapabilities#getMinInputChannelCount()>
pub fn MediaCodecInfo_AudioCapabilities::min_input_channel_count(
  self : MediaCodecInfo_AudioCapabilities,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_media_codec_info_audio_capabilities__min_input_channel_count.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn MediaCodecInfo_AudioCapabilities::min_input_channel_count_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_media_codec_info_audio_capabilities__supported_sample_rate_ranges : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCodecInfo$AudioCapabilities", b"getSupportedSampleRateRanges",
  b"()[Landroid/util/Range;", false,
)

///|
/// Returns the array of supported sample rate ranges.
/// signature: ()[Landroid/util/Range<Ljava/lang/Integer;>;
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.AudioCapabilities#getSupportedSampleRateRanges()>
pub fn MediaCodecInfo_AudioCapabilities::supported_sample_rate_ranges(
  self : MediaCodecInfo_AudioCapabilities,
) -> @JniRuntime.JObjectArray[@AndroidUtil.Range[@JavaLang.Integer]]? {
  let value = m_media_codec_info_audio_capabilities__supported_sample_rate_ranges.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_media_codec_info_audio_capabilities__supported_sample_rates : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCodecInfo$AudioCapabilities", b"getSupportedSampleRates",
  b"()[I", false,
)

///|
/// Returns the array of supported sample rates if the codec supports only discrete values.
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.AudioCapabilities#getSupportedSampleRates()>
pub fn MediaCodecInfo_AudioCapabilities::supported_sample_rates(
  self : MediaCodecInfo_AudioCapabilities,
) -> @JniRuntime.JIntArray? {
  let value = m_media_codec_info_audio_capabilities__supported_sample_rates.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JIntArray::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] MediaCodecInfo_AudioCapabilities::cast(
  obj : T,
) -> MediaCodecInfo_AudioCapabilities? {
  @JniRuntime.cast(obj.as_jobject())
}
