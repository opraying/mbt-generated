///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothLeAudio>
/// java: android.bluetooth.BluetoothLeAudio
pub struct BluetoothLeAudio(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for BluetoothLeAudio with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for BluetoothLeAudio with fn from_jobject(obj) {
  BluetoothLeAudio(obj)
}

///|
pub impl @JniRuntime.JavaObject for BluetoothLeAudio with fn static_class_name() {
  Some(b"android/bluetooth/BluetoothLeAudio")
}

///|
pub impl Eq for BluetoothLeAudio with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for BluetoothLeAudio with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for BluetoothLeAudio with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend BluetoothLeAudio with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend BluetoothLeAudio with Eq::{equal, not_equal}

///|
pub extend BluetoothLeAudio with Hash::{hash_combine, hash}

///|
pub extend BluetoothLeAudio with Show::{output, to_string}

///|
pub impl @debug.Debug for BluetoothLeAudio with fn to_repr(self) {
  @debug.Repr::opaque_(
    "BluetoothLeAudio",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend BluetoothLeAudio with @debug.Debug::{to_repr}

///|
pub(open) trait IsBluetoothLeAudio {
  fn as_bluetooth_le_audio(Self) -> BluetoothLeAudio
}

///|
pub impl IsBluetoothLeAudio for BluetoothLeAudio with fn as_bluetooth_le_audio(
  self,
) {
  self
}

///|
pub extend BluetoothLeAudio with IsBluetoothLeAudio::{as_bluetooth_le_audio}

///|
pub impl IsBluetoothProfile for BluetoothLeAudio with fn as_bluetooth_profile(
  self,
) {
  BluetoothProfile::from_jobject(self.0)
}

///|
pub extend BluetoothLeAudio with IsBluetoothProfile::{as_bluetooth_profile}

///|
pub impl @JavaLang.IsAutoCloseable for BluetoothLeAudio with fn as_auto_closeable(
  self,
) {
  @JavaLang.AutoCloseable::from_jobject(self.0)
}

///|
pub extend BluetoothLeAudio with @JavaLang.IsAutoCloseable::{as_auto_closeable}

///|
pub impl @JavaLang.IsObject for BluetoothLeAudio with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend BluetoothLeAudio with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothLeAudio#ACTION_LE_AUDIO_CONNECTION_STATE_CHANGED>
pub const BluetoothLeAudio_ACTION_LE_AUDIO_CONNECTION_STATE_CHANGED : String = "android.bluetooth.action.LE_AUDIO_CONNECTION_STATE_CHANGED"

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothLeAudio#GROUP_ID_INVALID>
pub const BluetoothLeAudio_GROUP_ID_INVALID : Int32 = -1

///|
let m_bluetooth_le_audio__close : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothLeAudio", b"close", b"()V", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothLeAudio#close()>
pub fn BluetoothLeAudio::close(
  self : BluetoothLeAudio,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  m_bluetooth_le_audio__close.invoke_void_0(self.0)
}

///|
pub fn BluetoothLeAudio::close_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_bluetooth_le_audio__connected_devices : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothLeAudio", b"getConnectedDevices", b"()Ljava/util/List;",
  false,
)

///|
/// signature: ()Ljava/util/List<Landroid/bluetooth/BluetoothDevice;>;
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothLeAudio#getConnectedDevices()>
pub fn BluetoothLeAudio::connected_devices(
  self : BluetoothLeAudio,
) -> @JavaUtil.List[BluetoothDevice] raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_bluetooth_le_audio__connected_devices.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
pub fn BluetoothLeAudio::connected_devices_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_bluetooth_le_audio__finalize : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothLeAudio", b"finalize", b"()V", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothLeAudio#finalize()>
pub fn BluetoothLeAudio::finalize(
  self : BluetoothLeAudio,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  m_bluetooth_le_audio__finalize.invoke_void_0(self.0)
}

///|
pub fn BluetoothLeAudio::finalize_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_bluetooth_le_audio__get_connected_group_lead_device : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothLeAudio", b"getConnectedGroupLeadDevice", b"(I)Landroid/bluetooth/BluetoothDevice;",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothLeAudio#getConnectedGroupLeadDevice(int)>
pub fn BluetoothLeAudio::get_connected_group_lead_device(
  self : BluetoothLeAudio,
  group_id : Int32,
) -> BluetoothDevice? raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_bluetooth_le_audio__get_connected_group_lead_device.invoke_obj_i32(
    self.0,
    group_id,
  )
  match value {
    None => None
    Some(obj) => Some(BluetoothDevice::from_jobject(obj))
  }
}

///|
pub fn BluetoothLeAudio::get_connected_group_lead_device_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_bluetooth_le_audio__get_connection_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothLeAudio", b"getConnectionState", b"(Landroid/bluetooth/BluetoothDevice;)I",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothLeAudio#getConnectionState(android.bluetooth.BluetoothDevice)>
pub fn[T : IsBluetoothDevice] BluetoothLeAudio::get_connection_state(
  self : BluetoothLeAudio,
  device : T,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_bluetooth_le_audio__get_connection_state.invoke_i32_obj(
    self.0,
    device.as_bluetooth_device().as_jobject(),
  )
  value
}

///|
pub fn BluetoothLeAudio::get_connection_state_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_bluetooth_le_audio__get_devices_matching_connection_states : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothLeAudio", b"getDevicesMatchingConnectionStates", b"([I)Ljava/util/List;",
  false,
)

///|
/// signature: ([I)Ljava/util/List<Landroid/bluetooth/BluetoothDevice;>;
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothLeAudio#getDevicesMatchingConnectionStates(int[])>
pub fn BluetoothLeAudio::get_devices_matching_connection_states(
  self : BluetoothLeAudio,
  states : @JniRuntime.JIntArray,
) -> @JavaUtil.List[BluetoothDevice] raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_bluetooth_le_audio__get_devices_matching_connection_states.invoke_obj_obj(
    self.0,
    states.as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
pub fn BluetoothLeAudio::get_devices_matching_connection_states_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_bluetooth_le_audio__get_group_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothLeAudio", b"getGroupId", b"(Landroid/bluetooth/BluetoothDevice;)I",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothLeAudio#getGroupId(android.bluetooth.BluetoothDevice)>
pub fn[T : IsBluetoothDevice] BluetoothLeAudio::get_group_id(
  self : BluetoothLeAudio,
  device : T,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_bluetooth_le_audio__get_group_id.invoke_i32_obj(
    self.0,
    device.as_bluetooth_device().as_jobject(),
  )
  value
}

///|
pub fn BluetoothLeAudio::get_group_id_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
pub fn[T : @JniRuntime.JavaObject] BluetoothLeAudio::cast(
  obj : T,
) -> BluetoothLeAudio? {
  @JniRuntime.cast(obj.as_jobject())
}
