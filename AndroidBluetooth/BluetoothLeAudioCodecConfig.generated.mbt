///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothLeAudioCodecConfig>
/// java: android.bluetooth.BluetoothLeAudioCodecConfig
pub struct BluetoothLeAudioCodecConfig(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for BluetoothLeAudioCodecConfig with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for BluetoothLeAudioCodecConfig with fn from_jobject(
  obj,
) {
  BluetoothLeAudioCodecConfig(obj)
}

///|
pub impl @JniRuntime.JavaObject for BluetoothLeAudioCodecConfig with fn static_class_name() {
  Some(b"android/bluetooth/BluetoothLeAudioCodecConfig")
}

///|
pub impl Eq for BluetoothLeAudioCodecConfig with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for BluetoothLeAudioCodecConfig with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for BluetoothLeAudioCodecConfig with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend BluetoothLeAudioCodecConfig with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend BluetoothLeAudioCodecConfig with Eq::{equal, not_equal}

///|
pub extend BluetoothLeAudioCodecConfig with Hash::{hash_combine, hash}

///|
pub extend BluetoothLeAudioCodecConfig with Show::{output, to_string}

///|
pub impl @debug.Debug for BluetoothLeAudioCodecConfig with fn to_repr(self) {
  @debug.Repr::opaque_(
    "BluetoothLeAudioCodecConfig",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend BluetoothLeAudioCodecConfig with @debug.Debug::{to_repr}

///|
pub(open) trait IsBluetoothLeAudioCodecConfig {
  fn as_bluetooth_le_audio_codec_config(Self) -> BluetoothLeAudioCodecConfig
}

///|
pub impl IsBluetoothLeAudioCodecConfig for BluetoothLeAudioCodecConfig with fn as_bluetooth_le_audio_codec_config(
  self,
) {
  self
}

///|
pub extend BluetoothLeAudioCodecConfig with IsBluetoothLeAudioCodecConfig::{
  as_bluetooth_le_audio_codec_config,
}

///|
pub impl @AndroidOs.IsParcelable for BluetoothLeAudioCodecConfig with fn as_parcelable(
  self,
) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend BluetoothLeAudioCodecConfig with @AndroidOs.IsParcelable::{
  as_parcelable,
}

///|
pub impl @JavaLang.IsObject for BluetoothLeAudioCodecConfig with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend BluetoothLeAudioCodecConfig with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothLeAudioCodecConfig#BITS_PER_SAMPLE_16>
pub const BluetoothLeAudioCodecConfig_BITS_PER_SAMPLE_16 : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothLeAudioCodecConfig#BITS_PER_SAMPLE_24>
pub const BluetoothLeAudioCodecConfig_BITS_PER_SAMPLE_24 : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothLeAudioCodecConfig#BITS_PER_SAMPLE_32>
pub const BluetoothLeAudioCodecConfig_BITS_PER_SAMPLE_32 : Int32 = 8

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothLeAudioCodecConfig#BITS_PER_SAMPLE_NONE>
pub const BluetoothLeAudioCodecConfig_BITS_PER_SAMPLE_NONE : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothLeAudioCodecConfig#CHANNEL_COUNT_1>
pub const BluetoothLeAudioCodecConfig_CHANNEL_COUNT_1 : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothLeAudioCodecConfig#CHANNEL_COUNT_2>
pub const BluetoothLeAudioCodecConfig_CHANNEL_COUNT_2 : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothLeAudioCodecConfig#CHANNEL_COUNT_NONE>
pub const BluetoothLeAudioCodecConfig_CHANNEL_COUNT_NONE : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothLeAudioCodecConfig#CODEC_PRIORITY_DEFAULT>
pub const BluetoothLeAudioCodecConfig_CODEC_PRIORITY_DEFAULT : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothLeAudioCodecConfig#CODEC_PRIORITY_DISABLED>
pub const BluetoothLeAudioCodecConfig_CODEC_PRIORITY_DISABLED : Int32 = -1

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothLeAudioCodecConfig#CODEC_PRIORITY_HIGHEST>
pub const BluetoothLeAudioCodecConfig_CODEC_PRIORITY_HIGHEST : Int32 = 1000000

///|
let f_bluetooth_le_audio_codec_config__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/bluetooth/BluetoothLeAudioCodecConfig", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/bluetooth/BluetoothLeAudioCodecConfig;>;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothLeAudioCodecConfig#CREATOR>
pub fn BluetoothLeAudioCodecConfig::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  match f_bluetooth_le_audio_codec_config__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
pub fn BluetoothLeAudioCodecConfig::creator_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothLeAudioCodecConfig#FRAME_DURATION_10000>
pub const BluetoothLeAudioCodecConfig_FRAME_DURATION_10000 : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothLeAudioCodecConfig#FRAME_DURATION_7500>
pub const BluetoothLeAudioCodecConfig_FRAME_DURATION_7500 : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothLeAudioCodecConfig#FRAME_DURATION_NONE>
pub const BluetoothLeAudioCodecConfig_FRAME_DURATION_NONE : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothLeAudioCodecConfig#SAMPLE_RATE_11025>
pub const BluetoothLeAudioCodecConfig_SAMPLE_RATE_11025 : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothLeAudioCodecConfig#SAMPLE_RATE_16000>
pub const BluetoothLeAudioCodecConfig_SAMPLE_RATE_16000 : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothLeAudioCodecConfig#SAMPLE_RATE_176400>
pub const BluetoothLeAudioCodecConfig_SAMPLE_RATE_176400 : Int32 = 1024

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothLeAudioCodecConfig#SAMPLE_RATE_192000>
pub const BluetoothLeAudioCodecConfig_SAMPLE_RATE_192000 : Int32 = 2048

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothLeAudioCodecConfig#SAMPLE_RATE_22050>
pub const BluetoothLeAudioCodecConfig_SAMPLE_RATE_22050 : Int32 = 8

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothLeAudioCodecConfig#SAMPLE_RATE_24000>
pub const BluetoothLeAudioCodecConfig_SAMPLE_RATE_24000 : Int32 = 16

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothLeAudioCodecConfig#SAMPLE_RATE_32000>
pub const BluetoothLeAudioCodecConfig_SAMPLE_RATE_32000 : Int32 = 32

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothLeAudioCodecConfig#SAMPLE_RATE_384000>
pub const BluetoothLeAudioCodecConfig_SAMPLE_RATE_384000 : Int32 = 4096

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothLeAudioCodecConfig#SAMPLE_RATE_44100>
pub const BluetoothLeAudioCodecConfig_SAMPLE_RATE_44100 : Int32 = 64

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothLeAudioCodecConfig#SAMPLE_RATE_48000>
pub const BluetoothLeAudioCodecConfig_SAMPLE_RATE_48000 : Int32 = 128

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothLeAudioCodecConfig#SAMPLE_RATE_8000>
pub const BluetoothLeAudioCodecConfig_SAMPLE_RATE_8000 : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothLeAudioCodecConfig#SAMPLE_RATE_88200>
pub const BluetoothLeAudioCodecConfig_SAMPLE_RATE_88200 : Int32 = 256

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothLeAudioCodecConfig#SAMPLE_RATE_96000>
pub const BluetoothLeAudioCodecConfig_SAMPLE_RATE_96000 : Int32 = 512

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothLeAudioCodecConfig#SAMPLE_RATE_NONE>
pub const BluetoothLeAudioCodecConfig_SAMPLE_RATE_NONE : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothLeAudioCodecConfig#SOURCE_CODEC_TYPE_INVALID>
pub const BluetoothLeAudioCodecConfig_SOURCE_CODEC_TYPE_INVALID : Int32 = 1000000

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothLeAudioCodecConfig#SOURCE_CODEC_TYPE_LC3>
pub const BluetoothLeAudioCodecConfig_SOURCE_CODEC_TYPE_LC3 : Int32 = 0

///|
let m_bluetooth_le_audio_codec_config__bits_per_sample : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothLeAudioCodecConfig", b"getBitsPerSample", b"()I",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothLeAudioCodecConfig#getBitsPerSample()>
pub fn BluetoothLeAudioCodecConfig::bits_per_sample(
  self : BluetoothLeAudioCodecConfig,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_bluetooth_le_audio_codec_config__bits_per_sample.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn BluetoothLeAudioCodecConfig::bits_per_sample_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_bluetooth_le_audio_codec_config__channel_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothLeAudioCodecConfig", b"getChannelCount", b"()I", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothLeAudioCodecConfig#getChannelCount()>
pub fn BluetoothLeAudioCodecConfig::channel_count(
  self : BluetoothLeAudioCodecConfig,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_bluetooth_le_audio_codec_config__channel_count.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn BluetoothLeAudioCodecConfig::channel_count_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_bluetooth_le_audio_codec_config__codec_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothLeAudioCodecConfig", b"getCodecName", b"()Ljava/lang/String;",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothLeAudioCodecConfig#getCodecName()>
pub fn BluetoothLeAudioCodecConfig::codec_name(
  self : BluetoothLeAudioCodecConfig,
) -> String raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_bluetooth_le_audio_codec_config__codec_name.invoke_string_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
pub fn BluetoothLeAudioCodecConfig::codec_name_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_bluetooth_le_audio_codec_config__codec_priority : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothLeAudioCodecConfig", b"getCodecPriority", b"()I",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothLeAudioCodecConfig#getCodecPriority()>
pub fn BluetoothLeAudioCodecConfig::codec_priority(
  self : BluetoothLeAudioCodecConfig,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_bluetooth_le_audio_codec_config__codec_priority.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn BluetoothLeAudioCodecConfig::codec_priority_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_bluetooth_le_audio_codec_config__codec_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothLeAudioCodecConfig", b"getCodecType", b"()I", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothLeAudioCodecConfig#getCodecType()>
pub fn BluetoothLeAudioCodecConfig::codec_type(
  self : BluetoothLeAudioCodecConfig,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_bluetooth_le_audio_codec_config__codec_type.invoke_i32_0(self.0)
  value
}

///|
pub fn BluetoothLeAudioCodecConfig::codec_type_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_bluetooth_le_audio_codec_config__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothLeAudioCodecConfig", b"describeContents", b"()I",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothLeAudioCodecConfig#describeContents()>
pub fn BluetoothLeAudioCodecConfig::describe_contents(
  self : BluetoothLeAudioCodecConfig,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_bluetooth_le_audio_codec_config__describe_contents.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn BluetoothLeAudioCodecConfig::describe_contents_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_bluetooth_le_audio_codec_config__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothLeAudioCodecConfig", b"equals", b"(Ljava/lang/Object;)Z",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothLeAudioCodecConfig#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] BluetoothLeAudioCodecConfig::equals(
  self : BluetoothLeAudioCodecConfig,
  o : T?,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let held0 = match o {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_bluetooth_le_audio_codec_config__equals.invoke_bool_obj(
    self.0,
    held0,
  )
  value
}

///|
pub fn BluetoothLeAudioCodecConfig::equals_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_bluetooth_le_audio_codec_config__frame_duration : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothLeAudioCodecConfig", b"getFrameDuration", b"()I",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothLeAudioCodecConfig#getFrameDuration()>
pub fn BluetoothLeAudioCodecConfig::frame_duration(
  self : BluetoothLeAudioCodecConfig,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_bluetooth_le_audio_codec_config__frame_duration.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn BluetoothLeAudioCodecConfig::frame_duration_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_bluetooth_le_audio_codec_config__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothLeAudioCodecConfig", b"hashCode", b"()I", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothLeAudioCodecConfig#hashCode()>
pub fn BluetoothLeAudioCodecConfig::hash_code(
  self : BluetoothLeAudioCodecConfig,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_bluetooth_le_audio_codec_config__hash_code.invoke_i32_0(self.0)
  value
}

///|
pub fn BluetoothLeAudioCodecConfig::hash_code_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_bluetooth_le_audio_codec_config__max_octets_per_frame : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothLeAudioCodecConfig", b"getMaxOctetsPerFrame", b"()I",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothLeAudioCodecConfig#getMaxOctetsPerFrame()>
pub fn BluetoothLeAudioCodecConfig::max_octets_per_frame(
  self : BluetoothLeAudioCodecConfig,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_bluetooth_le_audio_codec_config__max_octets_per_frame.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn BluetoothLeAudioCodecConfig::max_octets_per_frame_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_bluetooth_le_audio_codec_config__min_octets_per_frame : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothLeAudioCodecConfig", b"getMinOctetsPerFrame", b"()I",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothLeAudioCodecConfig#getMinOctetsPerFrame()>
pub fn BluetoothLeAudioCodecConfig::min_octets_per_frame(
  self : BluetoothLeAudioCodecConfig,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_bluetooth_le_audio_codec_config__min_octets_per_frame.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn BluetoothLeAudioCodecConfig::min_octets_per_frame_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_bluetooth_le_audio_codec_config__octets_per_frame : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothLeAudioCodecConfig", b"getOctetsPerFrame", b"()I",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothLeAudioCodecConfig#getOctetsPerFrame()>
pub fn BluetoothLeAudioCodecConfig::octets_per_frame(
  self : BluetoothLeAudioCodecConfig,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_bluetooth_le_audio_codec_config__octets_per_frame.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn BluetoothLeAudioCodecConfig::octets_per_frame_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_bluetooth_le_audio_codec_config__sample_rate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothLeAudioCodecConfig", b"getSampleRate", b"()I", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothLeAudioCodecConfig#getSampleRate()>
pub fn BluetoothLeAudioCodecConfig::sample_rate(
  self : BluetoothLeAudioCodecConfig,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_bluetooth_le_audio_codec_config__sample_rate.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn BluetoothLeAudioCodecConfig::sample_rate_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_bluetooth_le_audio_codec_config__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothLeAudioCodecConfig", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothLeAudioCodecConfig#toString()>
pub fn BluetoothLeAudioCodecConfig::to_string_(
  self : BluetoothLeAudioCodecConfig,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_bluetooth_le_audio_codec_config__to_string_.invoke_string_0(
    self.0,
  )
  value
}

///|
pub fn BluetoothLeAudioCodecConfig::to_string__available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_bluetooth_le_audio_codec_config__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothLeAudioCodecConfig", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothLeAudioCodecConfig#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] BluetoothLeAudioCodecConfig::write_to_parcel(
  self : BluetoothLeAudioCodecConfig,
  out : T,
  flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  m_bluetooth_le_audio_codec_config__write_to_parcel.invoke_void_obj_i32(
    self.0,
    out.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn BluetoothLeAudioCodecConfig::write_to_parcel_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
pub fn[T : @JniRuntime.JavaObject] BluetoothLeAudioCodecConfig::cast(
  obj : T,
) -> BluetoothLeAudioCodecConfig? {
  @JniRuntime.cast(obj.as_jobject())
}
