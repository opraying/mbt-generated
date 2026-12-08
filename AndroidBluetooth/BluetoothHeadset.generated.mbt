///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothHeadset>
/// java: android.bluetooth.BluetoothHeadset
pub struct BluetoothHeadset(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for BluetoothHeadset with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for BluetoothHeadset with fn from_jobject(obj) {
  BluetoothHeadset(obj)
}

///|
pub impl @JniRuntime.JavaObject for BluetoothHeadset with fn static_class_name() {
  Some(b"android/bluetooth/BluetoothHeadset")
}

///|
pub impl Eq for BluetoothHeadset with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for BluetoothHeadset with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for BluetoothHeadset with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend BluetoothHeadset with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend BluetoothHeadset with Eq::{equal, not_equal}

///|
pub extend BluetoothHeadset with Hash::{hash_combine, hash}

///|
pub extend BluetoothHeadset with Show::{output, to_string}

///|
pub impl @debug.Debug for BluetoothHeadset with fn to_repr(self) {
  @debug.Repr::opaque_(
    "BluetoothHeadset",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend BluetoothHeadset with @debug.Debug::{to_repr}

///|
pub(open) trait IsBluetoothHeadset {
  fn as_bluetooth_headset(Self) -> BluetoothHeadset
}

///|
pub impl IsBluetoothHeadset for BluetoothHeadset with fn as_bluetooth_headset(
  self,
) {
  self
}

///|
pub extend BluetoothHeadset with IsBluetoothHeadset::{as_bluetooth_headset}

///|
pub impl IsBluetoothProfile for BluetoothHeadset with fn as_bluetooth_profile(
  self,
) {
  BluetoothProfile::from_jobject(self.0)
}

///|
pub extend BluetoothHeadset with IsBluetoothProfile::{as_bluetooth_profile}

///|
pub impl @JavaLang.IsObject for BluetoothHeadset with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend BluetoothHeadset with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothHeadset#ACTION_AUDIO_STATE_CHANGED>
pub const BluetoothHeadset_ACTION_AUDIO_STATE_CHANGED : String = "android.bluetooth.headset.profile.action.AUDIO_STATE_CHANGED"

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothHeadset#ACTION_CONNECTION_STATE_CHANGED>
pub const BluetoothHeadset_ACTION_CONNECTION_STATE_CHANGED : String = "android.bluetooth.headset.profile.action.CONNECTION_STATE_CHANGED"

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothHeadset#ACTION_VENDOR_SPECIFIC_HEADSET_EVENT>
pub const BluetoothHeadset_ACTION_VENDOR_SPECIFIC_HEADSET_EVENT : String = "android.bluetooth.headset.action.VENDOR_SPECIFIC_HEADSET_EVENT"

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothHeadset#AT_CMD_TYPE_ACTION>
pub const BluetoothHeadset_AT_CMD_TYPE_ACTION : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothHeadset#AT_CMD_TYPE_BASIC>
pub const BluetoothHeadset_AT_CMD_TYPE_BASIC : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothHeadset#AT_CMD_TYPE_READ>
pub const BluetoothHeadset_AT_CMD_TYPE_READ : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothHeadset#AT_CMD_TYPE_SET>
pub const BluetoothHeadset_AT_CMD_TYPE_SET : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothHeadset#AT_CMD_TYPE_TEST>
pub const BluetoothHeadset_AT_CMD_TYPE_TEST : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothHeadset#EXTRA_VENDOR_SPECIFIC_HEADSET_EVENT_ARGS>
pub const BluetoothHeadset_EXTRA_VENDOR_SPECIFIC_HEADSET_EVENT_ARGS : String = "android.bluetooth.headset.extra.VENDOR_SPECIFIC_HEADSET_EVENT_ARGS"

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothHeadset#EXTRA_VENDOR_SPECIFIC_HEADSET_EVENT_CMD>
pub const BluetoothHeadset_EXTRA_VENDOR_SPECIFIC_HEADSET_EVENT_CMD : String = "android.bluetooth.headset.extra.VENDOR_SPECIFIC_HEADSET_EVENT_CMD"

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothHeadset#EXTRA_VENDOR_SPECIFIC_HEADSET_EVENT_CMD_TYPE>
pub const BluetoothHeadset_EXTRA_VENDOR_SPECIFIC_HEADSET_EVENT_CMD_TYPE : String = "android.bluetooth.headset.extra.VENDOR_SPECIFIC_HEADSET_EVENT_CMD_TYPE"

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothHeadset#STATE_AUDIO_CONNECTED>
pub const BluetoothHeadset_STATE_AUDIO_CONNECTED : Int32 = 12

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothHeadset#STATE_AUDIO_CONNECTING>
pub const BluetoothHeadset_STATE_AUDIO_CONNECTING : Int32 = 11

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothHeadset#STATE_AUDIO_DISCONNECTED>
pub const BluetoothHeadset_STATE_AUDIO_DISCONNECTED : Int32 = 10

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothHeadset#VENDOR_RESULT_CODE_COMMAND_ANDROID>
pub const BluetoothHeadset_VENDOR_RESULT_CODE_COMMAND_ANDROID : String = "+ANDROID"

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothHeadset#VENDOR_SPECIFIC_HEADSET_EVENT_COMPANY_ID_CATEGORY>
pub const BluetoothHeadset_VENDOR_SPECIFIC_HEADSET_EVENT_COMPANY_ID_CATEGORY : String = "android.bluetooth.headset.intent.category.companyid"

///|
let m_bluetooth_headset__connected_devices : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothHeadset", b"getConnectedDevices", b"()Ljava/util/List;",
  false,
)

///|
/// signature: ()Ljava/util/List<Landroid/bluetooth/BluetoothDevice;>;
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothHeadset#getConnectedDevices()>
pub fn BluetoothHeadset::connected_devices(
  self : BluetoothHeadset,
) -> @JavaUtil.List[BluetoothDevice]? {
  let value = m_bluetooth_headset__connected_devices.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.List::from_jobject(obj))
  }
}

///|
let m_bluetooth_headset__finalize : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothHeadset", b"finalize", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothHeadset#finalize()>
pub fn BluetoothHeadset::finalize(
  self : BluetoothHeadset,
) -> Unit raise @JniRuntime.JniError {
  m_bluetooth_headset__finalize.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_bluetooth_headset__get_connection_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothHeadset", b"getConnectionState", b"(Landroid/bluetooth/BluetoothDevice;)I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothHeadset#getConnectionState(android.bluetooth.BluetoothDevice)>
pub fn[T : IsBluetoothDevice] BluetoothHeadset::get_connection_state(
  self : BluetoothHeadset,
  device : T,
) -> Int32 {
  let value = m_bluetooth_headset__get_connection_state.invoke_i32_obj(
    self.0,
    device.as_bluetooth_device().as_jobject(),
  )
  value
}

///|
let m_bluetooth_headset__get_devices_matching_connection_states : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothHeadset", b"getDevicesMatchingConnectionStates", b"([I)Ljava/util/List;",
  false,
)

///|
/// signature: ([I)Ljava/util/List<Landroid/bluetooth/BluetoothDevice;>;
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothHeadset#getDevicesMatchingConnectionStates(int[])>
pub fn BluetoothHeadset::get_devices_matching_connection_states(
  self : BluetoothHeadset,
  states : @JniRuntime.JIntArray,
) -> @JavaUtil.List[BluetoothDevice]? {
  let value = m_bluetooth_headset__get_devices_matching_connection_states.invoke_obj_obj(
    self.0,
    states.as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.List::from_jobject(obj))
  }
}

///|
let m_bluetooth_headset__is_audio_connected : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothHeadset", b"isAudioConnected", b"(Landroid/bluetooth/BluetoothDevice;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothHeadset#isAudioConnected(android.bluetooth.BluetoothDevice)>
pub fn[T : IsBluetoothDevice] BluetoothHeadset::is_audio_connected(
  self : BluetoothHeadset,
  device : T,
) -> Bool {
  let value = m_bluetooth_headset__is_audio_connected.invoke_bool_obj(
    self.0,
    device.as_bluetooth_device().as_jobject(),
  )
  value
}

///|
let m_bluetooth_headset__is_noise_reduction_supported : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothHeadset", b"isNoiseReductionSupported", b"(Landroid/bluetooth/BluetoothDevice;)Z",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothHeadset#isNoiseReductionSupported(android.bluetooth.BluetoothDevice)>
pub fn[T : IsBluetoothDevice] BluetoothHeadset::is_noise_reduction_supported(
  self : BluetoothHeadset,
  device : T,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_bluetooth_headset__is_noise_reduction_supported.invoke_bool_obj(
    self.0,
    device.as_bluetooth_device().as_jobject(),
  )
  value
}

///|
pub fn BluetoothHeadset::is_noise_reduction_supported_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_bluetooth_headset__is_voice_recognition_supported : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothHeadset", b"isVoiceRecognitionSupported", b"(Landroid/bluetooth/BluetoothDevice;)Z",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothHeadset#isVoiceRecognitionSupported(android.bluetooth.BluetoothDevice)>
pub fn[T : IsBluetoothDevice] BluetoothHeadset::is_voice_recognition_supported(
  self : BluetoothHeadset,
  device : T,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_bluetooth_headset__is_voice_recognition_supported.invoke_bool_obj(
    self.0,
    device.as_bluetooth_device().as_jobject(),
  )
  value
}

///|
pub fn BluetoothHeadset::is_voice_recognition_supported_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_bluetooth_headset__send_vendor_specific_result_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothHeadset", b"sendVendorSpecificResultCode", b"(Landroid/bluetooth/BluetoothDevice;Ljava/lang/String;Ljava/lang/String;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothHeadset#sendVendorSpecificResultCode(android.bluetooth.BluetoothDevice,%20java.lang.String,%20java.lang.String)>
pub fn[T : IsBluetoothDevice] BluetoothHeadset::send_vendor_specific_result_code(
  self : BluetoothHeadset,
  device : T,
  command : String,
  arg : String,
) -> Bool {
  let args = m_bluetooth_headset__send_vendor_specific_result_code.borrow_args(
    3,
  )
  let held0 = device.as_bluetooth_device().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, command)
  args.set_string(2, arg)
  let value = m_bluetooth_headset__send_vendor_specific_result_code.invoke_bool(
    self.0,
    args,
  )
  args.drop_locals()
  m_bluetooth_headset__send_vendor_specific_result_code.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_bluetooth_headset__start_voice_recognition : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothHeadset", b"startVoiceRecognition", b"(Landroid/bluetooth/BluetoothDevice;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothHeadset#startVoiceRecognition(android.bluetooth.BluetoothDevice)>
pub fn[T : IsBluetoothDevice] BluetoothHeadset::start_voice_recognition(
  self : BluetoothHeadset,
  device : T,
) -> Bool {
  let value = m_bluetooth_headset__start_voice_recognition.invoke_bool_obj(
    self.0,
    device.as_bluetooth_device().as_jobject(),
  )
  value
}

///|
let m_bluetooth_headset__stop_voice_recognition : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothHeadset", b"stopVoiceRecognition", b"(Landroid/bluetooth/BluetoothDevice;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothHeadset#stopVoiceRecognition(android.bluetooth.BluetoothDevice)>
pub fn[T : IsBluetoothDevice] BluetoothHeadset::stop_voice_recognition(
  self : BluetoothHeadset,
  device : T,
) -> Bool {
  let value = m_bluetooth_headset__stop_voice_recognition.invoke_bool_obj(
    self.0,
    device.as_bluetooth_device().as_jobject(),
  )
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] BluetoothHeadset::cast(
  obj : T,
) -> BluetoothHeadset? {
  @JniRuntime.cast(obj.as_jobject())
}
