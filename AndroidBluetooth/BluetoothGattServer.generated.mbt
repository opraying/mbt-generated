///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGattServer>
/// java: android.bluetooth.BluetoothGattServer
pub struct BluetoothGattServer(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for BluetoothGattServer with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for BluetoothGattServer with fn from_jobject(
  obj,
) {
  BluetoothGattServer(obj)
}

///|
pub impl @JniRuntime.JavaObject for BluetoothGattServer with fn static_class_name() {
  Some(b"android/bluetooth/BluetoothGattServer")
}

///|
pub impl Eq for BluetoothGattServer with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for BluetoothGattServer with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for BluetoothGattServer with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend BluetoothGattServer with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend BluetoothGattServer with Eq::{equal, not_equal}

///|
pub extend BluetoothGattServer with Hash::{hash_combine, hash}

///|
pub extend BluetoothGattServer with Show::{output, to_string}

///|
pub impl @debug.Debug for BluetoothGattServer with fn to_repr(self) {
  @debug.Repr::opaque_(
    "BluetoothGattServer",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend BluetoothGattServer with @debug.Debug::{to_repr}

///|
pub(open) trait IsBluetoothGattServer {
  fn as_bluetooth_gatt_server(Self) -> BluetoothGattServer
}

///|
pub impl IsBluetoothGattServer for BluetoothGattServer with fn as_bluetooth_gatt_server(
  self,
) {
  self
}

///|
pub extend BluetoothGattServer with IsBluetoothGattServer::{
  as_bluetooth_gatt_server,
}

///|
pub impl IsBluetoothProfile for BluetoothGattServer with fn as_bluetooth_profile(
  self,
) {
  BluetoothProfile::from_jobject(self.0)
}

///|
pub extend BluetoothGattServer with IsBluetoothProfile::{as_bluetooth_profile}

///|
pub impl @JavaLang.IsObject for BluetoothGattServer with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend BluetoothGattServer with @JavaLang.IsObject::{as_object}

///|
let m_bluetooth_gatt_server__add_service : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothGattServer", b"addService", b"(Landroid/bluetooth/BluetoothGattService;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGattServer#addService(android.bluetooth.BluetoothGattService)>
pub fn[T : IsBluetoothGattService] BluetoothGattServer::add_service(
  self : BluetoothGattServer,
  service : T,
) -> Bool {
  let value = m_bluetooth_gatt_server__add_service.invoke_bool_obj(
    self.0,
    service.as_bluetooth_gatt_service().as_jobject(),
  )
  value
}

///|
let m_bluetooth_gatt_server__cancel_connection : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothGattServer", b"cancelConnection", b"(Landroid/bluetooth/BluetoothDevice;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGattServer#cancelConnection(android.bluetooth.BluetoothDevice)>
pub fn[T : IsBluetoothDevice] BluetoothGattServer::cancel_connection(
  self : BluetoothGattServer,
  device : T,
) -> Unit {
  m_bluetooth_gatt_server__cancel_connection.invoke_void_obj(
    self.0,
    device.as_bluetooth_device().as_jobject(),
  )
}

///|
let m_bluetooth_gatt_server__clear_services : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothGattServer", b"clearServices", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGattServer#clearServices()>
pub fn BluetoothGattServer::clear_services(self : BluetoothGattServer) -> Unit {
  m_bluetooth_gatt_server__clear_services.invoke_void_0(self.0)
}

///|
let m_bluetooth_gatt_server__close : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothGattServer", b"close", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGattServer#close()>
pub fn BluetoothGattServer::close(self : BluetoothGattServer) -> Unit {
  m_bluetooth_gatt_server__close.invoke_void_0(self.0)
}

///|
let m_bluetooth_gatt_server__connect : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothGattServer", b"connect", b"(Landroid/bluetooth/BluetoothDevice;Z)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGattServer#connect(android.bluetooth.BluetoothDevice,%20boolean)>
pub fn[T : IsBluetoothDevice] BluetoothGattServer::connect(
  self : BluetoothGattServer,
  device : T,
  auto_connect : Bool,
) -> Bool {
  let value = m_bluetooth_gatt_server__connect.invoke_bool_obj_bool(
    self.0,
    device.as_bluetooth_device().as_jobject(),
    auto_connect,
  )
  value
}

///|
let m_bluetooth_gatt_server__connected_devices : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothGattServer", b"getConnectedDevices", b"()Ljava/util/List;",
  false,
)

///|
/// signature: ()Ljava/util/List<Landroid/bluetooth/BluetoothDevice;>;
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGattServer#getConnectedDevices()>
pub fn BluetoothGattServer::connected_devices(
  self : BluetoothGattServer,
) -> @JavaUtil.List[BluetoothDevice]? {
  let value = m_bluetooth_gatt_server__connected_devices.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.List::from_jobject(obj))
  }
}

///|
let m_bluetooth_gatt_server__get_connection_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothGattServer", b"getConnectionState", b"(Landroid/bluetooth/BluetoothDevice;)I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGattServer#getConnectionState(android.bluetooth.BluetoothDevice)>
pub fn[T : IsBluetoothDevice] BluetoothGattServer::get_connection_state(
  self : BluetoothGattServer,
  device : T,
) -> Int32 {
  let value = m_bluetooth_gatt_server__get_connection_state.invoke_i32_obj(
    self.0,
    device.as_bluetooth_device().as_jobject(),
  )
  value
}

///|
let m_bluetooth_gatt_server__get_devices_matching_connection_states : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothGattServer", b"getDevicesMatchingConnectionStates",
  b"([I)Ljava/util/List;", false,
)

///|
/// signature: ([I)Ljava/util/List<Landroid/bluetooth/BluetoothDevice;>;
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGattServer#getDevicesMatchingConnectionStates(int[])>
pub fn BluetoothGattServer::get_devices_matching_connection_states(
  self : BluetoothGattServer,
  states : @JniRuntime.JIntArray,
) -> @JavaUtil.List[BluetoothDevice]? {
  let value = m_bluetooth_gatt_server__get_devices_matching_connection_states.invoke_obj_obj(
    self.0,
    states.as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.List::from_jobject(obj))
  }
}

///|
let m_bluetooth_gatt_server__get_service : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothGattServer", b"getService", b"(Ljava/util/UUID;)Landroid/bluetooth/BluetoothGattService;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGattServer#getService(java.util.UUID)>
pub fn[T : @JavaUtil.IsUUID] BluetoothGattServer::get_service(
  self : BluetoothGattServer,
  uuid : T,
) -> BluetoothGattService? {
  let value = m_bluetooth_gatt_server__get_service.invoke_obj_obj(
    self.0,
    uuid.as_uuid().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(BluetoothGattService::from_jobject(obj))
  }
}

///|
let m_bluetooth_gatt_server__notify_characteristic_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothGattServer", b"notifyCharacteristicChanged", b"(Landroid/bluetooth/BluetoothDevice;Landroid/bluetooth/BluetoothGattCharacteristic;Z)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGattServer#notifyCharacteristicChanged(android.bluetooth.BluetoothDevice,%20android.bluetooth.BluetoothGattCharacteristic,%20boolean)>
pub fn[T0 : IsBluetoothDevice, T1 : IsBluetoothGattCharacteristic] BluetoothGattServer::notify_characteristic_changed(
  self : BluetoothGattServer,
  device : T0,
  characteristic : T1,
  confirm : Bool,
) -> Bool {
  let args = m_bluetooth_gatt_server__notify_characteristic_changed.borrow_args(
    3,
  )
  let held0 = device.as_bluetooth_device().as_jobject()
  args.set_obj(0, held0)
  let held1 = characteristic.as_bluetooth_gatt_characteristic().as_jobject()
  args.set_obj(1, held1)
  args.set_bool(2, confirm)
  let value = m_bluetooth_gatt_server__notify_characteristic_changed.invoke_bool(
    self.0,
    args,
  )
  m_bluetooth_gatt_server__notify_characteristic_changed.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_bluetooth_gatt_server__notify_characteristic_changed_array_byte : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothGattServer", b"notifyCharacteristicChanged", b"(Landroid/bluetooth/BluetoothDevice;Landroid/bluetooth/BluetoothGattCharacteristic;Z[B)I",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGattServer#notifyCharacteristicChanged(android.bluetooth.BluetoothDevice,%20android.bluetooth.BluetoothGattCharacteristic,%20boolean,%20byte[])>
pub fn[T0 : IsBluetoothDevice, T1 : IsBluetoothGattCharacteristic] BluetoothGattServer::notify_characteristic_changed_array_byte(
  self : BluetoothGattServer,
  device : T0,
  characteristic : T1,
  confirm : Bool,
  value : @JniRuntime.JByteArray,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_bluetooth_gatt_server__notify_characteristic_changed_array_byte.borrow_args(
    4,
  )
  let held0 = device.as_bluetooth_device().as_jobject()
  args.set_obj(0, held0)
  let held1 = characteristic.as_bluetooth_gatt_characteristic().as_jobject()
  args.set_obj(1, held1)
  args.set_bool(2, confirm)
  let held3 = value.as_jobject()
  args.set_obj(3, held3)
  let value = m_bluetooth_gatt_server__notify_characteristic_changed_array_byte.invoke_i32(
    self.0,
    args,
  )
  m_bluetooth_gatt_server__notify_characteristic_changed_array_byte.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held3)
  value
}

///|
pub fn BluetoothGattServer::notify_characteristic_changed_array_byte_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_bluetooth_gatt_server__read_phy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothGattServer", b"readPhy", b"(Landroid/bluetooth/BluetoothDevice;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGattServer#readPhy(android.bluetooth.BluetoothDevice)>
pub fn[T : IsBluetoothDevice] BluetoothGattServer::read_phy(
  self : BluetoothGattServer,
  device : T,
) -> Unit {
  m_bluetooth_gatt_server__read_phy.invoke_void_obj(
    self.0,
    device.as_bluetooth_device().as_jobject(),
  )
}

///|
let m_bluetooth_gatt_server__remove_service : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothGattServer", b"removeService", b"(Landroid/bluetooth/BluetoothGattService;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGattServer#removeService(android.bluetooth.BluetoothGattService)>
pub fn[T : IsBluetoothGattService] BluetoothGattServer::remove_service(
  self : BluetoothGattServer,
  service : T,
) -> Bool {
  let value = m_bluetooth_gatt_server__remove_service.invoke_bool_obj(
    self.0,
    service.as_bluetooth_gatt_service().as_jobject(),
  )
  value
}

///|
let m_bluetooth_gatt_server__send_response : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothGattServer", b"sendResponse", b"(Landroid/bluetooth/BluetoothDevice;III[B)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGattServer#sendResponse(android.bluetooth.BluetoothDevice,%20int,%20int,%20int,%20byte[])>
pub fn[T : IsBluetoothDevice] BluetoothGattServer::send_response(
  self : BluetoothGattServer,
  device : T,
  request_id : Int32,
  status : Int32,
  offset : Int32,
  value : @JniRuntime.JByteArray,
) -> Bool {
  let args = m_bluetooth_gatt_server__send_response.borrow_args(5)
  let held0 = device.as_bluetooth_device().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, request_id)
  args.set_i32(2, status)
  args.set_i32(3, offset)
  let held4 = value.as_jobject()
  args.set_obj(4, held4)
  let value = m_bluetooth_gatt_server__send_response.invoke_bool(self.0, args)
  m_bluetooth_gatt_server__send_response.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held4)
  value
}

///|
let m_bluetooth_gatt_server__services : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothGattServer", b"getServices", b"()Ljava/util/List;",
  false,
)

///|
/// signature: ()Ljava/util/List<Landroid/bluetooth/BluetoothGattService;>;
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGattServer#getServices()>
pub fn BluetoothGattServer::services(
  self : BluetoothGattServer,
) -> @JavaUtil.List[BluetoothGattService]? {
  let value = m_bluetooth_gatt_server__services.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.List::from_jobject(obj))
  }
}

///|
let m_bluetooth_gatt_server__set_preferred_phy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothGattServer", b"setPreferredPhy", b"(Landroid/bluetooth/BluetoothDevice;III)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGattServer#setPreferredPhy(android.bluetooth.BluetoothDevice,%20int,%20int,%20int)>
pub fn[T : IsBluetoothDevice] BluetoothGattServer::set_preferred_phy(
  self : BluetoothGattServer,
  device : T,
  tx_phy : Int32,
  rx_phy : Int32,
  phy_options : Int32,
) -> Unit {
  let args = m_bluetooth_gatt_server__set_preferred_phy.borrow_args(4)
  let held0 = device.as_bluetooth_device().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, tx_phy)
  args.set_i32(2, rx_phy)
  args.set_i32(3, phy_options)
  m_bluetooth_gatt_server__set_preferred_phy.invoke_void(self.0, args)
  m_bluetooth_gatt_server__set_preferred_phy.release_args()
  @JniRuntime.keepalive(held0)
}

///|
pub fn[T : @JniRuntime.JavaObject] BluetoothGattServer::cast(
  obj : T,
) -> BluetoothGattServer? {
  @JniRuntime.cast(obj.as_jobject())
}
