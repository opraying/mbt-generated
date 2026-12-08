///|
/// Encapsulates the profiles available for a codec component.
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel>
/// java: android.media.MediaCodecInfo$CodecProfileLevel
pub struct MediaCodecInfo_CodecProfileLevel(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MediaCodecInfo_CodecProfileLevel with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MediaCodecInfo_CodecProfileLevel with fn from_jobject(
  obj,
) {
  MediaCodecInfo_CodecProfileLevel(obj)
}

///|
pub impl @JniRuntime.JavaObject for MediaCodecInfo_CodecProfileLevel with fn static_class_name() {
  Some(b"android/media/MediaCodecInfo$CodecProfileLevel")
}

///|
pub impl Eq for MediaCodecInfo_CodecProfileLevel with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MediaCodecInfo_CodecProfileLevel with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MediaCodecInfo_CodecProfileLevel with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MediaCodecInfo_CodecProfileLevel with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MediaCodecInfo_CodecProfileLevel with Eq::{equal, not_equal}

///|
pub extend MediaCodecInfo_CodecProfileLevel with Hash::{hash_combine, hash}

///|
pub extend MediaCodecInfo_CodecProfileLevel with Show::{output, to_string}

///|
pub impl @debug.Debug for MediaCodecInfo_CodecProfileLevel with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MediaCodecInfo_CodecProfileLevel",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MediaCodecInfo_CodecProfileLevel with @debug.Debug::{to_repr}

///|
pub(open) trait IsMediaCodecInfo_CodecProfileLevel {
  fn as_media_codec_info_codec_profile_level(Self) -> MediaCodecInfo_CodecProfileLevel
}

///|
pub impl IsMediaCodecInfo_CodecProfileLevel for MediaCodecInfo_CodecProfileLevel with fn as_media_codec_info_codec_profile_level(
  self,
) {
  self
}

///|
pub extend MediaCodecInfo_CodecProfileLevel with IsMediaCodecInfo_CodecProfileLevel::{
  as_media_codec_info_codec_profile_level,
}

///|
pub impl @JavaLang.IsObject for MediaCodecInfo_CodecProfileLevel with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MediaCodecInfo_CodecProfileLevel with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#AACObjectELD>
pub const MediaCodecInfo_CodecProfileLevel_AACObjectELD : Int32 = 39

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#AACObjectERLC>
pub const MediaCodecInfo_CodecProfileLevel_AACObjectERLC : Int32 = 17

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#AACObjectERScalable>
pub const MediaCodecInfo_CodecProfileLevel_AACObjectERScalable : Int32 = 20

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#AACObjectHE>
pub const MediaCodecInfo_CodecProfileLevel_AACObjectHE : Int32 = 5

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#AACObjectHE_PS>
pub const MediaCodecInfo_CodecProfileLevel_AACObjectHE_PS : Int32 = 29

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#AACObjectLC>
pub const MediaCodecInfo_CodecProfileLevel_AACObjectLC : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#AACObjectLD>
pub const MediaCodecInfo_CodecProfileLevel_AACObjectLD : Int32 = 23

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#AACObjectLTP>
pub const MediaCodecInfo_CodecProfileLevel_AACObjectLTP : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#AACObjectMain>
pub const MediaCodecInfo_CodecProfileLevel_AACObjectMain : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#AACObjectSSR>
pub const MediaCodecInfo_CodecProfileLevel_AACObjectSSR : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#AACObjectScalable>
pub const MediaCodecInfo_CodecProfileLevel_AACObjectScalable : Int32 = 6

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#AACObjectXHE>
pub const MediaCodecInfo_CodecProfileLevel_AACObjectXHE : Int32 = 42

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#AC4Level0>
pub const MediaCodecInfo_CodecProfileLevel_AC4Level0 : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#AC4Level1>
pub const MediaCodecInfo_CodecProfileLevel_AC4Level1 : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#AC4Level2>
pub const MediaCodecInfo_CodecProfileLevel_AC4Level2 : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#AC4Level3>
pub const MediaCodecInfo_CodecProfileLevel_AC4Level3 : Int32 = 8

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#AC4Level4>
pub const MediaCodecInfo_CodecProfileLevel_AC4Level4 : Int32 = 16

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#AC4Profile00>
pub const MediaCodecInfo_CodecProfileLevel_AC4Profile00 : Int32 = 257

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#AC4Profile10>
pub const MediaCodecInfo_CodecProfileLevel_AC4Profile10 : Int32 = 513

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#AC4Profile11>
pub const MediaCodecInfo_CodecProfileLevel_AC4Profile11 : Int32 = 514

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#AC4Profile21>
pub const MediaCodecInfo_CodecProfileLevel_AC4Profile21 : Int32 = 1026

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#AC4Profile22>
pub const MediaCodecInfo_CodecProfileLevel_AC4Profile22 : Int32 = 1028

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#AV1Level2>
pub const MediaCodecInfo_CodecProfileLevel_AV1Level2 : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#AV1Level21>
pub const MediaCodecInfo_CodecProfileLevel_AV1Level21 : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#AV1Level22>
pub const MediaCodecInfo_CodecProfileLevel_AV1Level22 : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#AV1Level23>
pub const MediaCodecInfo_CodecProfileLevel_AV1Level23 : Int32 = 8

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#AV1Level3>
pub const MediaCodecInfo_CodecProfileLevel_AV1Level3 : Int32 = 16

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#AV1Level31>
pub const MediaCodecInfo_CodecProfileLevel_AV1Level31 : Int32 = 32

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#AV1Level32>
pub const MediaCodecInfo_CodecProfileLevel_AV1Level32 : Int32 = 64

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#AV1Level33>
pub const MediaCodecInfo_CodecProfileLevel_AV1Level33 : Int32 = 128

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#AV1Level4>
pub const MediaCodecInfo_CodecProfileLevel_AV1Level4 : Int32 = 256

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#AV1Level41>
pub const MediaCodecInfo_CodecProfileLevel_AV1Level41 : Int32 = 512

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#AV1Level42>
pub const MediaCodecInfo_CodecProfileLevel_AV1Level42 : Int32 = 1024

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#AV1Level43>
pub const MediaCodecInfo_CodecProfileLevel_AV1Level43 : Int32 = 2048

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#AV1Level5>
pub const MediaCodecInfo_CodecProfileLevel_AV1Level5 : Int32 = 4096

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#AV1Level51>
pub const MediaCodecInfo_CodecProfileLevel_AV1Level51 : Int32 = 8192

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#AV1Level52>
pub const MediaCodecInfo_CodecProfileLevel_AV1Level52 : Int32 = 16384

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#AV1Level53>
pub const MediaCodecInfo_CodecProfileLevel_AV1Level53 : Int32 = 32768

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#AV1Level6>
pub const MediaCodecInfo_CodecProfileLevel_AV1Level6 : Int32 = 65536

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#AV1Level61>
pub const MediaCodecInfo_CodecProfileLevel_AV1Level61 : Int32 = 131072

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#AV1Level62>
pub const MediaCodecInfo_CodecProfileLevel_AV1Level62 : Int32 = 262144

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#AV1Level63>
pub const MediaCodecInfo_CodecProfileLevel_AV1Level63 : Int32 = 524288

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#AV1Level7>
pub const MediaCodecInfo_CodecProfileLevel_AV1Level7 : Int32 = 1048576

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#AV1Level71>
pub const MediaCodecInfo_CodecProfileLevel_AV1Level71 : Int32 = 2097152

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#AV1Level72>
pub const MediaCodecInfo_CodecProfileLevel_AV1Level72 : Int32 = 4194304

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#AV1Level73>
pub const MediaCodecInfo_CodecProfileLevel_AV1Level73 : Int32 = 8388608

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#AV1ProfileMain10>
pub const MediaCodecInfo_CodecProfileLevel_AV1ProfileMain10 : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#AV1ProfileMain10HDR10>
pub const MediaCodecInfo_CodecProfileLevel_AV1ProfileMain10HDR10 : Int32 = 4096

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#AV1ProfileMain10HDR10Plus>
pub const MediaCodecInfo_CodecProfileLevel_AV1ProfileMain10HDR10Plus : Int32 = 8192

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#AV1ProfileMain8>
pub const MediaCodecInfo_CodecProfileLevel_AV1ProfileMain8 : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#AVCLevel1>
pub const MediaCodecInfo_CodecProfileLevel_AVCLevel1 : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#AVCLevel11>
pub const MediaCodecInfo_CodecProfileLevel_AVCLevel11 : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#AVCLevel12>
pub const MediaCodecInfo_CodecProfileLevel_AVCLevel12 : Int32 = 8

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#AVCLevel13>
pub const MediaCodecInfo_CodecProfileLevel_AVCLevel13 : Int32 = 16

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#AVCLevel1b>
pub const MediaCodecInfo_CodecProfileLevel_AVCLevel1b : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#AVCLevel2>
pub const MediaCodecInfo_CodecProfileLevel_AVCLevel2 : Int32 = 32

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#AVCLevel21>
pub const MediaCodecInfo_CodecProfileLevel_AVCLevel21 : Int32 = 64

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#AVCLevel22>
pub const MediaCodecInfo_CodecProfileLevel_AVCLevel22 : Int32 = 128

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#AVCLevel3>
pub const MediaCodecInfo_CodecProfileLevel_AVCLevel3 : Int32 = 256

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#AVCLevel31>
pub const MediaCodecInfo_CodecProfileLevel_AVCLevel31 : Int32 = 512

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#AVCLevel32>
pub const MediaCodecInfo_CodecProfileLevel_AVCLevel32 : Int32 = 1024

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#AVCLevel4>
pub const MediaCodecInfo_CodecProfileLevel_AVCLevel4 : Int32 = 2048

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#AVCLevel41>
pub const MediaCodecInfo_CodecProfileLevel_AVCLevel41 : Int32 = 4096

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#AVCLevel42>
pub const MediaCodecInfo_CodecProfileLevel_AVCLevel42 : Int32 = 8192

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#AVCLevel5>
pub const MediaCodecInfo_CodecProfileLevel_AVCLevel5 : Int32 = 16384

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#AVCLevel51>
pub const MediaCodecInfo_CodecProfileLevel_AVCLevel51 : Int32 = 32768

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#AVCLevel52>
pub const MediaCodecInfo_CodecProfileLevel_AVCLevel52 : Int32 = 65536

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#AVCLevel6>
pub const MediaCodecInfo_CodecProfileLevel_AVCLevel6 : Int32 = 131072

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#AVCLevel61>
pub const MediaCodecInfo_CodecProfileLevel_AVCLevel61 : Int32 = 262144

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#AVCLevel62>
pub const MediaCodecInfo_CodecProfileLevel_AVCLevel62 : Int32 = 524288

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#AVCProfileBaseline>
pub const MediaCodecInfo_CodecProfileLevel_AVCProfileBaseline : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#AVCProfileConstrainedBaseline>
pub const MediaCodecInfo_CodecProfileLevel_AVCProfileConstrainedBaseline : Int32 = 65536

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#AVCProfileConstrainedHigh>
pub const MediaCodecInfo_CodecProfileLevel_AVCProfileConstrainedHigh : Int32 = 524288

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#AVCProfileExtended>
pub const MediaCodecInfo_CodecProfileLevel_AVCProfileExtended : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#AVCProfileHigh>
pub const MediaCodecInfo_CodecProfileLevel_AVCProfileHigh : Int32 = 8

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#AVCProfileHigh10>
pub const MediaCodecInfo_CodecProfileLevel_AVCProfileHigh10 : Int32 = 16

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#AVCProfileHigh422>
pub const MediaCodecInfo_CodecProfileLevel_AVCProfileHigh422 : Int32 = 32

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#AVCProfileHigh444>
pub const MediaCodecInfo_CodecProfileLevel_AVCProfileHigh444 : Int32 = 64

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#AVCProfileMain>
pub const MediaCodecInfo_CodecProfileLevel_AVCProfileMain : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#DTS_HDProfileHRA>
pub const MediaCodecInfo_CodecProfileLevel_DTS_HDProfileHRA : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#DTS_HDProfileLBR>
pub const MediaCodecInfo_CodecProfileLevel_DTS_HDProfileLBR : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#DTS_HDProfileMA>
pub const MediaCodecInfo_CodecProfileLevel_DTS_HDProfileMA : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#DTS_UHDProfileP1>
pub const MediaCodecInfo_CodecProfileLevel_DTS_UHDProfileP1 : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#DTS_UHDProfileP2>
pub const MediaCodecInfo_CodecProfileLevel_DTS_UHDProfileP2 : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#DolbyVisionLevel8k30>
pub const MediaCodecInfo_CodecProfileLevel_DolbyVisionLevel8k30 : Int32 = 1024

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#DolbyVisionLevel8k60>
pub const MediaCodecInfo_CodecProfileLevel_DolbyVisionLevel8k60 : Int32 = 2048

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#DolbyVisionLevelFhd24>
pub const MediaCodecInfo_CodecProfileLevel_DolbyVisionLevelFhd24 : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#DolbyVisionLevelFhd30>
pub const MediaCodecInfo_CodecProfileLevel_DolbyVisionLevelFhd30 : Int32 = 8

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#DolbyVisionLevelFhd60>
pub const MediaCodecInfo_CodecProfileLevel_DolbyVisionLevelFhd60 : Int32 = 16

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#DolbyVisionLevelHd24>
pub const MediaCodecInfo_CodecProfileLevel_DolbyVisionLevelHd24 : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#DolbyVisionLevelHd30>
pub const MediaCodecInfo_CodecProfileLevel_DolbyVisionLevelHd30 : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#DolbyVisionLevelUhd120>
pub const MediaCodecInfo_CodecProfileLevel_DolbyVisionLevelUhd120 : Int32 = 512

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#DolbyVisionLevelUhd24>
pub const MediaCodecInfo_CodecProfileLevel_DolbyVisionLevelUhd24 : Int32 = 32

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#DolbyVisionLevelUhd30>
pub const MediaCodecInfo_CodecProfileLevel_DolbyVisionLevelUhd30 : Int32 = 64

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#DolbyVisionLevelUhd48>
pub const MediaCodecInfo_CodecProfileLevel_DolbyVisionLevelUhd48 : Int32 = 128

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#DolbyVisionLevelUhd60>
pub const MediaCodecInfo_CodecProfileLevel_DolbyVisionLevelUhd60 : Int32 = 256

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#DolbyVisionProfileDvav110>
pub const MediaCodecInfo_CodecProfileLevel_DolbyVisionProfileDvav110 : Int32 = 1024

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#DolbyVisionProfileDvavPen>
pub const MediaCodecInfo_CodecProfileLevel_DolbyVisionProfileDvavPen : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#DolbyVisionProfileDvavPer>
pub const MediaCodecInfo_CodecProfileLevel_DolbyVisionProfileDvavPer : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#DolbyVisionProfileDvavSe>
pub const MediaCodecInfo_CodecProfileLevel_DolbyVisionProfileDvavSe : Int32 = 512

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#DolbyVisionProfileDvheDen>
pub const MediaCodecInfo_CodecProfileLevel_DolbyVisionProfileDvheDen : Int32 = 8

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#DolbyVisionProfileDvheDer>
pub const MediaCodecInfo_CodecProfileLevel_DolbyVisionProfileDvheDer : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#DolbyVisionProfileDvheDtb>
pub const MediaCodecInfo_CodecProfileLevel_DolbyVisionProfileDvheDtb : Int32 = 128

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#DolbyVisionProfileDvheDth>
pub const MediaCodecInfo_CodecProfileLevel_DolbyVisionProfileDvheDth : Int32 = 64

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#DolbyVisionProfileDvheDtr>
pub const MediaCodecInfo_CodecProfileLevel_DolbyVisionProfileDvheDtr : Int32 = 16

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#DolbyVisionProfileDvheSt>
pub const MediaCodecInfo_CodecProfileLevel_DolbyVisionProfileDvheSt : Int32 = 256

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#DolbyVisionProfileDvheStn>
pub const MediaCodecInfo_CodecProfileLevel_DolbyVisionProfileDvheStn : Int32 = 32

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#H263Level10>
pub const MediaCodecInfo_CodecProfileLevel_H263Level10 : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#H263Level20>
pub const MediaCodecInfo_CodecProfileLevel_H263Level20 : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#H263Level30>
pub const MediaCodecInfo_CodecProfileLevel_H263Level30 : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#H263Level40>
pub const MediaCodecInfo_CodecProfileLevel_H263Level40 : Int32 = 8

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#H263Level45>
pub const MediaCodecInfo_CodecProfileLevel_H263Level45 : Int32 = 16

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#H263Level50>
pub const MediaCodecInfo_CodecProfileLevel_H263Level50 : Int32 = 32

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#H263Level60>
pub const MediaCodecInfo_CodecProfileLevel_H263Level60 : Int32 = 64

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#H263Level70>
pub const MediaCodecInfo_CodecProfileLevel_H263Level70 : Int32 = 128

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#H263ProfileBackwardCompatible>
pub const MediaCodecInfo_CodecProfileLevel_H263ProfileBackwardCompatible : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#H263ProfileBaseline>
pub const MediaCodecInfo_CodecProfileLevel_H263ProfileBaseline : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#H263ProfileH320Coding>
pub const MediaCodecInfo_CodecProfileLevel_H263ProfileH320Coding : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#H263ProfileHighCompression>
pub const MediaCodecInfo_CodecProfileLevel_H263ProfileHighCompression : Int32 = 32

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#H263ProfileHighLatency>
pub const MediaCodecInfo_CodecProfileLevel_H263ProfileHighLatency : Int32 = 256

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#H263ProfileISWV2>
pub const MediaCodecInfo_CodecProfileLevel_H263ProfileISWV2 : Int32 = 8

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#H263ProfileISWV3>
pub const MediaCodecInfo_CodecProfileLevel_H263ProfileISWV3 : Int32 = 16

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#H263ProfileInterlace>
pub const MediaCodecInfo_CodecProfileLevel_H263ProfileInterlace : Int32 = 128

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#H263ProfileInternet>
pub const MediaCodecInfo_CodecProfileLevel_H263ProfileInternet : Int32 = 64

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#HEVCHighTierLevel1>
pub const MediaCodecInfo_CodecProfileLevel_HEVCHighTierLevel1 : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#HEVCHighTierLevel2>
pub const MediaCodecInfo_CodecProfileLevel_HEVCHighTierLevel2 : Int32 = 8

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#HEVCHighTierLevel21>
pub const MediaCodecInfo_CodecProfileLevel_HEVCHighTierLevel21 : Int32 = 32

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#HEVCHighTierLevel3>
pub const MediaCodecInfo_CodecProfileLevel_HEVCHighTierLevel3 : Int32 = 128

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#HEVCHighTierLevel31>
pub const MediaCodecInfo_CodecProfileLevel_HEVCHighTierLevel31 : Int32 = 512

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#HEVCHighTierLevel4>
pub const MediaCodecInfo_CodecProfileLevel_HEVCHighTierLevel4 : Int32 = 2048

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#HEVCHighTierLevel41>
pub const MediaCodecInfo_CodecProfileLevel_HEVCHighTierLevel41 : Int32 = 8192

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#HEVCHighTierLevel5>
pub const MediaCodecInfo_CodecProfileLevel_HEVCHighTierLevel5 : Int32 = 32768

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#HEVCHighTierLevel51>
pub const MediaCodecInfo_CodecProfileLevel_HEVCHighTierLevel51 : Int32 = 131072

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#HEVCHighTierLevel52>
pub const MediaCodecInfo_CodecProfileLevel_HEVCHighTierLevel52 : Int32 = 524288

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#HEVCHighTierLevel6>
pub const MediaCodecInfo_CodecProfileLevel_HEVCHighTierLevel6 : Int32 = 2097152

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#HEVCHighTierLevel61>
pub const MediaCodecInfo_CodecProfileLevel_HEVCHighTierLevel61 : Int32 = 8388608

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#HEVCHighTierLevel62>
pub const MediaCodecInfo_CodecProfileLevel_HEVCHighTierLevel62 : Int32 = 33554432

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#HEVCMainTierLevel1>
pub const MediaCodecInfo_CodecProfileLevel_HEVCMainTierLevel1 : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#HEVCMainTierLevel2>
pub const MediaCodecInfo_CodecProfileLevel_HEVCMainTierLevel2 : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#HEVCMainTierLevel21>
pub const MediaCodecInfo_CodecProfileLevel_HEVCMainTierLevel21 : Int32 = 16

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#HEVCMainTierLevel3>
pub const MediaCodecInfo_CodecProfileLevel_HEVCMainTierLevel3 : Int32 = 64

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#HEVCMainTierLevel31>
pub const MediaCodecInfo_CodecProfileLevel_HEVCMainTierLevel31 : Int32 = 256

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#HEVCMainTierLevel4>
pub const MediaCodecInfo_CodecProfileLevel_HEVCMainTierLevel4 : Int32 = 1024

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#HEVCMainTierLevel41>
pub const MediaCodecInfo_CodecProfileLevel_HEVCMainTierLevel41 : Int32 = 4096

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#HEVCMainTierLevel5>
pub const MediaCodecInfo_CodecProfileLevel_HEVCMainTierLevel5 : Int32 = 16384

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#HEVCMainTierLevel51>
pub const MediaCodecInfo_CodecProfileLevel_HEVCMainTierLevel51 : Int32 = 65536

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#HEVCMainTierLevel52>
pub const MediaCodecInfo_CodecProfileLevel_HEVCMainTierLevel52 : Int32 = 262144

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#HEVCMainTierLevel6>
pub const MediaCodecInfo_CodecProfileLevel_HEVCMainTierLevel6 : Int32 = 1048576

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#HEVCMainTierLevel61>
pub const MediaCodecInfo_CodecProfileLevel_HEVCMainTierLevel61 : Int32 = 4194304

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#HEVCMainTierLevel62>
pub const MediaCodecInfo_CodecProfileLevel_HEVCMainTierLevel62 : Int32 = 16777216

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#HEVCProfileMain>
pub const MediaCodecInfo_CodecProfileLevel_HEVCProfileMain : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#HEVCProfileMain10>
pub const MediaCodecInfo_CodecProfileLevel_HEVCProfileMain10 : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#HEVCProfileMain10HDR10>
pub const MediaCodecInfo_CodecProfileLevel_HEVCProfileMain10HDR10 : Int32 = 4096

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#HEVCProfileMain10HDR10Plus>
pub const MediaCodecInfo_CodecProfileLevel_HEVCProfileMain10HDR10Plus : Int32 = 8192

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#HEVCProfileMainStill>
pub const MediaCodecInfo_CodecProfileLevel_HEVCProfileMainStill : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#MPEG2LevelH14>
pub const MediaCodecInfo_CodecProfileLevel_MPEG2LevelH14 : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#MPEG2LevelHL>
pub const MediaCodecInfo_CodecProfileLevel_MPEG2LevelHL : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#MPEG2LevelHP>
pub const MediaCodecInfo_CodecProfileLevel_MPEG2LevelHP : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#MPEG2LevelLL>
pub const MediaCodecInfo_CodecProfileLevel_MPEG2LevelLL : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#MPEG2LevelML>
pub const MediaCodecInfo_CodecProfileLevel_MPEG2LevelML : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#MPEG2Profile422>
pub const MediaCodecInfo_CodecProfileLevel_MPEG2Profile422 : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#MPEG2ProfileHigh>
pub const MediaCodecInfo_CodecProfileLevel_MPEG2ProfileHigh : Int32 = 5

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#MPEG2ProfileMain>
pub const MediaCodecInfo_CodecProfileLevel_MPEG2ProfileMain : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#MPEG2ProfileSNR>
pub const MediaCodecInfo_CodecProfileLevel_MPEG2ProfileSNR : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#MPEG2ProfileSimple>
pub const MediaCodecInfo_CodecProfileLevel_MPEG2ProfileSimple : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#MPEG2ProfileSpatial>
pub const MediaCodecInfo_CodecProfileLevel_MPEG2ProfileSpatial : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#MPEG4Level0>
pub const MediaCodecInfo_CodecProfileLevel_MPEG4Level0 : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#MPEG4Level0b>
pub const MediaCodecInfo_CodecProfileLevel_MPEG4Level0b : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#MPEG4Level1>
pub const MediaCodecInfo_CodecProfileLevel_MPEG4Level1 : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#MPEG4Level2>
pub const MediaCodecInfo_CodecProfileLevel_MPEG4Level2 : Int32 = 8

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#MPEG4Level3>
pub const MediaCodecInfo_CodecProfileLevel_MPEG4Level3 : Int32 = 16

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#MPEG4Level3b>
pub const MediaCodecInfo_CodecProfileLevel_MPEG4Level3b : Int32 = 24

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#MPEG4Level4>
pub const MediaCodecInfo_CodecProfileLevel_MPEG4Level4 : Int32 = 32

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#MPEG4Level4a>
pub const MediaCodecInfo_CodecProfileLevel_MPEG4Level4a : Int32 = 64

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#MPEG4Level5>
pub const MediaCodecInfo_CodecProfileLevel_MPEG4Level5 : Int32 = 128

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#MPEG4Level6>
pub const MediaCodecInfo_CodecProfileLevel_MPEG4Level6 : Int32 = 256

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#MPEG4ProfileAdvancedCoding>
pub const MediaCodecInfo_CodecProfileLevel_MPEG4ProfileAdvancedCoding : Int32 = 4096

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#MPEG4ProfileAdvancedCore>
pub const MediaCodecInfo_CodecProfileLevel_MPEG4ProfileAdvancedCore : Int32 = 8192

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#MPEG4ProfileAdvancedRealTime>
pub const MediaCodecInfo_CodecProfileLevel_MPEG4ProfileAdvancedRealTime : Int32 = 1024

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#MPEG4ProfileAdvancedScalable>
pub const MediaCodecInfo_CodecProfileLevel_MPEG4ProfileAdvancedScalable : Int32 = 16384

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#MPEG4ProfileAdvancedSimple>
pub const MediaCodecInfo_CodecProfileLevel_MPEG4ProfileAdvancedSimple : Int32 = 32768

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#MPEG4ProfileBasicAnimated>
pub const MediaCodecInfo_CodecProfileLevel_MPEG4ProfileBasicAnimated : Int32 = 256

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#MPEG4ProfileCore>
pub const MediaCodecInfo_CodecProfileLevel_MPEG4ProfileCore : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#MPEG4ProfileCoreScalable>
pub const MediaCodecInfo_CodecProfileLevel_MPEG4ProfileCoreScalable : Int32 = 2048

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#MPEG4ProfileHybrid>
pub const MediaCodecInfo_CodecProfileLevel_MPEG4ProfileHybrid : Int32 = 512

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#MPEG4ProfileMain>
pub const MediaCodecInfo_CodecProfileLevel_MPEG4ProfileMain : Int32 = 8

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#MPEG4ProfileNbit>
pub const MediaCodecInfo_CodecProfileLevel_MPEG4ProfileNbit : Int32 = 16

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#MPEG4ProfileScalableTexture>
pub const MediaCodecInfo_CodecProfileLevel_MPEG4ProfileScalableTexture : Int32 = 32

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#MPEG4ProfileSimple>
pub const MediaCodecInfo_CodecProfileLevel_MPEG4ProfileSimple : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#MPEG4ProfileSimpleFBA>
pub const MediaCodecInfo_CodecProfileLevel_MPEG4ProfileSimpleFBA : Int32 = 128

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#MPEG4ProfileSimpleFace>
pub const MediaCodecInfo_CodecProfileLevel_MPEG4ProfileSimpleFace : Int32 = 64

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#MPEG4ProfileSimpleScalable>
pub const MediaCodecInfo_CodecProfileLevel_MPEG4ProfileSimpleScalable : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#VP8Level_Version0>
pub const MediaCodecInfo_CodecProfileLevel_VP8Level_Version0 : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#VP8Level_Version1>
pub const MediaCodecInfo_CodecProfileLevel_VP8Level_Version1 : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#VP8Level_Version2>
pub const MediaCodecInfo_CodecProfileLevel_VP8Level_Version2 : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#VP8Level_Version3>
pub const MediaCodecInfo_CodecProfileLevel_VP8Level_Version3 : Int32 = 8

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#VP8ProfileMain>
pub const MediaCodecInfo_CodecProfileLevel_VP8ProfileMain : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#VP9Level1>
pub const MediaCodecInfo_CodecProfileLevel_VP9Level1 : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#VP9Level11>
pub const MediaCodecInfo_CodecProfileLevel_VP9Level11 : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#VP9Level2>
pub const MediaCodecInfo_CodecProfileLevel_VP9Level2 : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#VP9Level21>
pub const MediaCodecInfo_CodecProfileLevel_VP9Level21 : Int32 = 8

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#VP9Level3>
pub const MediaCodecInfo_CodecProfileLevel_VP9Level3 : Int32 = 16

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#VP9Level31>
pub const MediaCodecInfo_CodecProfileLevel_VP9Level31 : Int32 = 32

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#VP9Level4>
pub const MediaCodecInfo_CodecProfileLevel_VP9Level4 : Int32 = 64

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#VP9Level41>
pub const MediaCodecInfo_CodecProfileLevel_VP9Level41 : Int32 = 128

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#VP9Level5>
pub const MediaCodecInfo_CodecProfileLevel_VP9Level5 : Int32 = 256

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#VP9Level51>
pub const MediaCodecInfo_CodecProfileLevel_VP9Level51 : Int32 = 512

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#VP9Level52>
pub const MediaCodecInfo_CodecProfileLevel_VP9Level52 : Int32 = 1024

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#VP9Level6>
pub const MediaCodecInfo_CodecProfileLevel_VP9Level6 : Int32 = 2048

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#VP9Level61>
pub const MediaCodecInfo_CodecProfileLevel_VP9Level61 : Int32 = 4096

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#VP9Level62>
pub const MediaCodecInfo_CodecProfileLevel_VP9Level62 : Int32 = 8192

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#VP9Profile0>
pub const MediaCodecInfo_CodecProfileLevel_VP9Profile0 : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#VP9Profile1>
pub const MediaCodecInfo_CodecProfileLevel_VP9Profile1 : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#VP9Profile2>
pub const MediaCodecInfo_CodecProfileLevel_VP9Profile2 : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#VP9Profile2HDR>
pub const MediaCodecInfo_CodecProfileLevel_VP9Profile2HDR : Int32 = 4096

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#VP9Profile2HDR10Plus>
pub const MediaCodecInfo_CodecProfileLevel_VP9Profile2HDR10Plus : Int32 = 16384

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#VP9Profile3>
pub const MediaCodecInfo_CodecProfileLevel_VP9Profile3 : Int32 = 8

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#VP9Profile3HDR>
pub const MediaCodecInfo_CodecProfileLevel_VP9Profile3HDR : Int32 = 8192

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#VP9Profile3HDR10Plus>
pub const MediaCodecInfo_CodecProfileLevel_VP9Profile3HDR10Plus : Int32 = 32768

///|
let f_media_codec_info_codec_profile_level__level : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/media/MediaCodecInfo$CodecProfileLevel", b"level", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#level>
pub fn MediaCodecInfo_CodecProfileLevel::get_level(
  self : MediaCodecInfo_CodecProfileLevel,
) -> Int32 {
  f_media_codec_info_codec_profile_level__level.get_i32(self.0)
}

///|
pub fn MediaCodecInfo_CodecProfileLevel::set_level(
  self : MediaCodecInfo_CodecProfileLevel,
  value : Int32,
) -> Unit {
  f_media_codec_info_codec_profile_level__level.set_i32(self.0, value)
}

///|
let f_media_codec_info_codec_profile_level__profile : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/media/MediaCodecInfo$CodecProfileLevel", b"profile", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#profile>
pub fn MediaCodecInfo_CodecProfileLevel::get_profile(
  self : MediaCodecInfo_CodecProfileLevel,
) -> Int32 {
  f_media_codec_info_codec_profile_level__profile.get_i32(self.0)
}

///|
pub fn MediaCodecInfo_CodecProfileLevel::set_profile(
  self : MediaCodecInfo_CodecProfileLevel,
  value : Int32,
) -> Unit {
  f_media_codec_info_codec_profile_level__profile.set_i32(self.0, value)
}

///|
let m_media_codec_info_codec_profile_level__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCodecInfo$CodecProfileLevel", b"equals", b"(Ljava/lang/Object;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] MediaCodecInfo_CodecProfileLevel::equals(
  self : MediaCodecInfo_CodecProfileLevel,
  obj : T,
) -> Bool {
  let value = m_media_codec_info_codec_profile_level__equals.invoke_bool_obj(
    self.0,
    obj.as_object().as_jobject(),
  )
  value
}

///|
let m_media_codec_info_codec_profile_level__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCodecInfo$CodecProfileLevel", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#hashCode()>
pub fn MediaCodecInfo_CodecProfileLevel::hash_code(
  self : MediaCodecInfo_CodecProfileLevel,
) -> Int32 {
  let value = m_media_codec_info_codec_profile_level__hash_code.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_media_codec_info_codec_profile_level__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCodecInfo$CodecProfileLevel", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo.CodecProfileLevel#CodecProfileLevel()>
pub fn MediaCodecInfo_CodecProfileLevel::new() -> MediaCodecInfo_CodecProfileLevel {
  let made = m_media_codec_info_codec_profile_level__new.invoke_new_0()
  match made {
    Some(obj) => MediaCodecInfo_CodecProfileLevel::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      MediaCodecInfo_CodecProfileLevel::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] MediaCodecInfo_CodecProfileLevel::cast(
  obj : T,
) -> MediaCodecInfo_CodecProfileLevel? {
  @JniRuntime.cast(obj.as_jobject())
}
