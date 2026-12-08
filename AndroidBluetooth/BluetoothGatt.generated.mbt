///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGatt>
/// java: android.bluetooth.BluetoothGatt
pub struct BluetoothGatt(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for BluetoothGatt with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for BluetoothGatt with fn from_jobject(obj) {
  BluetoothGatt(obj)
}

///|
pub impl @JniRuntime.JavaObject for BluetoothGatt with fn static_class_name() {
  Some(b"android/bluetooth/BluetoothGatt")
}

///|
pub impl Eq for BluetoothGatt with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for BluetoothGatt with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for BluetoothGatt with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend BluetoothGatt with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend BluetoothGatt with Eq::{equal, not_equal}

///|
pub extend BluetoothGatt with Hash::{hash_combine, hash}

///|
pub extend BluetoothGatt with Show::{output, to_string}

///|
pub impl @debug.Debug for BluetoothGatt with fn to_repr(self) {
  @debug.Repr::opaque_(
    "BluetoothGatt",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend BluetoothGatt with @debug.Debug::{to_repr}

///|
pub(open) trait IsBluetoothGatt {
  fn as_bluetooth_gatt(Self) -> BluetoothGatt
}

///|
pub impl IsBluetoothGatt for BluetoothGatt with fn as_bluetooth_gatt(self) {
  self
}

///|
pub extend BluetoothGatt with IsBluetoothGatt::{as_bluetooth_gatt}

///|
pub impl IsBluetoothProfile for BluetoothGatt with fn as_bluetooth_profile(self) {
  BluetoothProfile::from_jobject(self.0)
}

///|
pub extend BluetoothGatt with IsBluetoothProfile::{as_bluetooth_profile}

///|
pub impl @JavaLang.IsObject for BluetoothGatt with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend BluetoothGatt with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGatt#CONNECTION_PRIORITY_BALANCED>
pub const BluetoothGatt_CONNECTION_PRIORITY_BALANCED : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGatt#CONNECTION_PRIORITY_DCK>
pub const BluetoothGatt_CONNECTION_PRIORITY_DCK : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGatt#CONNECTION_PRIORITY_HIGH>
pub const BluetoothGatt_CONNECTION_PRIORITY_HIGH : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGatt#CONNECTION_PRIORITY_LOW_POWER>
pub const BluetoothGatt_CONNECTION_PRIORITY_LOW_POWER : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGatt#GATT_CONNECTION_CONGESTED>
pub const BluetoothGatt_GATT_CONNECTION_CONGESTED : Int32 = 143

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGatt#GATT_CONNECTION_TIMEOUT>
pub const BluetoothGatt_GATT_CONNECTION_TIMEOUT : Int32 = 147

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGatt#GATT_FAILURE>
pub const BluetoothGatt_GATT_FAILURE : Int32 = 257

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGatt#GATT_INSUFFICIENT_AUTHENTICATION>
pub const BluetoothGatt_GATT_INSUFFICIENT_AUTHENTICATION : Int32 = 5

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGatt#GATT_INSUFFICIENT_AUTHORIZATION>
pub const BluetoothGatt_GATT_INSUFFICIENT_AUTHORIZATION : Int32 = 8

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGatt#GATT_INSUFFICIENT_ENCRYPTION>
pub const BluetoothGatt_GATT_INSUFFICIENT_ENCRYPTION : Int32 = 15

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGatt#GATT_INVALID_ATTRIBUTE_LENGTH>
pub const BluetoothGatt_GATT_INVALID_ATTRIBUTE_LENGTH : Int32 = 13

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGatt#GATT_INVALID_OFFSET>
pub const BluetoothGatt_GATT_INVALID_OFFSET : Int32 = 7

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGatt#GATT_READ_NOT_PERMITTED>
pub const BluetoothGatt_GATT_READ_NOT_PERMITTED : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGatt#GATT_REQUEST_NOT_SUPPORTED>
pub const BluetoothGatt_GATT_REQUEST_NOT_SUPPORTED : Int32 = 6

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGatt#GATT_SUCCESS>
pub const BluetoothGatt_GATT_SUCCESS : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGatt#GATT_WRITE_NOT_PERMITTED>
pub const BluetoothGatt_GATT_WRITE_NOT_PERMITTED : Int32 = 3

///|
let m_bluetooth_gatt__abort_reliable_write : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothGatt", b"abortReliableWrite", b"(Landroid/bluetooth/BluetoothDevice;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGatt#abortReliableWrite(android.bluetooth.BluetoothDevice)>
pub fn[T : IsBluetoothDevice] BluetoothGatt::abort_reliable_write(
  self : BluetoothGatt,
  m_device : T,
) -> Unit {
  m_bluetooth_gatt__abort_reliable_write.invoke_void_obj(
    self.0,
    m_device.as_bluetooth_device().as_jobject(),
  )
}

///|
let m_bluetooth_gatt__abort_reliable_write_noargs : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothGatt", b"abortReliableWrite", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGatt#abortReliableWrite()>
pub fn BluetoothGatt::abort_reliable_write_noargs(self : BluetoothGatt) -> Unit {
  m_bluetooth_gatt__abort_reliable_write_noargs.invoke_void_0(self.0)
}

///|
let m_bluetooth_gatt__begin_reliable_write : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothGatt", b"beginReliableWrite", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGatt#beginReliableWrite()>
pub fn BluetoothGatt::begin_reliable_write(self : BluetoothGatt) -> Bool {
  let value = m_bluetooth_gatt__begin_reliable_write.invoke_bool_0(self.0)
  value
}

///|
let m_bluetooth_gatt__close : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothGatt", b"close", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGatt#close()>
pub fn BluetoothGatt::close(self : BluetoothGatt) -> Unit {
  m_bluetooth_gatt__close.invoke_void_0(self.0)
}

///|
let m_bluetooth_gatt__connect : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothGatt", b"connect", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGatt#connect()>
pub fn BluetoothGatt::connect(self : BluetoothGatt) -> Bool {
  let value = m_bluetooth_gatt__connect.invoke_bool_0(self.0)
  value
}

///|
let m_bluetooth_gatt__connected_devices : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothGatt", b"getConnectedDevices", b"()Ljava/util/List;",
  false,
)

///|
/// signature: ()Ljava/util/List<Landroid/bluetooth/BluetoothDevice;>;
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGatt#getConnectedDevices()>
pub fn BluetoothGatt::connected_devices(
  self : BluetoothGatt,
) -> @JavaUtil.List[BluetoothDevice]? {
  let value = m_bluetooth_gatt__connected_devices.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.List::from_jobject(obj))
  }
}

///|
let m_bluetooth_gatt__device : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothGatt", b"getDevice", b"()Landroid/bluetooth/BluetoothDevice;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGatt#getDevice()>
pub fn BluetoothGatt::device(self : BluetoothGatt) -> BluetoothDevice? {
  let value = m_bluetooth_gatt__device.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(BluetoothDevice::from_jobject(obj))
  }
}

///|
let m_bluetooth_gatt__disconnect : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothGatt", b"disconnect", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGatt#disconnect()>
pub fn BluetoothGatt::disconnect(self : BluetoothGatt) -> Unit {
  m_bluetooth_gatt__disconnect.invoke_void_0(self.0)
}

///|
let m_bluetooth_gatt__discover_services : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothGatt", b"discoverServices", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGatt#discoverServices()>
pub fn BluetoothGatt::discover_services(self : BluetoothGatt) -> Bool {
  let value = m_bluetooth_gatt__discover_services.invoke_bool_0(self.0)
  value
}

///|
let m_bluetooth_gatt__execute_reliable_write : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothGatt", b"executeReliableWrite", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGatt#executeReliableWrite()>
pub fn BluetoothGatt::execute_reliable_write(self : BluetoothGatt) -> Bool {
  let value = m_bluetooth_gatt__execute_reliable_write.invoke_bool_0(self.0)
  value
}

///|
let m_bluetooth_gatt__get_connection_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothGatt", b"getConnectionState", b"(Landroid/bluetooth/BluetoothDevice;)I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGatt#getConnectionState(android.bluetooth.BluetoothDevice)>
pub fn[T : IsBluetoothDevice] BluetoothGatt::get_connection_state(
  self : BluetoothGatt,
  device : T,
) -> Int32 {
  let value = m_bluetooth_gatt__get_connection_state.invoke_i32_obj(
    self.0,
    device.as_bluetooth_device().as_jobject(),
  )
  value
}

///|
let m_bluetooth_gatt__get_devices_matching_connection_states : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothGatt", b"getDevicesMatchingConnectionStates", b"([I)Ljava/util/List;",
  false,
)

///|
/// signature: ([I)Ljava/util/List<Landroid/bluetooth/BluetoothDevice;>;
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGatt#getDevicesMatchingConnectionStates(int[])>
pub fn BluetoothGatt::get_devices_matching_connection_states(
  self : BluetoothGatt,
  states : @JniRuntime.JIntArray,
) -> @JavaUtil.List[BluetoothDevice]? {
  let value = m_bluetooth_gatt__get_devices_matching_connection_states.invoke_obj_obj(
    self.0,
    states.as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.List::from_jobject(obj))
  }
}

///|
let m_bluetooth_gatt__get_service : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothGatt", b"getService", b"(Ljava/util/UUID;)Landroid/bluetooth/BluetoothGattService;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGatt#getService(java.util.UUID)>
pub fn[T : @JavaUtil.IsUUID] BluetoothGatt::get_service(
  self : BluetoothGatt,
  uuid : T,
) -> BluetoothGattService? {
  let value = m_bluetooth_gatt__get_service.invoke_obj_obj(
    self.0,
    uuid.as_uuid().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(BluetoothGattService::from_jobject(obj))
  }
}

///|
let m_bluetooth_gatt__read_characteristic : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothGatt", b"readCharacteristic", b"(Landroid/bluetooth/BluetoothGattCharacteristic;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGatt#readCharacteristic(android.bluetooth.BluetoothGattCharacteristic)>
pub fn[T : IsBluetoothGattCharacteristic] BluetoothGatt::read_characteristic(
  self : BluetoothGatt,
  characteristic : T,
) -> Bool {
  let value = m_bluetooth_gatt__read_characteristic.invoke_bool_obj(
    self.0,
    characteristic.as_bluetooth_gatt_characteristic().as_jobject(),
  )
  value
}

///|
let m_bluetooth_gatt__read_descriptor : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothGatt", b"readDescriptor", b"(Landroid/bluetooth/BluetoothGattDescriptor;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGatt#readDescriptor(android.bluetooth.BluetoothGattDescriptor)>
pub fn[T : IsBluetoothGattDescriptor] BluetoothGatt::read_descriptor(
  self : BluetoothGatt,
  descriptor : T,
) -> Bool {
  let value = m_bluetooth_gatt__read_descriptor.invoke_bool_obj(
    self.0,
    descriptor.as_bluetooth_gatt_descriptor().as_jobject(),
  )
  value
}

///|
let m_bluetooth_gatt__read_phy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothGatt", b"readPhy", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGatt#readPhy()>
pub fn BluetoothGatt::read_phy(self : BluetoothGatt) -> Unit {
  m_bluetooth_gatt__read_phy.invoke_void_0(self.0)
}

///|
let m_bluetooth_gatt__read_remote_rssi : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothGatt", b"readRemoteRssi", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGatt#readRemoteRssi()>
pub fn BluetoothGatt::read_remote_rssi(self : BluetoothGatt) -> Bool {
  let value = m_bluetooth_gatt__read_remote_rssi.invoke_bool_0(self.0)
  value
}

///|
let m_bluetooth_gatt__request_connection_priority : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothGatt", b"requestConnectionPriority", b"(I)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGatt#requestConnectionPriority(int)>
pub fn BluetoothGatt::request_connection_priority(
  self : BluetoothGatt,
  connection_priority : Int32,
) -> Bool {
  let value = m_bluetooth_gatt__request_connection_priority.invoke_bool_i32(
    self.0,
    connection_priority,
  )
  value
}

///|
let m_bluetooth_gatt__request_mtu : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothGatt", b"requestMtu", b"(I)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGatt#requestMtu(int)>
pub fn BluetoothGatt::request_mtu(self : BluetoothGatt, mtu : Int32) -> Bool {
  let value = m_bluetooth_gatt__request_mtu.invoke_bool_i32(self.0, mtu)
  value
}

///|
let m_bluetooth_gatt__services : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothGatt", b"getServices", b"()Ljava/util/List;", false,
)

///|
/// signature: ()Ljava/util/List<Landroid/bluetooth/BluetoothGattService;>;
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGatt#getServices()>
pub fn BluetoothGatt::services(
  self : BluetoothGatt,
) -> @JavaUtil.List[BluetoothGattService]? {
  let value = m_bluetooth_gatt__services.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.List::from_jobject(obj))
  }
}

///|
let m_bluetooth_gatt__set_characteristic_notification : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothGatt", b"setCharacteristicNotification", b"(Landroid/bluetooth/BluetoothGattCharacteristic;Z)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGatt#setCharacteristicNotification(android.bluetooth.BluetoothGattCharacteristic,%20boolean)>
pub fn[T : IsBluetoothGattCharacteristic] BluetoothGatt::set_characteristic_notification(
  self : BluetoothGatt,
  characteristic : T,
  enable : Bool,
) -> Bool {
  let value = m_bluetooth_gatt__set_characteristic_notification.invoke_bool_obj_bool(
    self.0,
    characteristic.as_bluetooth_gatt_characteristic().as_jobject(),
    enable,
  )
  value
}

///|
let m_bluetooth_gatt__set_preferred_phy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothGatt", b"setPreferredPhy", b"(III)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGatt#setPreferredPhy(int,%20int,%20int)>
pub fn BluetoothGatt::set_preferred_phy(
  self : BluetoothGatt,
  tx_phy : Int32,
  rx_phy : Int32,
  phy_options : Int32,
) -> Unit {
  let args = m_bluetooth_gatt__set_preferred_phy.borrow_args(3)
  args.set_i32(0, tx_phy)
  args.set_i32(1, rx_phy)
  args.set_i32(2, phy_options)
  m_bluetooth_gatt__set_preferred_phy.invoke_void(self.0, args)
  m_bluetooth_gatt__set_preferred_phy.release_args()
}

///|
let m_bluetooth_gatt__write_characteristic : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothGatt", b"writeCharacteristic", b"(Landroid/bluetooth/BluetoothGattCharacteristic;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGatt#writeCharacteristic(android.bluetooth.BluetoothGattCharacteristic)>
pub fn[T : IsBluetoothGattCharacteristic] BluetoothGatt::write_characteristic(
  self : BluetoothGatt,
  characteristic : T,
) -> Bool {
  let value = m_bluetooth_gatt__write_characteristic.invoke_bool_obj(
    self.0,
    characteristic.as_bluetooth_gatt_characteristic().as_jobject(),
  )
  value
}

///|
let m_bluetooth_gatt__write_characteristic_array_byte_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothGatt", b"writeCharacteristic", b"(Landroid/bluetooth/BluetoothGattCharacteristic;[BI)I",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGatt#writeCharacteristic(android.bluetooth.BluetoothGattCharacteristic,%20byte[],%20int)>
pub fn[T : IsBluetoothGattCharacteristic] BluetoothGatt::write_characteristic_array_byte_int(
  self : BluetoothGatt,
  characteristic : T,
  value : @JniRuntime.JByteArray,
  write_type : Int32,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_bluetooth_gatt__write_characteristic_array_byte_int.borrow_args(
    3,
  )
  let held0 = characteristic.as_bluetooth_gatt_characteristic().as_jobject()
  args.set_obj(0, held0)
  let held1 = value.as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, write_type)
  let value = m_bluetooth_gatt__write_characteristic_array_byte_int.invoke_i32(
    self.0,
    args,
  )
  m_bluetooth_gatt__write_characteristic_array_byte_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
pub fn BluetoothGatt::write_characteristic_array_byte_int_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_bluetooth_gatt__write_descriptor : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothGatt", b"writeDescriptor", b"(Landroid/bluetooth/BluetoothGattDescriptor;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGatt#writeDescriptor(android.bluetooth.BluetoothGattDescriptor)>
pub fn[T : IsBluetoothGattDescriptor] BluetoothGatt::write_descriptor(
  self : BluetoothGatt,
  descriptor : T,
) -> Bool {
  let value = m_bluetooth_gatt__write_descriptor.invoke_bool_obj(
    self.0,
    descriptor.as_bluetooth_gatt_descriptor().as_jobject(),
  )
  value
}

///|
let m_bluetooth_gatt__write_descriptor_array_byte : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothGatt", b"writeDescriptor", b"(Landroid/bluetooth/BluetoothGattDescriptor;[B)I",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGatt#writeDescriptor(android.bluetooth.BluetoothGattDescriptor,%20byte[])>
pub fn[T : IsBluetoothGattDescriptor] BluetoothGatt::write_descriptor_array_byte(
  self : BluetoothGatt,
  descriptor : T,
  value : @JniRuntime.JByteArray,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_bluetooth_gatt__write_descriptor_array_byte.borrow_args(2)
  let held0 = descriptor.as_bluetooth_gatt_descriptor().as_jobject()
  args.set_obj(0, held0)
  let held1 = value.as_jobject()
  args.set_obj(1, held1)
  let value = m_bluetooth_gatt__write_descriptor_array_byte.invoke_i32(
    self.0,
    args,
  )
  m_bluetooth_gatt__write_descriptor_array_byte.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
pub fn BluetoothGatt::write_descriptor_array_byte_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
pub fn[T : @JniRuntime.JavaObject] BluetoothGatt::cast(
  obj : T,
) -> BluetoothGatt? {
  @JniRuntime.cast(obj.as_jobject())
}
