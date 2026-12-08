///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothHearingAid>
/// java: android.bluetooth.BluetoothHearingAid
pub struct BluetoothHearingAid(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for BluetoothHearingAid with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for BluetoothHearingAid with fn from_jobject(
  obj,
) {
  BluetoothHearingAid(obj)
}

///|
pub impl @JniRuntime.JavaObject for BluetoothHearingAid with fn static_class_name() {
  Some(b"android/bluetooth/BluetoothHearingAid")
}

///|
pub impl Eq for BluetoothHearingAid with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for BluetoothHearingAid with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for BluetoothHearingAid with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend BluetoothHearingAid with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend BluetoothHearingAid with Eq::{equal, not_equal}

///|
pub extend BluetoothHearingAid with Hash::{hash_combine, hash}

///|
pub extend BluetoothHearingAid with Show::{output, to_string}

///|
pub impl @debug.Debug for BluetoothHearingAid with fn to_repr(self) {
  @debug.Repr::opaque_(
    "BluetoothHearingAid",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend BluetoothHearingAid with @debug.Debug::{to_repr}

///|
pub(open) trait IsBluetoothHearingAid {
  fn as_bluetooth_hearing_aid(Self) -> BluetoothHearingAid
}

///|
pub impl IsBluetoothHearingAid for BluetoothHearingAid with fn as_bluetooth_hearing_aid(
  self,
) {
  self
}

///|
pub extend BluetoothHearingAid with IsBluetoothHearingAid::{
  as_bluetooth_hearing_aid,
}

///|
pub impl IsBluetoothProfile for BluetoothHearingAid with fn as_bluetooth_profile(
  self,
) {
  BluetoothProfile::from_jobject(self.0)
}

///|
pub extend BluetoothHearingAid with IsBluetoothProfile::{as_bluetooth_profile}

///|
pub impl @JavaLang.IsObject for BluetoothHearingAid with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend BluetoothHearingAid with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothHearingAid#ACTION_CONNECTION_STATE_CHANGED>
pub const BluetoothHearingAid_ACTION_CONNECTION_STATE_CHANGED : String = "android.bluetooth.hearingaid.profile.action.CONNECTION_STATE_CHANGED"

///|
let m_bluetooth_hearing_aid__connected_devices : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothHearingAid", b"getConnectedDevices", b"()Ljava/util/List;",
  false,
)

///|
/// signature: ()Ljava/util/List<Landroid/bluetooth/BluetoothDevice;>;
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothHearingAid#getConnectedDevices()>
pub fn BluetoothHearingAid::connected_devices(
  self : BluetoothHearingAid,
) -> @JavaUtil.List[BluetoothDevice] raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_bluetooth_hearing_aid__connected_devices.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
pub fn BluetoothHearingAid::connected_devices_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_bluetooth_hearing_aid__get_connection_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothHearingAid", b"getConnectionState", b"(Landroid/bluetooth/BluetoothDevice;)I",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothHearingAid#getConnectionState(android.bluetooth.BluetoothDevice)>
pub fn[T : IsBluetoothDevice] BluetoothHearingAid::get_connection_state(
  self : BluetoothHearingAid,
  device : T,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_bluetooth_hearing_aid__get_connection_state.invoke_i32_obj(
    self.0,
    device.as_bluetooth_device().as_jobject(),
  )
  value
}

///|
pub fn BluetoothHearingAid::get_connection_state_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_bluetooth_hearing_aid__get_devices_matching_connection_states : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothHearingAid", b"getDevicesMatchingConnectionStates",
  b"([I)Ljava/util/List;", false,
)

///|
/// signature: ([I)Ljava/util/List<Landroid/bluetooth/BluetoothDevice;>;
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothHearingAid#getDevicesMatchingConnectionStates(int[])>
pub fn BluetoothHearingAid::get_devices_matching_connection_states(
  self : BluetoothHearingAid,
  states : @JniRuntime.JIntArray,
) -> @JavaUtil.List[BluetoothDevice] raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_bluetooth_hearing_aid__get_devices_matching_connection_states.invoke_obj_obj(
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
pub fn BluetoothHearingAid::get_devices_matching_connection_states_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
pub fn[T : @JniRuntime.JavaObject] BluetoothHearingAid::cast(
  obj : T,
) -> BluetoothHearingAid? {
  @JniRuntime.cast(obj.as_jobject())
}
