///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothCodecConfig>
/// java: android.bluetooth.BluetoothCodecConfig
pub struct BluetoothCodecConfig(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for BluetoothCodecConfig with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for BluetoothCodecConfig with fn from_jobject(
  obj,
) {
  BluetoothCodecConfig(obj)
}

///|
pub impl @JniRuntime.JavaObject for BluetoothCodecConfig with fn static_class_name() {
  Some(b"android/bluetooth/BluetoothCodecConfig")
}

///|
pub impl Eq for BluetoothCodecConfig with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for BluetoothCodecConfig with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for BluetoothCodecConfig with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend BluetoothCodecConfig with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend BluetoothCodecConfig with Eq::{equal, not_equal}

///|
pub extend BluetoothCodecConfig with Hash::{hash_combine, hash}

///|
pub extend BluetoothCodecConfig with Show::{output, to_string}

///|
pub impl @debug.Debug for BluetoothCodecConfig with fn to_repr(self) {
  @debug.Repr::opaque_(
    "BluetoothCodecConfig",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend BluetoothCodecConfig with @debug.Debug::{to_repr}

///|
pub(open) trait IsBluetoothCodecConfig {
  fn as_bluetooth_codec_config(Self) -> BluetoothCodecConfig
}

///|
pub impl IsBluetoothCodecConfig for BluetoothCodecConfig with fn as_bluetooth_codec_config(
  self,
) {
  self
}

///|
pub extend BluetoothCodecConfig with IsBluetoothCodecConfig::{
  as_bluetooth_codec_config,
}

///|
pub impl @AndroidOs.IsParcelable for BluetoothCodecConfig with fn as_parcelable(
  self,
) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend BluetoothCodecConfig with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for BluetoothCodecConfig with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend BluetoothCodecConfig with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothCodecConfig#BITS_PER_SAMPLE_16>
pub const BluetoothCodecConfig_BITS_PER_SAMPLE_16 : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothCodecConfig#BITS_PER_SAMPLE_24>
pub const BluetoothCodecConfig_BITS_PER_SAMPLE_24 : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothCodecConfig#BITS_PER_SAMPLE_32>
pub const BluetoothCodecConfig_BITS_PER_SAMPLE_32 : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothCodecConfig#BITS_PER_SAMPLE_NONE>
pub const BluetoothCodecConfig_BITS_PER_SAMPLE_NONE : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothCodecConfig#CHANNEL_MODE_MONO>
pub const BluetoothCodecConfig_CHANNEL_MODE_MONO : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothCodecConfig#CHANNEL_MODE_NONE>
pub const BluetoothCodecConfig_CHANNEL_MODE_NONE : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothCodecConfig#CHANNEL_MODE_STEREO>
pub const BluetoothCodecConfig_CHANNEL_MODE_STEREO : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothCodecConfig#CODEC_PRIORITY_DEFAULT>
pub const BluetoothCodecConfig_CODEC_PRIORITY_DEFAULT : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothCodecConfig#CODEC_PRIORITY_DISABLED>
pub const BluetoothCodecConfig_CODEC_PRIORITY_DISABLED : Int32 = -1

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothCodecConfig#CODEC_PRIORITY_HIGHEST>
pub const BluetoothCodecConfig_CODEC_PRIORITY_HIGHEST : Int32 = 1000000

///|
let f_bluetooth_codec_config__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/bluetooth/BluetoothCodecConfig", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/bluetooth/BluetoothCodecConfig;>;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothCodecConfig#CREATOR>
pub fn BluetoothCodecConfig::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  match f_bluetooth_codec_config__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
pub fn BluetoothCodecConfig::creator_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothCodecConfig#SAMPLE_RATE_176400>
pub const BluetoothCodecConfig_SAMPLE_RATE_176400 : Int32 = 16

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothCodecConfig#SAMPLE_RATE_192000>
pub const BluetoothCodecConfig_SAMPLE_RATE_192000 : Int32 = 32

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothCodecConfig#SAMPLE_RATE_44100>
pub const BluetoothCodecConfig_SAMPLE_RATE_44100 : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothCodecConfig#SAMPLE_RATE_48000>
pub const BluetoothCodecConfig_SAMPLE_RATE_48000 : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothCodecConfig#SAMPLE_RATE_88200>
pub const BluetoothCodecConfig_SAMPLE_RATE_88200 : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothCodecConfig#SAMPLE_RATE_96000>
pub const BluetoothCodecConfig_SAMPLE_RATE_96000 : Int32 = 8

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothCodecConfig#SAMPLE_RATE_NONE>
pub const BluetoothCodecConfig_SAMPLE_RATE_NONE : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothCodecConfig#SOURCE_CODEC_TYPE_AAC>
pub const BluetoothCodecConfig_SOURCE_CODEC_TYPE_AAC : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothCodecConfig#SOURCE_CODEC_TYPE_APTX>
pub const BluetoothCodecConfig_SOURCE_CODEC_TYPE_APTX : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothCodecConfig#SOURCE_CODEC_TYPE_APTX_HD>
pub const BluetoothCodecConfig_SOURCE_CODEC_TYPE_APTX_HD : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothCodecConfig#SOURCE_CODEC_TYPE_INVALID>
pub const BluetoothCodecConfig_SOURCE_CODEC_TYPE_INVALID : Int32 = 1000000

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothCodecConfig#SOURCE_CODEC_TYPE_LC3>
pub const BluetoothCodecConfig_SOURCE_CODEC_TYPE_LC3 : Int32 = 5

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothCodecConfig#SOURCE_CODEC_TYPE_LDAC>
pub const BluetoothCodecConfig_SOURCE_CODEC_TYPE_LDAC : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothCodecConfig#SOURCE_CODEC_TYPE_OPUS>
pub const BluetoothCodecConfig_SOURCE_CODEC_TYPE_OPUS : Int32 = 6

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothCodecConfig#SOURCE_CODEC_TYPE_SBC>
pub const BluetoothCodecConfig_SOURCE_CODEC_TYPE_SBC : Int32 = 0

///|
let m_bluetooth_codec_config__bits_per_sample : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothCodecConfig", b"getBitsPerSample", b"()I", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothCodecConfig#getBitsPerSample()>
pub fn BluetoothCodecConfig::bits_per_sample(
  self : BluetoothCodecConfig,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_bluetooth_codec_config__bits_per_sample.invoke_i32_0(self.0)
  value
}

///|
pub fn BluetoothCodecConfig::bits_per_sample_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_bluetooth_codec_config__channel_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothCodecConfig", b"getChannelMode", b"()I", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothCodecConfig#getChannelMode()>
pub fn BluetoothCodecConfig::channel_mode(
  self : BluetoothCodecConfig,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_bluetooth_codec_config__channel_mode.invoke_i32_0(self.0)
  value
}

///|
pub fn BluetoothCodecConfig::channel_mode_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_bluetooth_codec_config__codec_priority : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothCodecConfig", b"getCodecPriority", b"()I", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothCodecConfig#getCodecPriority()>
pub fn BluetoothCodecConfig::codec_priority(
  self : BluetoothCodecConfig,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_bluetooth_codec_config__codec_priority.invoke_i32_0(self.0)
  value
}

///|
pub fn BluetoothCodecConfig::codec_priority_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_bluetooth_codec_config__codec_specific1 : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothCodecConfig", b"getCodecSpecific1", b"()J", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothCodecConfig#getCodecSpecific1()>
pub fn BluetoothCodecConfig::codec_specific1(
  self : BluetoothCodecConfig,
) -> Int64 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_bluetooth_codec_config__codec_specific1.invoke_i64_0(self.0)
  value
}

///|
pub fn BluetoothCodecConfig::codec_specific1_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_bluetooth_codec_config__codec_specific2 : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothCodecConfig", b"getCodecSpecific2", b"()J", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothCodecConfig#getCodecSpecific2()>
pub fn BluetoothCodecConfig::codec_specific2(
  self : BluetoothCodecConfig,
) -> Int64 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_bluetooth_codec_config__codec_specific2.invoke_i64_0(self.0)
  value
}

///|
pub fn BluetoothCodecConfig::codec_specific2_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_bluetooth_codec_config__codec_specific3 : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothCodecConfig", b"getCodecSpecific3", b"()J", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothCodecConfig#getCodecSpecific3()>
pub fn BluetoothCodecConfig::codec_specific3(
  self : BluetoothCodecConfig,
) -> Int64 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_bluetooth_codec_config__codec_specific3.invoke_i64_0(self.0)
  value
}

///|
pub fn BluetoothCodecConfig::codec_specific3_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_bluetooth_codec_config__codec_specific4 : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothCodecConfig", b"getCodecSpecific4", b"()J", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothCodecConfig#getCodecSpecific4()>
pub fn BluetoothCodecConfig::codec_specific4(
  self : BluetoothCodecConfig,
) -> Int64 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_bluetooth_codec_config__codec_specific4.invoke_i64_0(self.0)
  value
}

///|
pub fn BluetoothCodecConfig::codec_specific4_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_bluetooth_codec_config__codec_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothCodecConfig", b"getCodecType", b"()I", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothCodecConfig#getCodecType()>
pub fn BluetoothCodecConfig::codec_type(
  self : BluetoothCodecConfig,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_bluetooth_codec_config__codec_type.invoke_i32_0(self.0)
  value
}

///|
pub fn BluetoothCodecConfig::codec_type_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_bluetooth_codec_config__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothCodecConfig", b"describeContents", b"()I", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothCodecConfig#describeContents()>
pub fn BluetoothCodecConfig::describe_contents(
  self : BluetoothCodecConfig,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_bluetooth_codec_config__describe_contents.invoke_i32_0(self.0)
  value
}

///|
pub fn BluetoothCodecConfig::describe_contents_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_bluetooth_codec_config__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothCodecConfig", b"equals", b"(Ljava/lang/Object;)Z",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothCodecConfig#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] BluetoothCodecConfig::equals(
  self : BluetoothCodecConfig,
  o : T?,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let held0 = match o {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_bluetooth_codec_config__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
pub fn BluetoothCodecConfig::equals_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_bluetooth_codec_config__extended_codec_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothCodecConfig", b"getExtendedCodecType", b"()Landroid/bluetooth/BluetoothCodecType;",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothCodecConfig#getExtendedCodecType()>
pub fn BluetoothCodecConfig::extended_codec_type(
  self : BluetoothCodecConfig,
) -> BluetoothCodecType? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_bluetooth_codec_config__extended_codec_type.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(BluetoothCodecType::from_jobject(obj))
  }
}

///|
pub fn BluetoothCodecConfig::extended_codec_type_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_bluetooth_codec_config__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothCodecConfig", b"hashCode", b"()I", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothCodecConfig#hashCode()>
pub fn BluetoothCodecConfig::hash_code(
  self : BluetoothCodecConfig,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_bluetooth_codec_config__hash_code.invoke_i32_0(self.0)
  value
}

///|
pub fn BluetoothCodecConfig::hash_code_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_bluetooth_codec_config__is_mandatory_codec : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothCodecConfig", b"isMandatoryCodec", b"()Z", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothCodecConfig#isMandatoryCodec()>
pub fn BluetoothCodecConfig::is_mandatory_codec(
  self : BluetoothCodecConfig,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_bluetooth_codec_config__is_mandatory_codec.invoke_bool_0(self.0)
  value
}

///|
pub fn BluetoothCodecConfig::is_mandatory_codec_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_bluetooth_codec_config__sample_rate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothCodecConfig", b"getSampleRate", b"()I", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothCodecConfig#getSampleRate()>
pub fn BluetoothCodecConfig::sample_rate(
  self : BluetoothCodecConfig,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_bluetooth_codec_config__sample_rate.invoke_i32_0(self.0)
  value
}

///|
pub fn BluetoothCodecConfig::sample_rate_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_bluetooth_codec_config__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothCodecConfig", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothCodecConfig#toString()>
pub fn BluetoothCodecConfig::to_string_(
  self : BluetoothCodecConfig,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_bluetooth_codec_config__to_string_.invoke_string_0(self.0)
  value
}

///|
pub fn BluetoothCodecConfig::to_string__available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_bluetooth_codec_config__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothCodecConfig", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothCodecConfig#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] BluetoothCodecConfig::write_to_parcel(
  self : BluetoothCodecConfig,
  out : T,
  flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  m_bluetooth_codec_config__write_to_parcel.invoke_void_obj_i32(
    self.0,
    out.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn BluetoothCodecConfig::write_to_parcel_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
pub fn[T : @JniRuntime.JavaObject] BluetoothCodecConfig::cast(
  obj : T,
) -> BluetoothCodecConfig? {
  @JniRuntime.cast(obj.as_jobject())
}
