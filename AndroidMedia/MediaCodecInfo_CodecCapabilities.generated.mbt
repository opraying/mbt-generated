///|
/// Encapsulates the capabilities of a given codec component.
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecCapabilities>
/// java: android.media.MediaCodecInfo$CodecCapabilities
pub struct MediaCodecInfo_CodecCapabilities(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MediaCodecInfo_CodecCapabilities with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MediaCodecInfo_CodecCapabilities with fn from_jobject(
  obj,
) {
  MediaCodecInfo_CodecCapabilities(obj)
}

///|
pub impl @JniRuntime.JavaObject for MediaCodecInfo_CodecCapabilities with fn static_class_name() {
  Some(b"android/media/MediaCodecInfo$CodecCapabilities")
}

///|
pub impl Eq for MediaCodecInfo_CodecCapabilities with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MediaCodecInfo_CodecCapabilities with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MediaCodecInfo_CodecCapabilities with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MediaCodecInfo_CodecCapabilities with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MediaCodecInfo_CodecCapabilities with Eq::{equal, not_equal}

///|
pub extend MediaCodecInfo_CodecCapabilities with Hash::{hash_combine, hash}

///|
pub extend MediaCodecInfo_CodecCapabilities with Show::{output, to_string}

///|
pub impl @debug.Debug for MediaCodecInfo_CodecCapabilities with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MediaCodecInfo_CodecCapabilities",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MediaCodecInfo_CodecCapabilities with @debug.Debug::{to_repr}

///|
pub(open) trait IsMediaCodecInfo_CodecCapabilities {
  fn as_media_codec_info_codec_capabilities(Self) -> MediaCodecInfo_CodecCapabilities
}

///|
pub impl IsMediaCodecInfo_CodecCapabilities for MediaCodecInfo_CodecCapabilities with fn as_media_codec_info_codec_capabilities(
  self,
) {
  self
}

///|
pub extend MediaCodecInfo_CodecCapabilities with IsMediaCodecInfo_CodecCapabilities::{
  as_media_codec_info_codec_capabilities,
}

///|
pub impl @JavaLang.IsObject for MediaCodecInfo_CodecCapabilities with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MediaCodecInfo_CodecCapabilities with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecCapabilities#COLOR_Format12bitRGB444>
pub const MediaCodecInfo_CodecCapabilities_COLOR_Format12bitRGB444 : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecCapabilities#COLOR_Format16bitARGB1555>
pub const MediaCodecInfo_CodecCapabilities_COLOR_Format16bitARGB1555 : Int32 = 5

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecCapabilities#COLOR_Format16bitARGB4444>
pub const MediaCodecInfo_CodecCapabilities_COLOR_Format16bitARGB4444 : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecCapabilities#COLOR_Format16bitBGR565>
pub const MediaCodecInfo_CodecCapabilities_COLOR_Format16bitBGR565 : Int32 = 7

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecCapabilities#COLOR_Format16bitRGB565>
pub const MediaCodecInfo_CodecCapabilities_COLOR_Format16bitRGB565 : Int32 = 6

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecCapabilities#COLOR_Format18BitBGR666>
pub const MediaCodecInfo_CodecCapabilities_COLOR_Format18BitBGR666 : Int32 = 41

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecCapabilities#COLOR_Format18bitARGB1665>
pub const MediaCodecInfo_CodecCapabilities_COLOR_Format18bitARGB1665 : Int32 = 9

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecCapabilities#COLOR_Format18bitRGB666>
pub const MediaCodecInfo_CodecCapabilities_COLOR_Format18bitRGB666 : Int32 = 8

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecCapabilities#COLOR_Format19bitARGB1666>
pub const MediaCodecInfo_CodecCapabilities_COLOR_Format19bitARGB1666 : Int32 = 10

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecCapabilities#COLOR_Format24BitABGR6666>
pub const MediaCodecInfo_CodecCapabilities_COLOR_Format24BitABGR6666 : Int32 = 43

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecCapabilities#COLOR_Format24BitARGB6666>
pub const MediaCodecInfo_CodecCapabilities_COLOR_Format24BitARGB6666 : Int32 = 42

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecCapabilities#COLOR_Format24bitARGB1887>
pub const MediaCodecInfo_CodecCapabilities_COLOR_Format24bitARGB1887 : Int32 = 13

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecCapabilities#COLOR_Format24bitBGR888>
pub const MediaCodecInfo_CodecCapabilities_COLOR_Format24bitBGR888 : Int32 = 12

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecCapabilities#COLOR_Format24bitRGB888>
pub const MediaCodecInfo_CodecCapabilities_COLOR_Format24bitRGB888 : Int32 = 11

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecCapabilities#COLOR_Format25bitARGB1888>
pub const MediaCodecInfo_CodecCapabilities_COLOR_Format25bitARGB1888 : Int32 = 14

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecCapabilities#COLOR_Format32bitABGR2101010>
pub const MediaCodecInfo_CodecCapabilities_COLOR_Format32bitABGR2101010 : Int32 = 2130750114

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecCapabilities#COLOR_Format32bitABGR8888>
pub const MediaCodecInfo_CodecCapabilities_COLOR_Format32bitABGR8888 : Int32 = 2130747392

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecCapabilities#COLOR_Format32bitARGB8888>
pub const MediaCodecInfo_CodecCapabilities_COLOR_Format32bitARGB8888 : Int32 = 16

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecCapabilities#COLOR_Format32bitBGRA8888>
pub const MediaCodecInfo_CodecCapabilities_COLOR_Format32bitBGRA8888 : Int32 = 15

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecCapabilities#COLOR_Format64bitABGRFloat>
pub const MediaCodecInfo_CodecCapabilities_COLOR_Format64bitABGRFloat : Int32 = 2130710294

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecCapabilities#COLOR_Format8bitRGB332>
pub const MediaCodecInfo_CodecCapabilities_COLOR_Format8bitRGB332 : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecCapabilities#COLOR_FormatCbYCrY>
pub const MediaCodecInfo_CodecCapabilities_COLOR_FormatCbYCrY : Int32 = 27

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecCapabilities#COLOR_FormatCrYCbY>
pub const MediaCodecInfo_CodecCapabilities_COLOR_FormatCrYCbY : Int32 = 28

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecCapabilities#COLOR_FormatL16>
pub const MediaCodecInfo_CodecCapabilities_COLOR_FormatL16 : Int32 = 36

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecCapabilities#COLOR_FormatL2>
pub const MediaCodecInfo_CodecCapabilities_COLOR_FormatL2 : Int32 = 33

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecCapabilities#COLOR_FormatL24>
pub const MediaCodecInfo_CodecCapabilities_COLOR_FormatL24 : Int32 = 37

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecCapabilities#COLOR_FormatL32>
pub const MediaCodecInfo_CodecCapabilities_COLOR_FormatL32 : Int32 = 38

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecCapabilities#COLOR_FormatL4>
pub const MediaCodecInfo_CodecCapabilities_COLOR_FormatL4 : Int32 = 34

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecCapabilities#COLOR_FormatL8>
pub const MediaCodecInfo_CodecCapabilities_COLOR_FormatL8 : Int32 = 35

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecCapabilities#COLOR_FormatMonochrome>
pub const MediaCodecInfo_CodecCapabilities_COLOR_FormatMonochrome : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecCapabilities#COLOR_FormatRGBAFlexible>
pub const MediaCodecInfo_CodecCapabilities_COLOR_FormatRGBAFlexible : Int32 = 2134288520

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecCapabilities#COLOR_FormatRGBFlexible>
pub const MediaCodecInfo_CodecCapabilities_COLOR_FormatRGBFlexible : Int32 = 2134292616

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecCapabilities#COLOR_FormatRawBayer10bit>
pub const MediaCodecInfo_CodecCapabilities_COLOR_FormatRawBayer10bit : Int32 = 31

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecCapabilities#COLOR_FormatRawBayer8bit>
pub const MediaCodecInfo_CodecCapabilities_COLOR_FormatRawBayer8bit : Int32 = 30

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecCapabilities#COLOR_FormatRawBayer8bitcompressed>
pub const MediaCodecInfo_CodecCapabilities_COLOR_FormatRawBayer8bitcompressed : Int32 = 32

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecCapabilities#COLOR_FormatSurface>
pub const MediaCodecInfo_CodecCapabilities_COLOR_FormatSurface : Int32 = 2130708361

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecCapabilities#COLOR_FormatYCbYCr>
pub const MediaCodecInfo_CodecCapabilities_COLOR_FormatYCbYCr : Int32 = 25

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecCapabilities#COLOR_FormatYCrYCb>
pub const MediaCodecInfo_CodecCapabilities_COLOR_FormatYCrYCb : Int32 = 26

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecCapabilities#COLOR_FormatYUV411PackedPlanar>
pub const MediaCodecInfo_CodecCapabilities_COLOR_FormatYUV411PackedPlanar : Int32 = 18

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecCapabilities#COLOR_FormatYUV411Planar>
pub const MediaCodecInfo_CodecCapabilities_COLOR_FormatYUV411Planar : Int32 = 17

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecCapabilities#COLOR_FormatYUV420Flexible>
pub const MediaCodecInfo_CodecCapabilities_COLOR_FormatYUV420Flexible : Int32 = 2135033992

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecCapabilities#COLOR_FormatYUV420PackedPlanar>
pub const MediaCodecInfo_CodecCapabilities_COLOR_FormatYUV420PackedPlanar : Int32 = 20

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecCapabilities#COLOR_FormatYUV420PackedSemiPlanar>
pub const MediaCodecInfo_CodecCapabilities_COLOR_FormatYUV420PackedSemiPlanar : Int32 = 39

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecCapabilities#COLOR_FormatYUV420Planar>
pub const MediaCodecInfo_CodecCapabilities_COLOR_FormatYUV420Planar : Int32 = 19

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecCapabilities#COLOR_FormatYUV420SemiPlanar>
pub const MediaCodecInfo_CodecCapabilities_COLOR_FormatYUV420SemiPlanar : Int32 = 21

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecCapabilities#COLOR_FormatYUV422Flexible>
pub const MediaCodecInfo_CodecCapabilities_COLOR_FormatYUV422Flexible : Int32 = 2135042184

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecCapabilities#COLOR_FormatYUV422PackedPlanar>
pub const MediaCodecInfo_CodecCapabilities_COLOR_FormatYUV422PackedPlanar : Int32 = 23

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecCapabilities#COLOR_FormatYUV422PackedSemiPlanar>
pub const MediaCodecInfo_CodecCapabilities_COLOR_FormatYUV422PackedSemiPlanar : Int32 = 40

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecCapabilities#COLOR_FormatYUV422Planar>
pub const MediaCodecInfo_CodecCapabilities_COLOR_FormatYUV422Planar : Int32 = 22

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecCapabilities#COLOR_FormatYUV422SemiPlanar>
pub const MediaCodecInfo_CodecCapabilities_COLOR_FormatYUV422SemiPlanar : Int32 = 24

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecCapabilities#COLOR_FormatYUV444Flexible>
pub const MediaCodecInfo_CodecCapabilities_COLOR_FormatYUV444Flexible : Int32 = 2135181448

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecCapabilities#COLOR_FormatYUV444Interleaved>
pub const MediaCodecInfo_CodecCapabilities_COLOR_FormatYUV444Interleaved : Int32 = 29

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecCapabilities#COLOR_FormatYUVP010>
pub const MediaCodecInfo_CodecCapabilities_COLOR_FormatYUVP010 : Int32 = 54

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecCapabilities#COLOR_QCOM_FormatYUV420SemiPlanar>
pub const MediaCodecInfo_CodecCapabilities_COLOR_QCOM_FormatYUV420SemiPlanar : Int32 = 2141391872

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecCapabilities#COLOR_TI_FormatYUV420PackedSemiPlanar>
pub const MediaCodecInfo_CodecCapabilities_COLOR_TI_FormatYUV420PackedSemiPlanar : Int32 = 2130706688

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecCapabilities#FEATURE_AdaptivePlayback>
pub const MediaCodecInfo_CodecCapabilities_FEATURE_AdaptivePlayback : String = "adaptive-playback"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecCapabilities#FEATURE_DetachedSurface>
pub const MediaCodecInfo_CodecCapabilities_FEATURE_DetachedSurface : String = "detached-surface"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecCapabilities#FEATURE_DynamicColorAspects>
pub const MediaCodecInfo_CodecCapabilities_FEATURE_DynamicColorAspects : String = "dynamic-color-aspects"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecCapabilities#FEATURE_DynamicTimestamp>
pub const MediaCodecInfo_CodecCapabilities_FEATURE_DynamicTimestamp : String = "dynamic-timestamp"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecCapabilities#FEATURE_EncodingStatistics>
pub const MediaCodecInfo_CodecCapabilities_FEATURE_EncodingStatistics : String = "encoding-statistics"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecCapabilities#FEATURE_FrameParsing>
pub const MediaCodecInfo_CodecCapabilities_FEATURE_FrameParsing : String = "frame-parsing"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecCapabilities#FEATURE_HdrEditing>
pub const MediaCodecInfo_CodecCapabilities_FEATURE_HdrEditing : String = "hdr-editing"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecCapabilities#FEATURE_HlgEditing>
pub const MediaCodecInfo_CodecCapabilities_FEATURE_HlgEditing : String = "hlg-editing"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecCapabilities#FEATURE_IntraRefresh>
pub const MediaCodecInfo_CodecCapabilities_FEATURE_IntraRefresh : String = "intra-refresh"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecCapabilities#FEATURE_LowLatency>
pub const MediaCodecInfo_CodecCapabilities_FEATURE_LowLatency : String = "low-latency"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecCapabilities#FEATURE_MultipleFrames>
pub const MediaCodecInfo_CodecCapabilities_FEATURE_MultipleFrames : String = "multiple-frames"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecCapabilities#FEATURE_PartialFrame>
pub const MediaCodecInfo_CodecCapabilities_FEATURE_PartialFrame : String = "partial-frame"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecCapabilities#FEATURE_QpBounds>
pub const MediaCodecInfo_CodecCapabilities_FEATURE_QpBounds : String = "qp-bounds"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecCapabilities#FEATURE_Roi>
pub const MediaCodecInfo_CodecCapabilities_FEATURE_Roi : String = "region-of-interest"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecCapabilities#FEATURE_SecurePlayback>
pub const MediaCodecInfo_CodecCapabilities_FEATURE_SecurePlayback : String = "secure-playback"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecCapabilities#FEATURE_TunneledPlayback>
pub const MediaCodecInfo_CodecCapabilities_FEATURE_TunneledPlayback : String = "tunneled-playback"

///|
let f_media_codec_info_codec_capabilities__color_formats : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/media/MediaCodecInfo$CodecCapabilities", b"colorFormats", b"[I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecCapabilities#colorFormats>
pub fn MediaCodecInfo_CodecCapabilities::get_color_formats(
  self : MediaCodecInfo_CodecCapabilities,
) -> @JniRuntime.JIntArray? {
  match f_media_codec_info_codec_capabilities__color_formats.get_obj(self.0) {
    None => None
    Some(obj) => Some(@JniRuntime.JIntArray::from_jobject(obj))
  }
}

///|
pub fn MediaCodecInfo_CodecCapabilities::set_color_formats(
  self : MediaCodecInfo_CodecCapabilities,
  value : @JniRuntime.JIntArray,
) -> Unit {
  f_media_codec_info_codec_capabilities__color_formats.set_obj(
    self.0,
    Some(value.as_jobject()),
  )
}

///|
let f_media_codec_info_codec_capabilities__profile_levels : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/media/MediaCodecInfo$CodecCapabilities", b"profileLevels", b"[Landroid/media/MediaCodecInfo$CodecProfileLevel;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecCapabilities#profileLevels>
pub fn MediaCodecInfo_CodecCapabilities::get_profile_levels(
  self : MediaCodecInfo_CodecCapabilities,
) -> @JniRuntime.JObjectArray[MediaCodecInfo_CodecProfileLevel]? {
  match f_media_codec_info_codec_capabilities__profile_levels.get_obj(self.0) {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn MediaCodecInfo_CodecCapabilities::set_profile_levels(
  self : MediaCodecInfo_CodecCapabilities,
  value : @JniRuntime.JObjectArray[MediaCodecInfo_CodecProfileLevel],
) -> Unit {
  f_media_codec_info_codec_capabilities__profile_levels.set_obj(
    self.0,
    Some(value.as_jobject()),
  )
}

///|
let m_media_codec_info_codec_capabilities__audio_capabilities : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCodecInfo$CodecCapabilities", b"getAudioCapabilities", b"()Landroid/media/MediaCodecInfo$AudioCapabilities;",
  false,
)

///|
/// Returns the audio capabilities or `null` if this is not an audio codec.
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecCapabilities#getAudioCapabilities()>
pub fn MediaCodecInfo_CodecCapabilities::audio_capabilities(
  self : MediaCodecInfo_CodecCapabilities,
) -> MediaCodecInfo_AudioCapabilities? {
  let value = m_media_codec_info_codec_capabilities__audio_capabilities.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(MediaCodecInfo_AudioCapabilities::from_jobject(obj))
  }
}

///|
let m_media_codec_info_codec_capabilities__create_from_profile_level : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCodecInfo$CodecCapabilities", b"createFromProfileLevel", b"(Ljava/lang/String;II)Landroid/media/MediaCodecInfo$CodecCapabilities;",
  true,
)

///|
/// Retrieve the codec capabilities for a certain `mime type`, profile} and `level`.
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecCapabilities#createFromProfileLevel(java.lang.String,%20int,%20int)>
pub fn MediaCodecInfo_CodecCapabilities::create_from_profile_level(
  mime : String,
  profile : Int32,
  level : Int32,
) -> MediaCodecInfo_CodecCapabilities? {
  let args = m_media_codec_info_codec_capabilities__create_from_profile_level.borrow_args(
    3,
  )
  args.set_string(0, mime)
  args.set_i32(1, profile)
  args.set_i32(2, level)
  let value = m_media_codec_info_codec_capabilities__create_from_profile_level.invoke_static_obj(
    args,
  )
  args.drop_locals()
  m_media_codec_info_codec_capabilities__create_from_profile_level.release_args()
  match value {
    None => None
    Some(obj) => Some(MediaCodecInfo_CodecCapabilities::from_jobject(obj))
  }
}

///|
let m_media_codec_info_codec_capabilities__default_format : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCodecInfo$CodecCapabilities", b"getDefaultFormat", b"()Landroid/media/MediaFormat;",
  false,
)

///|
/// Returns a MediaFormat object with default values for configurations that have defaults.
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecCapabilities#getDefaultFormat()>
pub fn MediaCodecInfo_CodecCapabilities::default_format(
  self : MediaCodecInfo_CodecCapabilities,
) -> MediaFormat? {
  let value = m_media_codec_info_codec_capabilities__default_format.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(MediaFormat::from_jobject(obj))
  }
}

///|
let m_media_codec_info_codec_capabilities__encoder_capabilities : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCodecInfo$CodecCapabilities", b"getEncoderCapabilities", b"()Landroid/media/MediaCodecInfo$EncoderCapabilities;",
  false,
)

///|
/// Returns the encoding capabilities or `null` if this is not an encoder.
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecCapabilities#getEncoderCapabilities()>
pub fn MediaCodecInfo_CodecCapabilities::encoder_capabilities(
  self : MediaCodecInfo_CodecCapabilities,
) -> MediaCodecInfo_EncoderCapabilities? {
  let value = m_media_codec_info_codec_capabilities__encoder_capabilities.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(MediaCodecInfo_EncoderCapabilities::from_jobject(obj))
  }
}

///|
let m_media_codec_info_codec_capabilities__is_feature_required : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCodecInfo$CodecCapabilities", b"isFeatureRequired", b"(Ljava/lang/String;)Z",
  false,
)

///|
/// Query codec feature requirements.
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecCapabilities#isFeatureRequired(java.lang.String)>
pub fn MediaCodecInfo_CodecCapabilities::is_feature_required(
  self : MediaCodecInfo_CodecCapabilities,
  name : String,
) -> Bool {
  let args = m_media_codec_info_codec_capabilities__is_feature_required.borrow_args(
    1,
  )
  args.set_string(0, name)
  let value = m_media_codec_info_codec_capabilities__is_feature_required.invoke_bool(
    self.0,
    args,
  )
  args.drop_locals()
  m_media_codec_info_codec_capabilities__is_feature_required.release_args()
  value
}

///|
let m_media_codec_info_codec_capabilities__is_feature_supported : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCodecInfo$CodecCapabilities", b"isFeatureSupported", b"(Ljava/lang/String;)Z",
  false,
)

///|
/// Query codec feature capabilities.
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecCapabilities#isFeatureSupported(java.lang.String)>
pub fn MediaCodecInfo_CodecCapabilities::is_feature_supported(
  self : MediaCodecInfo_CodecCapabilities,
  name : String,
) -> Bool {
  let args = m_media_codec_info_codec_capabilities__is_feature_supported.borrow_args(
    1,
  )
  args.set_string(0, name)
  let value = m_media_codec_info_codec_capabilities__is_feature_supported.invoke_bool(
    self.0,
    args,
  )
  args.drop_locals()
  m_media_codec_info_codec_capabilities__is_feature_supported.release_args()
  value
}

///|
let m_media_codec_info_codec_capabilities__is_format_supported : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCodecInfo$CodecCapabilities", b"isFormatSupported", b"(Landroid/media/MediaFormat;)Z",
  false,
)

///|
/// Query whether codec supports a given `MediaFormat`.
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecCapabilities#isFormatSupported(android.media.MediaFormat)>
pub fn[T : IsMediaFormat] MediaCodecInfo_CodecCapabilities::is_format_supported(
  self : MediaCodecInfo_CodecCapabilities,
  format : T,
) -> Bool {
  let value = m_media_codec_info_codec_capabilities__is_format_supported.invoke_bool_obj(
    self.0,
    format.as_media_format().as_jobject(),
  )
  value
}

///|
let m_media_codec_info_codec_capabilities__max_supported_instances : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCodecInfo$CodecCapabilities", b"getMaxSupportedInstances",
  b"()I", false,
)

///|
/// Returns the max number of the supported concurrent codec instances.
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecCapabilities#getMaxSupportedInstances()>
pub fn MediaCodecInfo_CodecCapabilities::max_supported_instances(
  self : MediaCodecInfo_CodecCapabilities,
) -> Int32 {
  let value = m_media_codec_info_codec_capabilities__max_supported_instances.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_media_codec_info_codec_capabilities__mime_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCodecInfo$CodecCapabilities", b"getMimeType", b"()Ljava/lang/String;",
  false,
)

///|
/// Returns the mime type for which this codec-capability object was created.
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecCapabilities#getMimeType()>
pub fn MediaCodecInfo_CodecCapabilities::mime_type(
  self : MediaCodecInfo_CodecCapabilities,
) -> String? {
  let value = m_media_codec_info_codec_capabilities__mime_type.invoke_string_0(
    self.0,
  )
  value
}

///|
let m_media_codec_info_codec_capabilities__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCodecInfo$CodecCapabilities", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecCapabilities#CodecCapabilities()>
pub fn MediaCodecInfo_CodecCapabilities::new() -> MediaCodecInfo_CodecCapabilities {
  let made = m_media_codec_info_codec_capabilities__new.invoke_new_0()
  match made {
    Some(obj) => MediaCodecInfo_CodecCapabilities::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      MediaCodecInfo_CodecCapabilities::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_media_codec_info_codec_capabilities__video_capabilities : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCodecInfo$CodecCapabilities", b"getVideoCapabilities", b"()Landroid/media/MediaCodecInfo$VideoCapabilities;",
  false,
)

///|
/// Returns the video capabilities or `null` if this is not a video codec.
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecCapabilities#getVideoCapabilities()>
pub fn MediaCodecInfo_CodecCapabilities::video_capabilities(
  self : MediaCodecInfo_CodecCapabilities,
) -> MediaCodecInfo_VideoCapabilities? {
  let value = m_media_codec_info_codec_capabilities__video_capabilities.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(MediaCodecInfo_VideoCapabilities::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] MediaCodecInfo_CodecCapabilities::cast(
  obj : T,
) -> MediaCodecInfo_CodecCapabilities? {
  @JniRuntime.cast(obj.as_jobject())
}
