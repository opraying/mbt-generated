///|
/// The `AudioFormat` class is used to access a number of audio format and channel configuration constants.
/// Docs: <https://developer.android.com/reference/android/media/AudioFormat>
/// java: android.media.AudioFormat
pub struct AudioFormat(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AudioFormat with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AudioFormat with fn from_jobject(obj) {
  AudioFormat(obj)
}

///|
pub impl @JniRuntime.JavaObject for AudioFormat with fn static_class_name() {
  Some(b"android/media/AudioFormat")
}

///|
pub impl Eq for AudioFormat with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AudioFormat with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AudioFormat with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AudioFormat with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AudioFormat with Eq::{equal, not_equal}

///|
pub extend AudioFormat with Hash::{hash_combine, hash}

///|
pub extend AudioFormat with Show::{output, to_string}

///|
pub impl @debug.Debug for AudioFormat with fn to_repr(self) {
  @debug.Repr::opaque_("AudioFormat", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend AudioFormat with @debug.Debug::{to_repr}

///|
pub(open) trait IsAudioFormat {
  fn as_audio_format(Self) -> AudioFormat
}

///|
pub impl IsAudioFormat for AudioFormat with fn as_audio_format(self) {
  self
}

///|
pub extend AudioFormat with IsAudioFormat::{as_audio_format}

///|
pub impl @AndroidOs.IsParcelable for AudioFormat with fn as_parcelable(self) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend AudioFormat with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for AudioFormat with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AudioFormat with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioFormat#CHANNEL_CONFIGURATION_DEFAULT>
pub const AudioFormat_CHANNEL_CONFIGURATION_DEFAULT : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioFormat#CHANNEL_CONFIGURATION_INVALID>
pub const AudioFormat_CHANNEL_CONFIGURATION_INVALID : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioFormat#CHANNEL_CONFIGURATION_MONO>
pub const AudioFormat_CHANNEL_CONFIGURATION_MONO : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioFormat#CHANNEL_CONFIGURATION_STEREO>
pub const AudioFormat_CHANNEL_CONFIGURATION_STEREO : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioFormat#CHANNEL_INVALID>
pub const AudioFormat_CHANNEL_INVALID : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioFormat#CHANNEL_IN_BACK>
pub const AudioFormat_CHANNEL_IN_BACK : Int32 = 32

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioFormat#CHANNEL_IN_BACK_PROCESSED>
pub const AudioFormat_CHANNEL_IN_BACK_PROCESSED : Int32 = 512

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioFormat#CHANNEL_IN_DEFAULT>
pub const AudioFormat_CHANNEL_IN_DEFAULT : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioFormat#CHANNEL_IN_FRONT>
pub const AudioFormat_CHANNEL_IN_FRONT : Int32 = 16

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioFormat#CHANNEL_IN_FRONT_PROCESSED>
pub const AudioFormat_CHANNEL_IN_FRONT_PROCESSED : Int32 = 256

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioFormat#CHANNEL_IN_LEFT>
pub const AudioFormat_CHANNEL_IN_LEFT : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioFormat#CHANNEL_IN_LEFT_PROCESSED>
pub const AudioFormat_CHANNEL_IN_LEFT_PROCESSED : Int32 = 64

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioFormat#CHANNEL_IN_MONO>
pub const AudioFormat_CHANNEL_IN_MONO : Int32 = 16

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioFormat#CHANNEL_IN_PRESSURE>
pub const AudioFormat_CHANNEL_IN_PRESSURE : Int32 = 1024

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioFormat#CHANNEL_IN_RIGHT>
pub const AudioFormat_CHANNEL_IN_RIGHT : Int32 = 8

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioFormat#CHANNEL_IN_RIGHT_PROCESSED>
pub const AudioFormat_CHANNEL_IN_RIGHT_PROCESSED : Int32 = 128

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioFormat#CHANNEL_IN_STEREO>
pub const AudioFormat_CHANNEL_IN_STEREO : Int32 = 12

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioFormat#CHANNEL_IN_VOICE_DNLINK>
pub const AudioFormat_CHANNEL_IN_VOICE_DNLINK : Int32 = 32768

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioFormat#CHANNEL_IN_VOICE_UPLINK>
pub const AudioFormat_CHANNEL_IN_VOICE_UPLINK : Int32 = 16384

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioFormat#CHANNEL_IN_X_AXIS>
pub const AudioFormat_CHANNEL_IN_X_AXIS : Int32 = 2048

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioFormat#CHANNEL_IN_Y_AXIS>
pub const AudioFormat_CHANNEL_IN_Y_AXIS : Int32 = 4096

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioFormat#CHANNEL_IN_Z_AXIS>
pub const AudioFormat_CHANNEL_IN_Z_AXIS : Int32 = 8192

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioFormat#CHANNEL_OUT_5POINT1>
pub const AudioFormat_CHANNEL_OUT_5POINT1 : Int32 = 252

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioFormat#CHANNEL_OUT_5POINT1POINT2>
pub const AudioFormat_CHANNEL_OUT_5POINT1POINT2 : Int32 = 3145980

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioFormat#CHANNEL_OUT_5POINT1POINT4>
pub const AudioFormat_CHANNEL_OUT_5POINT1POINT4 : Int32 = 737532

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioFormat#CHANNEL_OUT_6POINT1>
pub const AudioFormat_CHANNEL_OUT_6POINT1 : Int32 = 1276

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioFormat#CHANNEL_OUT_7POINT1>
pub const AudioFormat_CHANNEL_OUT_7POINT1 : Int32 = 1020

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioFormat#CHANNEL_OUT_7POINT1POINT2>
pub const AudioFormat_CHANNEL_OUT_7POINT1POINT2 : Int32 = 3152124

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioFormat#CHANNEL_OUT_7POINT1POINT4>
pub const AudioFormat_CHANNEL_OUT_7POINT1POINT4 : Int32 = 743676

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioFormat#CHANNEL_OUT_7POINT1_SURROUND>
pub const AudioFormat_CHANNEL_OUT_7POINT1_SURROUND : Int32 = 6396

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioFormat#CHANNEL_OUT_9POINT1POINT4>
pub const AudioFormat_CHANNEL_OUT_9POINT1POINT4 : Int32 = 202070268

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioFormat#CHANNEL_OUT_9POINT1POINT6>
pub const AudioFormat_CHANNEL_OUT_9POINT1POINT6 : Int32 = 205215996

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioFormat#CHANNEL_OUT_BACK_CENTER>
pub const AudioFormat_CHANNEL_OUT_BACK_CENTER : Int32 = 1024

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioFormat#CHANNEL_OUT_BACK_LEFT>
pub const AudioFormat_CHANNEL_OUT_BACK_LEFT : Int32 = 64

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioFormat#CHANNEL_OUT_BACK_RIGHT>
pub const AudioFormat_CHANNEL_OUT_BACK_RIGHT : Int32 = 128

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioFormat#CHANNEL_OUT_BOTTOM_FRONT_CENTER>
pub const AudioFormat_CHANNEL_OUT_BOTTOM_FRONT_CENTER : Int32 = 8388608

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioFormat#CHANNEL_OUT_BOTTOM_FRONT_LEFT>
pub const AudioFormat_CHANNEL_OUT_BOTTOM_FRONT_LEFT : Int32 = 4194304

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioFormat#CHANNEL_OUT_BOTTOM_FRONT_RIGHT>
pub const AudioFormat_CHANNEL_OUT_BOTTOM_FRONT_RIGHT : Int32 = 16777216

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioFormat#CHANNEL_OUT_DEFAULT>
pub const AudioFormat_CHANNEL_OUT_DEFAULT : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioFormat#CHANNEL_OUT_FRONT_CENTER>
pub const AudioFormat_CHANNEL_OUT_FRONT_CENTER : Int32 = 16

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioFormat#CHANNEL_OUT_FRONT_LEFT>
pub const AudioFormat_CHANNEL_OUT_FRONT_LEFT : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioFormat#CHANNEL_OUT_FRONT_LEFT_OF_CENTER>
pub const AudioFormat_CHANNEL_OUT_FRONT_LEFT_OF_CENTER : Int32 = 256

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioFormat#CHANNEL_OUT_FRONT_RIGHT>
pub const AudioFormat_CHANNEL_OUT_FRONT_RIGHT : Int32 = 8

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioFormat#CHANNEL_OUT_FRONT_RIGHT_OF_CENTER>
pub const AudioFormat_CHANNEL_OUT_FRONT_RIGHT_OF_CENTER : Int32 = 512

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioFormat#CHANNEL_OUT_FRONT_WIDE_LEFT>
pub const AudioFormat_CHANNEL_OUT_FRONT_WIDE_LEFT : Int32 = 67108864

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioFormat#CHANNEL_OUT_FRONT_WIDE_RIGHT>
pub const AudioFormat_CHANNEL_OUT_FRONT_WIDE_RIGHT : Int32 = 134217728

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioFormat#CHANNEL_OUT_LOW_FREQUENCY>
pub const AudioFormat_CHANNEL_OUT_LOW_FREQUENCY : Int32 = 32

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioFormat#CHANNEL_OUT_LOW_FREQUENCY_2>
pub const AudioFormat_CHANNEL_OUT_LOW_FREQUENCY_2 : Int32 = 33554432

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioFormat#CHANNEL_OUT_MONO>
pub const AudioFormat_CHANNEL_OUT_MONO : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioFormat#CHANNEL_OUT_QUAD>
pub const AudioFormat_CHANNEL_OUT_QUAD : Int32 = 204

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioFormat#CHANNEL_OUT_SIDE_LEFT>
pub const AudioFormat_CHANNEL_OUT_SIDE_LEFT : Int32 = 2048

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioFormat#CHANNEL_OUT_SIDE_RIGHT>
pub const AudioFormat_CHANNEL_OUT_SIDE_RIGHT : Int32 = 4096

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioFormat#CHANNEL_OUT_STEREO>
pub const AudioFormat_CHANNEL_OUT_STEREO : Int32 = 12

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioFormat#CHANNEL_OUT_SURROUND>
pub const AudioFormat_CHANNEL_OUT_SURROUND : Int32 = 1052

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioFormat#CHANNEL_OUT_TOP_BACK_CENTER>
pub const AudioFormat_CHANNEL_OUT_TOP_BACK_CENTER : Int32 = 262144

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioFormat#CHANNEL_OUT_TOP_BACK_LEFT>
pub const AudioFormat_CHANNEL_OUT_TOP_BACK_LEFT : Int32 = 131072

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioFormat#CHANNEL_OUT_TOP_BACK_RIGHT>
pub const AudioFormat_CHANNEL_OUT_TOP_BACK_RIGHT : Int32 = 524288

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioFormat#CHANNEL_OUT_TOP_CENTER>
pub const AudioFormat_CHANNEL_OUT_TOP_CENTER : Int32 = 8192

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioFormat#CHANNEL_OUT_TOP_FRONT_CENTER>
pub const AudioFormat_CHANNEL_OUT_TOP_FRONT_CENTER : Int32 = 32768

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioFormat#CHANNEL_OUT_TOP_FRONT_LEFT>
pub const AudioFormat_CHANNEL_OUT_TOP_FRONT_LEFT : Int32 = 16384

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioFormat#CHANNEL_OUT_TOP_FRONT_RIGHT>
pub const AudioFormat_CHANNEL_OUT_TOP_FRONT_RIGHT : Int32 = 65536

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioFormat#CHANNEL_OUT_TOP_SIDE_LEFT>
pub const AudioFormat_CHANNEL_OUT_TOP_SIDE_LEFT : Int32 = 1048576

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioFormat#CHANNEL_OUT_TOP_SIDE_RIGHT>
pub const AudioFormat_CHANNEL_OUT_TOP_SIDE_RIGHT : Int32 = 2097152

///|
let f_audio_format__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/media/AudioFormat", b"CREATOR", b"Landroid/os/Parcelable$Creator;", true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/media/AudioFormat;>;
/// Docs: <https://developer.android.com/reference/android/media/AudioFormat#CREATOR>
pub fn AudioFormat::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] {
  match f_audio_format__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioFormat#ENCODING_AAC_ELD>
pub const AudioFormat_ENCODING_AAC_ELD : Int32 = 15

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioFormat#ENCODING_AAC_HE_V1>
pub const AudioFormat_ENCODING_AAC_HE_V1 : Int32 = 11

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioFormat#ENCODING_AAC_HE_V2>
pub const AudioFormat_ENCODING_AAC_HE_V2 : Int32 = 12

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioFormat#ENCODING_AAC_LC>
pub const AudioFormat_ENCODING_AAC_LC : Int32 = 10

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioFormat#ENCODING_AAC_XHE>
pub const AudioFormat_ENCODING_AAC_XHE : Int32 = 16

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioFormat#ENCODING_AC3>
pub const AudioFormat_ENCODING_AC3 : Int32 = 5

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioFormat#ENCODING_AC4>
pub const AudioFormat_ENCODING_AC4 : Int32 = 17

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioFormat#ENCODING_DEFAULT>
pub const AudioFormat_ENCODING_DEFAULT : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioFormat#ENCODING_DOLBY_MAT>
pub const AudioFormat_ENCODING_DOLBY_MAT : Int32 = 19

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioFormat#ENCODING_DOLBY_TRUEHD>
pub const AudioFormat_ENCODING_DOLBY_TRUEHD : Int32 = 14

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioFormat#ENCODING_DRA>
pub const AudioFormat_ENCODING_DRA : Int32 = 28

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioFormat#ENCODING_DSD>
pub const AudioFormat_ENCODING_DSD : Int32 = 31

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioFormat#ENCODING_DTS>
pub const AudioFormat_ENCODING_DTS : Int32 = 7

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioFormat#ENCODING_DTS_HD>
pub const AudioFormat_ENCODING_DTS_HD : Int32 = 8

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioFormat#ENCODING_DTS_HD_MA>
pub const AudioFormat_ENCODING_DTS_HD_MA : Int32 = 29

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioFormat#ENCODING_DTS_UHD>
pub const AudioFormat_ENCODING_DTS_UHD : Int32 = 27

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioFormat#ENCODING_DTS_UHD_P1>
pub const AudioFormat_ENCODING_DTS_UHD_P1 : Int32 = 27

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioFormat#ENCODING_DTS_UHD_P2>
pub const AudioFormat_ENCODING_DTS_UHD_P2 : Int32 = 30

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioFormat#ENCODING_E_AC3>
pub const AudioFormat_ENCODING_E_AC3 : Int32 = 6

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioFormat#ENCODING_E_AC3_JOC>
pub const AudioFormat_ENCODING_E_AC3_JOC : Int32 = 18

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioFormat#ENCODING_IEC61937>
pub const AudioFormat_ENCODING_IEC61937 : Int32 = 13

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioFormat#ENCODING_INVALID>
pub const AudioFormat_ENCODING_INVALID : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioFormat#ENCODING_MP3>
pub const AudioFormat_ENCODING_MP3 : Int32 = 9

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioFormat#ENCODING_MPEGH_BL_L3>
pub const AudioFormat_ENCODING_MPEGH_BL_L3 : Int32 = 23

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioFormat#ENCODING_MPEGH_BL_L4>
pub const AudioFormat_ENCODING_MPEGH_BL_L4 : Int32 = 24

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioFormat#ENCODING_MPEGH_LC_L3>
pub const AudioFormat_ENCODING_MPEGH_LC_L3 : Int32 = 25

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioFormat#ENCODING_MPEGH_LC_L4>
pub const AudioFormat_ENCODING_MPEGH_LC_L4 : Int32 = 26

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioFormat#ENCODING_OPUS>
pub const AudioFormat_ENCODING_OPUS : Int32 = 20

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioFormat#ENCODING_PCM_16BIT>
pub const AudioFormat_ENCODING_PCM_16BIT : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioFormat#ENCODING_PCM_24BIT_PACKED>
pub const AudioFormat_ENCODING_PCM_24BIT_PACKED : Int32 = 21

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioFormat#ENCODING_PCM_32BIT>
pub const AudioFormat_ENCODING_PCM_32BIT : Int32 = 22

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioFormat#ENCODING_PCM_8BIT>
pub const AudioFormat_ENCODING_PCM_8BIT : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioFormat#ENCODING_PCM_FLOAT>
pub const AudioFormat_ENCODING_PCM_FLOAT : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioFormat#SAMPLE_RATE_UNSPECIFIED>
pub const AudioFormat_SAMPLE_RATE_UNSPECIFIED : Int32 = 0

///|
let m_audio_format__channel_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioFormat", b"getChannelCount", b"()I", false,
)

///|
/// Return the channel count.
/// Docs: <https://developer.android.com/reference/android/media/AudioFormat#getChannelCount()>
pub fn AudioFormat::channel_count(self : AudioFormat) -> Int32 {
  let value = m_audio_format__channel_count.invoke_i32_0(self.0)
  value
}

///|
let m_audio_format__channel_index_mask : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioFormat", b"getChannelIndexMask", b"()I", false,
)

///|
/// Return the channel index mask.
/// Docs: <https://developer.android.com/reference/android/media/AudioFormat#getChannelIndexMask()>
pub fn AudioFormat::channel_index_mask(self : AudioFormat) -> Int32 {
  let value = m_audio_format__channel_index_mask.invoke_i32_0(self.0)
  value
}

///|
let m_audio_format__channel_mask : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioFormat", b"getChannelMask", b"()I", false,
)

///|
/// Return the channel mask.
/// Docs: <https://developer.android.com/reference/android/media/AudioFormat#getChannelMask()>
pub fn AudioFormat::channel_mask(self : AudioFormat) -> Int32 {
  let value = m_audio_format__channel_mask.invoke_i32_0(self.0)
  value
}

///|
let m_audio_format__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioFormat", b"describeContents", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioFormat#describeContents()>
pub fn AudioFormat::describe_contents(self : AudioFormat) -> Int32 {
  let value = m_audio_format__describe_contents.invoke_i32_0(self.0)
  value
}

///|
let m_audio_format__encoding : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioFormat", b"getEncoding", b"()I", false,
)

///|
/// Return the encoding.
/// Docs: <https://developer.android.com/reference/android/media/AudioFormat#getEncoding()>
pub fn AudioFormat::encoding(self : AudioFormat) -> Int32 {
  let value = m_audio_format__encoding.invoke_i32_0(self.0)
  value
}

///|
let m_audio_format__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioFormat", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioFormat#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] AudioFormat::equals(
  self : AudioFormat,
  o : T,
) -> Bool {
  let value = m_audio_format__equals.invoke_bool_obj(
    self.0,
    o.as_object().as_jobject(),
  )
  value
}

///|
let m_audio_format__frame_size_in_bytes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioFormat", b"getFrameSizeInBytes", b"()I", false,
)

///|
/// Return the frame size in bytes.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioFormat#getFrameSizeInBytes()>
pub fn AudioFormat::frame_size_in_bytes(
  self : AudioFormat,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_audio_format__frame_size_in_bytes.invoke_i32_0(self.0)
  value
}

///|
pub fn AudioFormat::frame_size_in_bytes_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_audio_format__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioFormat", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioFormat#hashCode()>
pub fn AudioFormat::hash_code(self : AudioFormat) -> Int32 {
  let value = m_audio_format__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_audio_format__sample_rate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioFormat", b"getSampleRate", b"()I", false,
)

///|
/// Return the sample rate.
/// Docs: <https://developer.android.com/reference/android/media/AudioFormat#getSampleRate()>
pub fn AudioFormat::sample_rate(self : AudioFormat) -> Int32 {
  let value = m_audio_format__sample_rate.invoke_i32_0(self.0)
  value
}

///|
let m_audio_format__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioFormat", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioFormat#toString()>
pub fn AudioFormat::to_string_(self : AudioFormat) -> String? {
  let value = m_audio_format__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_audio_format__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioFormat", b"writeToParcel", b"(Landroid/os/Parcel;I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioFormat#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] AudioFormat::write_to_parcel(
  self : AudioFormat,
  dest : T,
  flags : Int32,
) -> Unit {
  m_audio_format__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] AudioFormat::cast(obj : T) -> AudioFormat? {
  @JniRuntime.cast(obj.as_jobject())
}
