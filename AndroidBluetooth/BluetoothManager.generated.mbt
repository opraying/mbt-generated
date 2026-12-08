///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothManager>
/// java: android.bluetooth.BluetoothManager
pub struct BluetoothManager(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for BluetoothManager with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for BluetoothManager with fn from_jobject(obj) {
  BluetoothManager(obj)
}

///|
pub impl @JniRuntime.JavaObject for BluetoothManager with fn static_class_name() {
  Some(b"android/bluetooth/BluetoothManager")
}

///|
pub impl Eq for BluetoothManager with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for BluetoothManager with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for BluetoothManager with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend BluetoothManager with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend BluetoothManager with Eq::{equal, not_equal}

///|
pub extend BluetoothManager with Hash::{hash_combine, hash}

///|
pub extend BluetoothManager with Show::{output, to_string}

///|
pub impl @debug.Debug for BluetoothManager with fn to_repr(self) {
  @debug.Repr::opaque_(
    "BluetoothManager",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend BluetoothManager with @debug.Debug::{to_repr}

///|
pub(open) trait IsBluetoothManager {
  fn as_bluetooth_manager(Self) -> BluetoothManager
}

///|
pub impl IsBluetoothManager for BluetoothManager with fn as_bluetooth_manager(
  self,
) {
  self
}

///|
pub extend BluetoothManager with IsBluetoothManager::{as_bluetooth_manager}

///|
pub impl @JavaLang.IsObject for BluetoothManager with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend BluetoothManager with @JavaLang.IsObject::{as_object}

///|
let m_bluetooth_manager__adapter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothManager", b"getAdapter", b"()Landroid/bluetooth/BluetoothAdapter;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothManager#getAdapter()>
pub fn BluetoothManager::adapter(self : BluetoothManager) -> BluetoothAdapter? {
  let value = m_bluetooth_manager__adapter.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(BluetoothAdapter::from_jobject(obj))
  }
}

///|
let m_bluetooth_manager__get_connected_devices : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothManager", b"getConnectedDevices", b"(I)Ljava/util/List;",
  false,
)

///|
/// signature: (I)Ljava/util/List<Landroid/bluetooth/BluetoothDevice;>;
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothManager#getConnectedDevices(int)>
pub fn BluetoothManager::get_connected_devices(
  self : BluetoothManager,
  profile : Int32,
) -> @JavaUtil.List[BluetoothDevice]? {
  let value = m_bluetooth_manager__get_connected_devices.invoke_obj_i32(
    self.0,
    profile,
  )
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.List::from_jobject(obj))
  }
}

///|
let m_bluetooth_manager__get_connection_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothManager", b"getConnectionState", b"(Landroid/bluetooth/BluetoothDevice;I)I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothManager#getConnectionState(android.bluetooth.BluetoothDevice,%20int)>
pub fn[T : IsBluetoothDevice] BluetoothManager::get_connection_state(
  self : BluetoothManager,
  device : T,
  profile : Int32,
) -> Int32 {
  let value = m_bluetooth_manager__get_connection_state.invoke_i32_obj_i32(
    self.0,
    device.as_bluetooth_device().as_jobject(),
    profile,
  )
  value
}

///|
let m_bluetooth_manager__get_devices_matching_connection_states : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothManager", b"getDevicesMatchingConnectionStates", b"(I[I)Ljava/util/List;",
  false,
)

///|
/// signature: (I[I)Ljava/util/List<Landroid/bluetooth/BluetoothDevice;>;
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothManager#getDevicesMatchingConnectionStates(int,%20int[])>
pub fn BluetoothManager::get_devices_matching_connection_states(
  self : BluetoothManager,
  profile : Int32,
  states : @JniRuntime.JIntArray,
) -> @JavaUtil.List[BluetoothDevice]? {
  let value = m_bluetooth_manager__get_devices_matching_connection_states.invoke_obj_i32_obj(
    self.0,
    profile,
    states.as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.List::from_jobject(obj))
  }
}

///|
let m_bluetooth_manager__open_gatt_server : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothManager", b"openGattServer", b"(Landroid/content/Context;Landroid/bluetooth/BluetoothGattServerCallback;)Landroid/bluetooth/BluetoothGattServer;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothManager#openGattServer(android.content.Context,%20android.bluetooth.BluetoothGattServerCallback)>
pub fn[T0 : @AndroidContent.IsContext, T1 : IsBluetoothGattServerCallback] BluetoothManager::open_gatt_server(
  self : BluetoothManager,
  context : T0,
  callback : T1,
) -> BluetoothGattServer? {
  let value = m_bluetooth_manager__open_gatt_server.invoke_obj_obj_obj(
    self.0,
    context.as_context().as_jobject(),
    callback.as_bluetooth_gatt_server_callback().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(BluetoothGattServer::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] BluetoothManager::cast(
  obj : T,
) -> BluetoothManager? {
  @JniRuntime.cast(obj.as_jobject())
}
