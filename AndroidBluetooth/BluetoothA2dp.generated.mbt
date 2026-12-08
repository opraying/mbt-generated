///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothA2dp>
/// java: android.bluetooth.BluetoothA2dp
pub struct BluetoothA2dp(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for BluetoothA2dp with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for BluetoothA2dp with fn from_jobject(obj) {
  BluetoothA2dp(obj)
}

///|
pub impl @JniRuntime.JavaObject for BluetoothA2dp with fn static_class_name() {
  Some(b"android/bluetooth/BluetoothA2dp")
}

///|
pub impl Eq for BluetoothA2dp with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for BluetoothA2dp with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for BluetoothA2dp with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend BluetoothA2dp with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend BluetoothA2dp with Eq::{equal, not_equal}

///|
pub extend BluetoothA2dp with Hash::{hash_combine, hash}

///|
pub extend BluetoothA2dp with Show::{output, to_string}

///|
pub impl @debug.Debug for BluetoothA2dp with fn to_repr(self) {
  @debug.Repr::opaque_(
    "BluetoothA2dp",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend BluetoothA2dp with @debug.Debug::{to_repr}

///|
pub(open) trait IsBluetoothA2dp {
  fn as_bluetooth_a2dp(Self) -> BluetoothA2dp
}

///|
pub impl IsBluetoothA2dp for BluetoothA2dp with fn as_bluetooth_a2dp(self) {
  self
}

///|
pub extend BluetoothA2dp with IsBluetoothA2dp::{as_bluetooth_a2dp}

///|
pub impl IsBluetoothProfile for BluetoothA2dp with fn as_bluetooth_profile(self) {
  BluetoothProfile::from_jobject(self.0)
}

///|
pub extend BluetoothA2dp with IsBluetoothProfile::{as_bluetooth_profile}

///|
pub impl @JavaLang.IsObject for BluetoothA2dp with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend BluetoothA2dp with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothA2dp#ACTION_CONNECTION_STATE_CHANGED>
pub const BluetoothA2dp_ACTION_CONNECTION_STATE_CHANGED : String = "android.bluetooth.a2dp.profile.action.CONNECTION_STATE_CHANGED"

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothA2dp#ACTION_PLAYING_STATE_CHANGED>
pub const BluetoothA2dp_ACTION_PLAYING_STATE_CHANGED : String = "android.bluetooth.a2dp.profile.action.PLAYING_STATE_CHANGED"

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothA2dp#STATE_NOT_PLAYING>
pub const BluetoothA2dp_STATE_NOT_PLAYING : Int32 = 11

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothA2dp#STATE_PLAYING>
pub const BluetoothA2dp_STATE_PLAYING : Int32 = 10

///|
let m_bluetooth_a2dp__connected_devices : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothA2dp", b"getConnectedDevices", b"()Ljava/util/List;",
  false,
)

///|
/// signature: ()Ljava/util/List<Landroid/bluetooth/BluetoothDevice;>;
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothA2dp#getConnectedDevices()>
pub fn BluetoothA2dp::connected_devices(
  self : BluetoothA2dp,
) -> @JavaUtil.List[BluetoothDevice]? {
  let value = m_bluetooth_a2dp__connected_devices.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.List::from_jobject(obj))
  }
}

///|
let m_bluetooth_a2dp__finalize : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothA2dp", b"finalize", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothA2dp#finalize()>
pub fn BluetoothA2dp::finalize(self : BluetoothA2dp) -> Unit {
  m_bluetooth_a2dp__finalize.invoke_void_0(self.0)
}

///|
let m_bluetooth_a2dp__get_connection_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothA2dp", b"getConnectionState", b"(Landroid/bluetooth/BluetoothDevice;)I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothA2dp#getConnectionState(android.bluetooth.BluetoothDevice)>
pub fn[T : IsBluetoothDevice] BluetoothA2dp::get_connection_state(
  self : BluetoothA2dp,
  device : T,
) -> Int32 {
  let value = m_bluetooth_a2dp__get_connection_state.invoke_i32_obj(
    self.0,
    device.as_bluetooth_device().as_jobject(),
  )
  value
}

///|
let m_bluetooth_a2dp__get_devices_matching_connection_states : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothA2dp", b"getDevicesMatchingConnectionStates", b"([I)Ljava/util/List;",
  false,
)

///|
/// signature: ([I)Ljava/util/List<Landroid/bluetooth/BluetoothDevice;>;
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothA2dp#getDevicesMatchingConnectionStates(int[])>
pub fn BluetoothA2dp::get_devices_matching_connection_states(
  self : BluetoothA2dp,
  states : @JniRuntime.JIntArray,
) -> @JavaUtil.List[BluetoothDevice]? {
  let value = m_bluetooth_a2dp__get_devices_matching_connection_states.invoke_obj_obj(
    self.0,
    states.as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.List::from_jobject(obj))
  }
}

///|
let m_bluetooth_a2dp__is_a2dp_playing : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothA2dp", b"isA2dpPlaying", b"(Landroid/bluetooth/BluetoothDevice;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothA2dp#isA2dpPlaying(android.bluetooth.BluetoothDevice)>
pub fn[T : IsBluetoothDevice] BluetoothA2dp::is_a2dp_playing(
  self : BluetoothA2dp,
  device : T,
) -> Bool {
  let value = m_bluetooth_a2dp__is_a2dp_playing.invoke_bool_obj(
    self.0,
    device.as_bluetooth_device().as_jobject(),
  )
  value
}

///|
let m_bluetooth_a2dp__supported_codec_types : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothA2dp", b"getSupportedCodecTypes", b"()Ljava/util/Collection;",
  false,
)

///|
/// signature: ()Ljava/util/Collection<Landroid/bluetooth/BluetoothCodecType;>;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothA2dp#getSupportedCodecTypes()>
pub fn BluetoothA2dp::supported_codec_types(
  self : BluetoothA2dp,
) -> @JavaUtil.Collection[BluetoothCodecType] raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_bluetooth_a2dp__supported_codec_types.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.Collection::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.Collection::from_jobject(obj)
  }
}

///|
pub fn BluetoothA2dp::supported_codec_types_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
pub fn[T : @JniRuntime.JavaObject] BluetoothA2dp::cast(
  obj : T,
) -> BluetoothA2dp? {
  @JniRuntime.cast(obj.as_jobject())
}
