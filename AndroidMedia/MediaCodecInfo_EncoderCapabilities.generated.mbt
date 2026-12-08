///|
/// A class that supports querying the encoding capabilities of a codec.
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.EncoderCapabilities>
/// java: android.media.MediaCodecInfo$EncoderCapabilities
pub struct MediaCodecInfo_EncoderCapabilities(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MediaCodecInfo_EncoderCapabilities with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MediaCodecInfo_EncoderCapabilities with fn from_jobject(
  obj,
) {
  MediaCodecInfo_EncoderCapabilities(obj)
}

///|
pub impl @JniRuntime.JavaObject for MediaCodecInfo_EncoderCapabilities with fn static_class_name() {
  Some(b"android/media/MediaCodecInfo$EncoderCapabilities")
}

///|
pub impl Eq for MediaCodecInfo_EncoderCapabilities with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MediaCodecInfo_EncoderCapabilities with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MediaCodecInfo_EncoderCapabilities with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MediaCodecInfo_EncoderCapabilities with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MediaCodecInfo_EncoderCapabilities with Eq::{equal, not_equal}

///|
pub extend MediaCodecInfo_EncoderCapabilities with Hash::{hash_combine, hash}

///|
pub extend MediaCodecInfo_EncoderCapabilities with Show::{output, to_string}

///|
pub impl @debug.Debug for MediaCodecInfo_EncoderCapabilities with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "MediaCodecInfo_EncoderCapabilities",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MediaCodecInfo_EncoderCapabilities with @debug.Debug::{to_repr}

///|
pub(open) trait IsMediaCodecInfo_EncoderCapabilities {
  fn as_media_codec_info_encoder_capabilities(Self) -> MediaCodecInfo_EncoderCapabilities
}

///|
pub impl IsMediaCodecInfo_EncoderCapabilities for MediaCodecInfo_EncoderCapabilities with fn as_media_codec_info_encoder_capabilities(
  self,
) {
  self
}

///|
pub extend MediaCodecInfo_EncoderCapabilities with IsMediaCodecInfo_EncoderCapabilities::{
  as_media_codec_info_encoder_capabilities,
}

///|
pub impl @JavaLang.IsObject for MediaCodecInfo_EncoderCapabilities with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MediaCodecInfo_EncoderCapabilities with @JavaLang.IsObject::{
  as_object,
}

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.EncoderCapabilities#BITRATE_MODE_CBR>
pub const MediaCodecInfo_EncoderCapabilities_BITRATE_MODE_CBR : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.EncoderCapabilities#BITRATE_MODE_CBR_FD>
pub const MediaCodecInfo_EncoderCapabilities_BITRATE_MODE_CBR_FD : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.EncoderCapabilities#BITRATE_MODE_CQ>
pub const MediaCodecInfo_EncoderCapabilities_BITRATE_MODE_CQ : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.EncoderCapabilities#BITRATE_MODE_VBR>
pub const MediaCodecInfo_EncoderCapabilities_BITRATE_MODE_VBR : Int32 = 1

///|
let m_media_codec_info_encoder_capabilities__complexity_range : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCodecInfo$EncoderCapabilities", b"getComplexityRange", b"()Landroid/util/Range;",
  false,
)

///|
/// Returns the supported range of encoder complexity values.
/// signature: ()Landroid/util/Range<Ljava/lang/Integer;>;
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.EncoderCapabilities#getComplexityRange()>
pub fn MediaCodecInfo_EncoderCapabilities::complexity_range(
  self : MediaCodecInfo_EncoderCapabilities,
) -> @AndroidUtil.Range[@JavaLang.Integer]? {
  let value = m_media_codec_info_encoder_capabilities__complexity_range.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidUtil.Range::from_jobject(obj))
  }
}

///|
let m_media_codec_info_encoder_capabilities__is_bitrate_mode_supported : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCodecInfo$EncoderCapabilities", b"isBitrateModeSupported",
  b"(I)Z", false,
)

///|
/// Query whether a bitrate mode is supported.
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.EncoderCapabilities#isBitrateModeSupported(int)>
pub fn MediaCodecInfo_EncoderCapabilities::is_bitrate_mode_supported(
  self : MediaCodecInfo_EncoderCapabilities,
  mode : Int32,
) -> Bool {
  let value = m_media_codec_info_encoder_capabilities__is_bitrate_mode_supported.invoke_bool_i32(
    self.0,
    mode,
  )
  value
}

///|
let m_media_codec_info_encoder_capabilities__quality_range : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCodecInfo$EncoderCapabilities", b"getQualityRange", b"()Landroid/util/Range;",
  false,
)

///|
/// Returns the supported range of quality values.
/// signature: ()Landroid/util/Range<Ljava/lang/Integer;>;
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.EncoderCapabilities#getQualityRange()>
pub fn MediaCodecInfo_EncoderCapabilities::quality_range(
  self : MediaCodecInfo_EncoderCapabilities,
) -> @AndroidUtil.Range[@JavaLang.Integer]? raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_media_codec_info_encoder_capabilities__quality_range.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidUtil.Range::from_jobject(obj))
  }
}

///|
pub fn MediaCodecInfo_EncoderCapabilities::quality_range_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
pub fn[T : @JniRuntime.JavaObject] MediaCodecInfo_EncoderCapabilities::cast(
  obj : T,
) -> MediaCodecInfo_EncoderCapabilities? {
  @JniRuntime.cast(obj.as_jobject())
}
