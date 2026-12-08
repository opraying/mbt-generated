///|
/// Class providing information on a microphone.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MicrophoneInfo>
/// java: android.media.MicrophoneInfo
pub struct MicrophoneInfo(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MicrophoneInfo with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MicrophoneInfo with fn from_jobject(obj) {
  MicrophoneInfo(obj)
}

///|
pub impl @JniRuntime.JavaObject for MicrophoneInfo with fn static_class_name() {
  Some(b"android/media/MicrophoneInfo")
}

///|
pub impl Eq for MicrophoneInfo with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MicrophoneInfo with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MicrophoneInfo with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MicrophoneInfo with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MicrophoneInfo with Eq::{equal, not_equal}

///|
pub extend MicrophoneInfo with Hash::{hash_combine, hash}

///|
pub extend MicrophoneInfo with Show::{output, to_string}

///|
pub impl @debug.Debug for MicrophoneInfo with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MicrophoneInfo",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MicrophoneInfo with @debug.Debug::{to_repr}

///|
pub(open) trait IsMicrophoneInfo {
  fn as_microphone_info(Self) -> MicrophoneInfo
}

///|
pub impl IsMicrophoneInfo for MicrophoneInfo with fn as_microphone_info(self) {
  self
}

///|
pub extend MicrophoneInfo with IsMicrophoneInfo::{as_microphone_info}

///|
pub impl @JavaLang.IsObject for MicrophoneInfo with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MicrophoneInfo with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/media/MicrophoneInfo#CHANNEL_MAPPING_DIRECT>
pub const MicrophoneInfo_CHANNEL_MAPPING_DIRECT : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/media/MicrophoneInfo#CHANNEL_MAPPING_PROCESSED>
pub const MicrophoneInfo_CHANNEL_MAPPING_PROCESSED : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/media/MicrophoneInfo#DIRECTIONALITY_BI_DIRECTIONAL>
pub const MicrophoneInfo_DIRECTIONALITY_BI_DIRECTIONAL : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/media/MicrophoneInfo#DIRECTIONALITY_CARDIOID>
pub const MicrophoneInfo_DIRECTIONALITY_CARDIOID : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/media/MicrophoneInfo#DIRECTIONALITY_HYPER_CARDIOID>
pub const MicrophoneInfo_DIRECTIONALITY_HYPER_CARDIOID : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/media/MicrophoneInfo#DIRECTIONALITY_OMNI>
pub const MicrophoneInfo_DIRECTIONALITY_OMNI : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/media/MicrophoneInfo#DIRECTIONALITY_SUPER_CARDIOID>
pub const MicrophoneInfo_DIRECTIONALITY_SUPER_CARDIOID : Int32 = 5

///|
/// Docs: <https://developer.android.com/reference/android/media/MicrophoneInfo#DIRECTIONALITY_UNKNOWN>
pub const MicrophoneInfo_DIRECTIONALITY_UNKNOWN : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/media/MicrophoneInfo#GROUP_UNKNOWN>
pub const MicrophoneInfo_GROUP_UNKNOWN : Int32 = -1

///|
/// Docs: <https://developer.android.com/reference/android/media/MicrophoneInfo#INDEX_IN_THE_GROUP_UNKNOWN>
pub const MicrophoneInfo_INDEX_IN_THE_GROUP_UNKNOWN : Int32 = -1

///|
/// Docs: <https://developer.android.com/reference/android/media/MicrophoneInfo#LOCATION_MAINBODY>
pub const MicrophoneInfo_LOCATION_MAINBODY : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/media/MicrophoneInfo#LOCATION_MAINBODY_MOVABLE>
pub const MicrophoneInfo_LOCATION_MAINBODY_MOVABLE : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/media/MicrophoneInfo#LOCATION_PERIPHERAL>
pub const MicrophoneInfo_LOCATION_PERIPHERAL : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/media/MicrophoneInfo#LOCATION_UNKNOWN>
pub const MicrophoneInfo_LOCATION_UNKNOWN : Int32 = 0

///|
let f_microphone_info__orientation_unknown : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/media/MicrophoneInfo", b"ORIENTATION_UNKNOWN", b"Landroid/media/MicrophoneInfo$Coordinate3F;",
  true,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MicrophoneInfo#ORIENTATION_UNKNOWN>
pub fn MicrophoneInfo::get_orientation_unknown() -> MicrophoneInfo_Coordinate3F? raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  match f_microphone_info__orientation_unknown.get_static_obj() {
    None => None
    Some(obj) => Some(MicrophoneInfo_Coordinate3F::from_jobject(obj))
  }
}

///|
pub fn MicrophoneInfo::orientation_unknown_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let f_microphone_info__position_unknown : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/media/MicrophoneInfo", b"POSITION_UNKNOWN", b"Landroid/media/MicrophoneInfo$Coordinate3F;",
  true,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MicrophoneInfo#POSITION_UNKNOWN>
pub fn MicrophoneInfo::get_position_unknown() -> MicrophoneInfo_Coordinate3F? raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  match f_microphone_info__position_unknown.get_static_obj() {
    None => None
    Some(obj) => Some(MicrophoneInfo_Coordinate3F::from_jobject(obj))
  }
}

///|
pub fn MicrophoneInfo::position_unknown_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let f_microphone_info__sensitivity_unknown : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/media/MicrophoneInfo", b"SENSITIVITY_UNKNOWN", b"F", true,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MicrophoneInfo#SENSITIVITY_UNKNOWN>
pub fn MicrophoneInfo::get_sensitivity_unknown() -> Float raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  f_microphone_info__sensitivity_unknown.get_static_f32()
}

///|
pub fn MicrophoneInfo::sensitivity_unknown_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let f_microphone_info__spl_unknown : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/media/MicrophoneInfo", b"SPL_UNKNOWN", b"F", true,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MicrophoneInfo#SPL_UNKNOWN>
pub fn MicrophoneInfo::get_spl_unknown() -> Float raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  f_microphone_info__spl_unknown.get_static_f32()
}

///|
pub fn MicrophoneInfo::spl_unknown_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_microphone_info__address : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MicrophoneInfo", b"getAddress", b"()Ljava/lang/String;", false,
)

///|
/// Returns The "address" string of the microphone that corresponds to the address returned by `AudioDeviceInfo#getAddress()`
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MicrophoneInfo#getAddress()>
pub fn MicrophoneInfo::address(
  self : MicrophoneInfo,
) -> String raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_microphone_info__address.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
pub fn MicrophoneInfo::address_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_microphone_info__channel_mapping : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MicrophoneInfo", b"getChannelMapping", b"()Ljava/util/List;", false,
)

///|
/// Returns a `android.util.Pair` list for channel mapping, which indicating how this microphone is used by each channels or a capture stream.
/// signature: ()Ljava/util/List<Landroid/util/Pair<Ljava/lang/Integer;Ljava/lang/Integer;>;>;
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MicrophoneInfo#getChannelMapping()>
pub fn MicrophoneInfo::channel_mapping(
  self : MicrophoneInfo,
) -> @JavaUtil.List[@AndroidUtil.Pair[@JavaLang.Integer, @JavaLang.Integer]]? raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_microphone_info__channel_mapping.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.List::from_jobject(obj))
  }
}

///|
pub fn MicrophoneInfo::channel_mapping_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_microphone_info__description : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MicrophoneInfo", b"getDescription", b"()Ljava/lang/String;", false,
)

///|
/// Returns alphanumeric code that uniquely identifies the device.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MicrophoneInfo#getDescription()>
pub fn MicrophoneInfo::description(
  self : MicrophoneInfo,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_microphone_info__description.invoke_string_0(self.0)
  value
}

///|
pub fn MicrophoneInfo::description_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_microphone_info__directionality : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MicrophoneInfo", b"getDirectionality", b"()I", false,
)

///|
/// Returns the directionality of microphone.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MicrophoneInfo#getDirectionality()>
pub fn MicrophoneInfo::directionality(
  self : MicrophoneInfo,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_microphone_info__directionality.invoke_i32_0(self.0)
  value
}

///|
pub fn MicrophoneInfo::directionality_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_microphone_info__frequency_response : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MicrophoneInfo", b"getFrequencyResponse", b"()Ljava/util/List;",
  false,
)

///|
/// Returns a `android.util.Pair` list of frequency responses.
/// signature: ()Ljava/util/List<Landroid/util/Pair<Ljava/lang/Float;Ljava/lang/Float;>;>;
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MicrophoneInfo#getFrequencyResponse()>
pub fn MicrophoneInfo::frequency_response(
  self : MicrophoneInfo,
) -> @JavaUtil.List[@AndroidUtil.Pair[@JavaLang.JFloat, @JavaLang.JFloat]]? raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_microphone_info__frequency_response.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.List::from_jobject(obj))
  }
}

///|
pub fn MicrophoneInfo::frequency_response_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_microphone_info__get_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MicrophoneInfo", b"getType", b"()I", false,
)

///|
/// Returns the device type identifier of the microphone (e.g AudioDeviceInfo.TYPE_BUILTIN_MIC).
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MicrophoneInfo#getType()>
pub fn MicrophoneInfo::get_type(
  self : MicrophoneInfo,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_microphone_info__get_type.invoke_i32_0(self.0)
  value
}

///|
pub fn MicrophoneInfo::get_type_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_microphone_info__group : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MicrophoneInfo", b"getGroup", b"()I", false,
)

///|
/// Returns A device group id that can be used to group together microphones on the same peripheral, attachments or logical groups.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MicrophoneInfo#getGroup()>
pub fn MicrophoneInfo::group(
  self : MicrophoneInfo,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_microphone_info__group.invoke_i32_0(self.0)
  value
}

///|
pub fn MicrophoneInfo::group_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_microphone_info__id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MicrophoneInfo", b"getId", b"()I", false,
)

///|
/// Returns The system unique device ID that corresponds to the id returned by `AudioDeviceInfo#getId()`.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MicrophoneInfo#getId()>
pub fn MicrophoneInfo::id(
  self : MicrophoneInfo,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_microphone_info__id.invoke_i32_0(self.0)
  value
}

///|
pub fn MicrophoneInfo::id_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_microphone_info__index_in_the_group : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MicrophoneInfo", b"getIndexInTheGroup", b"()I", false,
)

///|
/// Returns unique index for device within its group.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MicrophoneInfo#getIndexInTheGroup()>
pub fn MicrophoneInfo::index_in_the_group(
  self : MicrophoneInfo,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_microphone_info__index_in_the_group.invoke_i32_0(self.0)
  value
}

///|
pub fn MicrophoneInfo::index_in_the_group_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_microphone_info__location : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MicrophoneInfo", b"getLocation", b"()I", false,
)

///|
/// Returns the location of the microphone.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MicrophoneInfo#getLocation()>
pub fn MicrophoneInfo::location(
  self : MicrophoneInfo,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_microphone_info__location.invoke_i32_0(self.0)
  value
}

///|
pub fn MicrophoneInfo::location_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_microphone_info__max_spl : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MicrophoneInfo", b"getMaxSpl", b"()F", false,
)

///|
/// Returns the level in dB of the maximum SPL supported by the device at 1000Hz.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MicrophoneInfo#getMaxSpl()>
pub fn MicrophoneInfo::max_spl(
  self : MicrophoneInfo,
) -> Float raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_microphone_info__max_spl.invoke_f32_0(self.0)
  value
}

///|
pub fn MicrophoneInfo::max_spl_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_microphone_info__min_spl : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MicrophoneInfo", b"getMinSpl", b"()F", false,
)

///|
/// Returns the level in dB of the minimum SPL that can be registered by the device at 1000Hz.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MicrophoneInfo#getMinSpl()>
pub fn MicrophoneInfo::min_spl(
  self : MicrophoneInfo,
) -> Float raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_microphone_info__min_spl.invoke_f32_0(self.0)
  value
}

///|
pub fn MicrophoneInfo::min_spl_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_microphone_info__orientation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MicrophoneInfo", b"getOrientation", b"()Landroid/media/MicrophoneInfo$Coordinate3F;",
  false,
)

///|
/// Returns A `Coordinate3F` object that represents the orientation of microphone.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MicrophoneInfo#getOrientation()>
pub fn MicrophoneInfo::orientation(
  self : MicrophoneInfo,
) -> MicrophoneInfo_Coordinate3F? raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_microphone_info__orientation.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(MicrophoneInfo_Coordinate3F::from_jobject(obj))
  }
}

///|
pub fn MicrophoneInfo::orientation_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_microphone_info__position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MicrophoneInfo", b"getPosition", b"()Landroid/media/MicrophoneInfo$Coordinate3F;",
  false,
)

///|
/// Returns A `Coordinate3F` object that represents the geometric location of microphone in meters.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MicrophoneInfo#getPosition()>
pub fn MicrophoneInfo::position(
  self : MicrophoneInfo,
) -> MicrophoneInfo_Coordinate3F? raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_microphone_info__position.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(MicrophoneInfo_Coordinate3F::from_jobject(obj))
  }
}

///|
pub fn MicrophoneInfo::position_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_microphone_info__sensitivity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MicrophoneInfo", b"getSensitivity", b"()F", false,
)

///|
/// Returns the level in dBFS produced by a 1000Hz tone at 94 dB SPL.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MicrophoneInfo#getSensitivity()>
pub fn MicrophoneInfo::sensitivity(
  self : MicrophoneInfo,
) -> Float raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_microphone_info__sensitivity.invoke_f32_0(self.0)
  value
}

///|
pub fn MicrophoneInfo::sensitivity_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
pub fn[T : @JniRuntime.JavaObject] MicrophoneInfo::cast(
  obj : T,
) -> MicrophoneInfo? {
  @JniRuntime.cast(obj.as_jobject())
}
