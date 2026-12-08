///|
/// Provides information about an audio device.
/// Docs: <https://developer.android.com/reference/android/media/AudioDeviceInfo>
/// java: android.media.AudioDeviceInfo
pub struct AudioDeviceInfo(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AudioDeviceInfo with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AudioDeviceInfo with fn from_jobject(obj) {
  AudioDeviceInfo(obj)
}

///|
pub impl @JniRuntime.JavaObject for AudioDeviceInfo with fn static_class_name() {
  Some(b"android/media/AudioDeviceInfo")
}

///|
pub impl Eq for AudioDeviceInfo with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AudioDeviceInfo with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AudioDeviceInfo with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AudioDeviceInfo with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AudioDeviceInfo with Eq::{equal, not_equal}

///|
pub extend AudioDeviceInfo with Hash::{hash_combine, hash}

///|
pub extend AudioDeviceInfo with Show::{output, to_string}

///|
pub impl @debug.Debug for AudioDeviceInfo with fn to_repr(self) {
  @debug.Repr::opaque_(
    "AudioDeviceInfo",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AudioDeviceInfo with @debug.Debug::{to_repr}

///|
pub(open) trait IsAudioDeviceInfo {
  fn as_audio_device_info(Self) -> AudioDeviceInfo
}

///|
pub impl IsAudioDeviceInfo for AudioDeviceInfo with fn as_audio_device_info(
  self,
) {
  self
}

///|
pub extend AudioDeviceInfo with IsAudioDeviceInfo::{as_audio_device_info}

///|
pub impl @JavaLang.IsObject for AudioDeviceInfo with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AudioDeviceInfo with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioDeviceInfo#TYPE_AUX_LINE>
pub const AudioDeviceInfo_TYPE_AUX_LINE : Int32 = 19

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioDeviceInfo#TYPE_BLE_BROADCAST>
pub const AudioDeviceInfo_TYPE_BLE_BROADCAST : Int32 = 30

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioDeviceInfo#TYPE_BLE_HEADSET>
pub const AudioDeviceInfo_TYPE_BLE_HEADSET : Int32 = 26

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioDeviceInfo#TYPE_BLE_SPEAKER>
pub const AudioDeviceInfo_TYPE_BLE_SPEAKER : Int32 = 27

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioDeviceInfo#TYPE_BLUETOOTH_A2DP>
pub const AudioDeviceInfo_TYPE_BLUETOOTH_A2DP : Int32 = 8

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioDeviceInfo#TYPE_BLUETOOTH_SCO>
pub const AudioDeviceInfo_TYPE_BLUETOOTH_SCO : Int32 = 7

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioDeviceInfo#TYPE_BUILTIN_EARPIECE>
pub const AudioDeviceInfo_TYPE_BUILTIN_EARPIECE : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioDeviceInfo#TYPE_BUILTIN_MIC>
pub const AudioDeviceInfo_TYPE_BUILTIN_MIC : Int32 = 15

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioDeviceInfo#TYPE_BUILTIN_SPEAKER>
pub const AudioDeviceInfo_TYPE_BUILTIN_SPEAKER : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioDeviceInfo#TYPE_BUILTIN_SPEAKER_SAFE>
pub const AudioDeviceInfo_TYPE_BUILTIN_SPEAKER_SAFE : Int32 = 24

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioDeviceInfo#TYPE_BUS>
pub const AudioDeviceInfo_TYPE_BUS : Int32 = 21

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioDeviceInfo#TYPE_DOCK>
pub const AudioDeviceInfo_TYPE_DOCK : Int32 = 13

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioDeviceInfo#TYPE_DOCK_ANALOG>
pub const AudioDeviceInfo_TYPE_DOCK_ANALOG : Int32 = 31

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioDeviceInfo#TYPE_FM>
pub const AudioDeviceInfo_TYPE_FM : Int32 = 14

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioDeviceInfo#TYPE_FM_TUNER>
pub const AudioDeviceInfo_TYPE_FM_TUNER : Int32 = 16

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioDeviceInfo#TYPE_HDMI>
pub const AudioDeviceInfo_TYPE_HDMI : Int32 = 9

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioDeviceInfo#TYPE_HDMI_ARC>
pub const AudioDeviceInfo_TYPE_HDMI_ARC : Int32 = 10

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioDeviceInfo#TYPE_HDMI_EARC>
pub const AudioDeviceInfo_TYPE_HDMI_EARC : Int32 = 29

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioDeviceInfo#TYPE_HEARING_AID>
pub const AudioDeviceInfo_TYPE_HEARING_AID : Int32 = 23

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioDeviceInfo#TYPE_IP>
pub const AudioDeviceInfo_TYPE_IP : Int32 = 20

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioDeviceInfo#TYPE_LINE_ANALOG>
pub const AudioDeviceInfo_TYPE_LINE_ANALOG : Int32 = 5

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioDeviceInfo#TYPE_LINE_DIGITAL>
pub const AudioDeviceInfo_TYPE_LINE_DIGITAL : Int32 = 6

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioDeviceInfo#TYPE_REMOTE_SUBMIX>
pub const AudioDeviceInfo_TYPE_REMOTE_SUBMIX : Int32 = 25

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioDeviceInfo#TYPE_TELEPHONY>
pub const AudioDeviceInfo_TYPE_TELEPHONY : Int32 = 18

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioDeviceInfo#TYPE_TV_TUNER>
pub const AudioDeviceInfo_TYPE_TV_TUNER : Int32 = 17

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioDeviceInfo#TYPE_UNKNOWN>
pub const AudioDeviceInfo_TYPE_UNKNOWN : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioDeviceInfo#TYPE_USB_ACCESSORY>
pub const AudioDeviceInfo_TYPE_USB_ACCESSORY : Int32 = 12

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioDeviceInfo#TYPE_USB_DEVICE>
pub const AudioDeviceInfo_TYPE_USB_DEVICE : Int32 = 11

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioDeviceInfo#TYPE_USB_HEADSET>
pub const AudioDeviceInfo_TYPE_USB_HEADSET : Int32 = 22

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioDeviceInfo#TYPE_WIRED_HEADPHONES>
pub const AudioDeviceInfo_TYPE_WIRED_HEADPHONES : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioDeviceInfo#TYPE_WIRED_HEADSET>
pub const AudioDeviceInfo_TYPE_WIRED_HEADSET : Int32 = 3

///|
let m_audio_device_info__address : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioDeviceInfo", b"getAddress", b"()Ljava/lang/String;", false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioDeviceInfo#getAddress()>
pub fn AudioDeviceInfo::address(
  self : AudioDeviceInfo,
) -> String raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_audio_device_info__address.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
pub fn AudioDeviceInfo::address_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_audio_device_info__audio_descriptors : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioDeviceInfo", b"getAudioDescriptors", b"()Ljava/util/List;",
  false,
)

///|
/// signature: ()Ljava/util/List<Landroid/media/AudioDescriptor;>;
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioDeviceInfo#getAudioDescriptors()>
pub fn AudioDeviceInfo::audio_descriptors(
  self : AudioDeviceInfo,
) -> @JavaUtil.List[AudioDescriptor] raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_audio_device_info__audio_descriptors.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
pub fn AudioDeviceInfo::audio_descriptors_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_audio_device_info__audio_profiles : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioDeviceInfo", b"getAudioProfiles", b"()Ljava/util/List;", false,
)

///|
/// signature: ()Ljava/util/List<Landroid/media/AudioProfile;>;
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioDeviceInfo#getAudioProfiles()>
pub fn AudioDeviceInfo::audio_profiles(
  self : AudioDeviceInfo,
) -> @JavaUtil.List[AudioProfile] raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_audio_device_info__audio_profiles.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
pub fn AudioDeviceInfo::audio_profiles_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_audio_device_info__channel_counts : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioDeviceInfo", b"getChannelCounts", b"()[I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioDeviceInfo#getChannelCounts()>
pub fn AudioDeviceInfo::channel_counts(
  self : AudioDeviceInfo,
) -> @JniRuntime.JIntArray {
  let value = m_audio_device_info__channel_counts.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JIntArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JIntArray::from_jobject(obj)
  }
}

///|
let m_audio_device_info__channel_index_masks : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioDeviceInfo", b"getChannelIndexMasks", b"()[I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioDeviceInfo#getChannelIndexMasks()>
pub fn AudioDeviceInfo::channel_index_masks(
  self : AudioDeviceInfo,
) -> @JniRuntime.JIntArray {
  let value = m_audio_device_info__channel_index_masks.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JIntArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JIntArray::from_jobject(obj)
  }
}

///|
let m_audio_device_info__channel_masks : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioDeviceInfo", b"getChannelMasks", b"()[I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioDeviceInfo#getChannelMasks()>
pub fn AudioDeviceInfo::channel_masks(
  self : AudioDeviceInfo,
) -> @JniRuntime.JIntArray {
  let value = m_audio_device_info__channel_masks.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JIntArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JIntArray::from_jobject(obj)
  }
}

///|
let m_audio_device_info__encapsulation_metadata_types : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioDeviceInfo", b"getEncapsulationMetadataTypes", b"()[I", false,
)

///|
/// Returns an array of supported encapsulation metadata types for the device.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioDeviceInfo#getEncapsulationMetadataTypes()>
pub fn AudioDeviceInfo::encapsulation_metadata_types(
  self : AudioDeviceInfo,
) -> @JniRuntime.JIntArray raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_audio_device_info__encapsulation_metadata_types.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JIntArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JIntArray::from_jobject(obj)
  }
}

///|
pub fn AudioDeviceInfo::encapsulation_metadata_types_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_audio_device_info__encapsulation_modes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioDeviceInfo", b"getEncapsulationModes", b"()[I", false,
)

///|
/// Returns an array of supported encapsulation modes for the device.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioDeviceInfo#getEncapsulationModes()>
pub fn AudioDeviceInfo::encapsulation_modes(
  self : AudioDeviceInfo,
) -> @JniRuntime.JIntArray raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_audio_device_info__encapsulation_modes.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JIntArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JIntArray::from_jobject(obj)
  }
}

///|
pub fn AudioDeviceInfo::encapsulation_modes_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_audio_device_info__encodings : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioDeviceInfo", b"getEncodings", b"()[I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioDeviceInfo#getEncodings()>
pub fn AudioDeviceInfo::encodings(
  self : AudioDeviceInfo,
) -> @JniRuntime.JIntArray {
  let value = m_audio_device_info__encodings.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JIntArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JIntArray::from_jobject(obj)
  }
}

///|
let m_audio_device_info__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioDeviceInfo", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioDeviceInfo#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] AudioDeviceInfo::equals(
  self : AudioDeviceInfo,
  o : T,
) -> Bool {
  let value = m_audio_device_info__equals.invoke_bool_obj(
    self.0,
    o.as_object().as_jobject(),
  )
  value
}

///|
let m_audio_device_info__get_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioDeviceInfo", b"getType", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioDeviceInfo#getType()>
pub fn AudioDeviceInfo::get_type(self : AudioDeviceInfo) -> Int32 {
  let value = m_audio_device_info__get_type.invoke_i32_0(self.0)
  value
}

///|
let m_audio_device_info__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioDeviceInfo", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioDeviceInfo#hashCode()>
pub fn AudioDeviceInfo::hash_code(self : AudioDeviceInfo) -> Int32 {
  let value = m_audio_device_info__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_audio_device_info__id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioDeviceInfo", b"getId", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioDeviceInfo#getId()>
pub fn AudioDeviceInfo::id(self : AudioDeviceInfo) -> Int32 {
  let value = m_audio_device_info__id.invoke_i32_0(self.0)
  value
}

///|
let m_audio_device_info__is_sink : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioDeviceInfo", b"isSink", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioDeviceInfo#isSink()>
pub fn AudioDeviceInfo::is_sink(self : AudioDeviceInfo) -> Bool {
  let value = m_audio_device_info__is_sink.invoke_bool_0(self.0)
  value
}

///|
let m_audio_device_info__is_source : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioDeviceInfo", b"isSource", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioDeviceInfo#isSource()>
pub fn AudioDeviceInfo::is_source(self : AudioDeviceInfo) -> Bool {
  let value = m_audio_device_info__is_source.invoke_bool_0(self.0)
  value
}

///|
let m_audio_device_info__product_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioDeviceInfo", b"getProductName", b"()Ljava/lang/CharSequence;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioDeviceInfo#getProductName()>
pub fn AudioDeviceInfo::product_name(
  self : AudioDeviceInfo,
) -> @JavaLang.CharSequence? {
  let value = m_audio_device_info__product_name.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_audio_device_info__sample_rates : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioDeviceInfo", b"getSampleRates", b"()[I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioDeviceInfo#getSampleRates()>
pub fn AudioDeviceInfo::sample_rates(
  self : AudioDeviceInfo,
) -> @JniRuntime.JIntArray {
  let value = m_audio_device_info__sample_rates.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JIntArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JIntArray::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] AudioDeviceInfo::cast(
  obj : T,
) -> AudioDeviceInfo? {
  @JniRuntime.cast(obj.as_jobject())
}
