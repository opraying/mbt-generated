/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothProfile>
/// java: android.bluetooth.BluetoothProfile
pub struct BluetoothProfile(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for BluetoothProfile with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for BluetoothProfile with from_jobject(obj) {
  BluetoothProfile(obj)
}

pub impl @JniRuntime.JavaObject for BluetoothProfile with static_class_name() {
  Some(b"android/bluetooth/BluetoothProfile")
}

pub impl Eq for BluetoothProfile with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for BluetoothProfile with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for BluetoothProfile with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend BluetoothProfile with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend BluetoothProfile with Eq::{equal, not_equal}

pub extend BluetoothProfile with Hash::{hash_combine, hash}

pub extend BluetoothProfile with Show::{output, to_string}

pub impl @debug.Debug for BluetoothProfile with to_repr(self) {
  @debug.Repr::opaque_("BluetoothProfile", @debug.Repr::literal(self.0.to_string()))
}

pub extend BluetoothProfile with @debug.Debug::{to_repr}

pub(open) trait IsBluetoothProfile {
  as_bluetooth_profile(Self) -> BluetoothProfile
}

pub impl IsBluetoothProfile for BluetoothProfile with as_bluetooth_profile(self) {
  self
}

pub extend BluetoothProfile with IsBluetoothProfile::{as_bluetooth_profile}

pub impl @JavaLang.IsObject for BluetoothProfile with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend BluetoothProfile with @JavaLang.IsObject::{as_object}

/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothProfile#A2DP>
pub const BluetoothProfile_A2DP : Int = 2

/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothProfile#CSIP_SET_COORDINATOR>
pub const BluetoothProfile_CSIP_SET_COORDINATOR : Int = 25

/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothProfile#EXTRA_PREVIOUS_STATE>
pub const BluetoothProfile_EXTRA_PREVIOUS_STATE : String = "android.bluetooth.profile.extra.PREVIOUS_STATE"

/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothProfile#EXTRA_STATE>
pub const BluetoothProfile_EXTRA_STATE : String = "android.bluetooth.profile.extra.STATE"

/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothProfile#GATT>
pub const BluetoothProfile_GATT : Int = 7

/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothProfile#GATT_SERVER>
pub const BluetoothProfile_GATT_SERVER : Int = 8

/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothProfile#HAP_CLIENT>
pub const BluetoothProfile_HAP_CLIENT : Int = 28

/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothProfile#HEADSET>
pub const BluetoothProfile_HEADSET : Int = 1

/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothProfile#HEALTH>
pub const BluetoothProfile_HEALTH : Int = 3

/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothProfile#HEARING_AID>
pub const BluetoothProfile_HEARING_AID : Int = 21

/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothProfile#HID_DEVICE>
pub const BluetoothProfile_HID_DEVICE : Int = 19

/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothProfile#LE_AUDIO>
pub const BluetoothProfile_LE_AUDIO : Int = 22

/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothProfile#SAP>
pub const BluetoothProfile_SAP : Int = 10

/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothProfile#STATE_CONNECTED>
pub const BluetoothProfile_STATE_CONNECTED : Int = 2

/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothProfile#STATE_CONNECTING>
pub const BluetoothProfile_STATE_CONNECTING : Int = 1

/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothProfile#STATE_DISCONNECTED>
pub const BluetoothProfile_STATE_DISCONNECTED : Int = 0

/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothProfile#STATE_DISCONNECTING>
pub const BluetoothProfile_STATE_DISCONNECTING : Int = 3

let m_bluetooth_profile__connected_devices : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/bluetooth/BluetoothProfile", b"getConnectedDevices", b"()Ljava/util/List;", false)
/// signature: ()Ljava/util/List<Landroid/bluetooth/BluetoothDevice;>;
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothProfile#getConnectedDevices()>
pub fn BluetoothProfile::connected_devices(self : BluetoothProfile) -> @JavaUtil.List[BluetoothDevice]? {
  let value = m_bluetooth_profile__connected_devices.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.List::from_jobject(obj))
  }
}

let m_bluetooth_profile__get_connection_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/bluetooth/BluetoothProfile", b"getConnectionState", b"(Landroid/bluetooth/BluetoothDevice;)I", false)
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothProfile#getConnectionState(android.bluetooth.BluetoothDevice)>
pub fn[T : IsBluetoothDevice] BluetoothProfile::get_connection_state(self : BluetoothProfile, arg0 : T) -> Int {
  let value = m_bluetooth_profile__get_connection_state.invoke_i32_obj(self.0, arg0.as_bluetooth_device().as_jobject())
  value
}

let m_bluetooth_profile__get_devices_matching_connection_states : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/bluetooth/BluetoothProfile", b"getDevicesMatchingConnectionStates", b"([I)Ljava/util/List;", false)
/// signature: ([I)Ljava/util/List<Landroid/bluetooth/BluetoothDevice;>;
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothProfile#getDevicesMatchingConnectionStates(int[])>
pub fn BluetoothProfile::get_devices_matching_connection_states(self : BluetoothProfile, arg0 : @JniRuntime.JIntArray) -> @JavaUtil.List[BluetoothDevice]? {
  let value = m_bluetooth_profile__get_devices_matching_connection_states.invoke_obj_obj(self.0, arg0.as_jobject())
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.List::from_jobject(obj))
  }
}

pub fn[T : @JniRuntime.JavaObject] BluetoothProfile::cast(obj : T) -> BluetoothProfile? {
  @JniRuntime.cast(obj.as_jobject())
}

