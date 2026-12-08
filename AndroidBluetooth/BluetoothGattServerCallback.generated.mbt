///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGattServerCallback>
/// java: android.bluetooth.BluetoothGattServerCallback
pub struct BluetoothGattServerCallback(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for BluetoothGattServerCallback with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for BluetoothGattServerCallback with fn from_jobject(
  obj,
) {
  BluetoothGattServerCallback(obj)
}

///|
pub impl @JniRuntime.JavaObject for BluetoothGattServerCallback with fn static_class_name() {
  Some(b"android/bluetooth/BluetoothGattServerCallback")
}

///|
pub impl Eq for BluetoothGattServerCallback with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for BluetoothGattServerCallback with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for BluetoothGattServerCallback with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend BluetoothGattServerCallback with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend BluetoothGattServerCallback with Eq::{equal, not_equal}

///|
pub extend BluetoothGattServerCallback with Hash::{hash_combine, hash}

///|
pub extend BluetoothGattServerCallback with Show::{output, to_string}

///|
pub impl @debug.Debug for BluetoothGattServerCallback with fn to_repr(self) {
  @debug.Repr::opaque_(
    "BluetoothGattServerCallback",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend BluetoothGattServerCallback with @debug.Debug::{to_repr}

///|
pub(open) trait IsBluetoothGattServerCallback {
  fn as_bluetooth_gatt_server_callback(Self) -> BluetoothGattServerCallback
}

///|
pub impl IsBluetoothGattServerCallback for BluetoothGattServerCallback with fn as_bluetooth_gatt_server_callback(
  self,
) {
  self
}

///|
pub extend BluetoothGattServerCallback with IsBluetoothGattServerCallback::{
  as_bluetooth_gatt_server_callback,
}

///|
pub impl @JavaLang.IsObject for BluetoothGattServerCallback with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend BluetoothGattServerCallback with @JavaLang.IsObject::{as_object}

///|
let m_bluetooth_gatt_server_callback__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothGattServerCallback", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGattServerCallback#BluetoothGattServerCallback()>
pub fn BluetoothGattServerCallback::new() -> BluetoothGattServerCallback {
  let made = m_bluetooth_gatt_server_callback__new.invoke_new_0()
  match made {
    Some(obj) => BluetoothGattServerCallback::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      BluetoothGattServerCallback::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_bluetooth_gatt_server_callback__on_characteristic_read_request : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothGattServerCallback", b"onCharacteristicReadRequest",
  b"(Landroid/bluetooth/BluetoothDevice;IILandroid/bluetooth/BluetoothGattCharacteristic;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGattServerCallback#onCharacteristicReadRequest(android.bluetooth.BluetoothDevice,%20int,%20int,%20android.bluetooth.BluetoothGattCharacteristic)>
pub fn[T0 : IsBluetoothDevice, T3 : IsBluetoothGattCharacteristic] BluetoothGattServerCallback::on_characteristic_read_request(
  self : BluetoothGattServerCallback,
  device : T0,
  request_id : Int32,
  offset : Int32,
  characteristic : T3,
) -> Unit {
  let args = m_bluetooth_gatt_server_callback__on_characteristic_read_request.borrow_args(
    4,
  )
  let held0 = device.as_bluetooth_device().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, request_id)
  args.set_i32(2, offset)
  let held3 = characteristic.as_bluetooth_gatt_characteristic().as_jobject()
  args.set_obj(3, held3)
  m_bluetooth_gatt_server_callback__on_characteristic_read_request.invoke_void(
    self.0,
    args,
  )
  m_bluetooth_gatt_server_callback__on_characteristic_read_request.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held3)
}

///|
let m_bluetooth_gatt_server_callback__on_characteristic_write_request : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothGattServerCallback", b"onCharacteristicWriteRequest",
  b"(Landroid/bluetooth/BluetoothDevice;ILandroid/bluetooth/BluetoothGattCharacteristic;ZZI[B)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGattServerCallback#onCharacteristicWriteRequest(android.bluetooth.BluetoothDevice,%20int,%20android.bluetooth.BluetoothGattCharacteristic,%20boolean,%20boolean,%20int,%20byte[])>
pub fn[T0 : IsBluetoothDevice, T2 : IsBluetoothGattCharacteristic] BluetoothGattServerCallback::on_characteristic_write_request(
  self : BluetoothGattServerCallback,
  device : T0,
  request_id : Int32,
  characteristic : T2,
  prepared_write : Bool,
  response_needed : Bool,
  offset : Int32,
  value : @JniRuntime.JByteArray,
) -> Unit {
  let args = m_bluetooth_gatt_server_callback__on_characteristic_write_request.borrow_args(
    7,
  )
  let held0 = device.as_bluetooth_device().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, request_id)
  let held2 = characteristic.as_bluetooth_gatt_characteristic().as_jobject()
  args.set_obj(2, held2)
  args.set_bool(3, prepared_write)
  args.set_bool(4, response_needed)
  args.set_i32(5, offset)
  let held6 = value.as_jobject()
  args.set_obj(6, held6)
  m_bluetooth_gatt_server_callback__on_characteristic_write_request.invoke_void(
    self.0,
    args,
  )
  m_bluetooth_gatt_server_callback__on_characteristic_write_request.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held6)
}

///|
let m_bluetooth_gatt_server_callback__on_connection_state_change : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothGattServerCallback", b"onConnectionStateChange", b"(Landroid/bluetooth/BluetoothDevice;II)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGattServerCallback#onConnectionStateChange(android.bluetooth.BluetoothDevice,%20int,%20int)>
pub fn[T : IsBluetoothDevice] BluetoothGattServerCallback::on_connection_state_change(
  self : BluetoothGattServerCallback,
  device : T,
  status : Int32,
  new_state : Int32,
) -> Unit {
  m_bluetooth_gatt_server_callback__on_connection_state_change.invoke_void_obj_i32_i32(
    self.0,
    device.as_bluetooth_device().as_jobject(),
    status,
    new_state,
  )
}

///|
let m_bluetooth_gatt_server_callback__on_descriptor_read_request : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothGattServerCallback", b"onDescriptorReadRequest", b"(Landroid/bluetooth/BluetoothDevice;IILandroid/bluetooth/BluetoothGattDescriptor;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGattServerCallback#onDescriptorReadRequest(android.bluetooth.BluetoothDevice,%20int,%20int,%20android.bluetooth.BluetoothGattDescriptor)>
pub fn[T0 : IsBluetoothDevice, T3 : IsBluetoothGattDescriptor] BluetoothGattServerCallback::on_descriptor_read_request(
  self : BluetoothGattServerCallback,
  device : T0,
  request_id : Int32,
  offset : Int32,
  descriptor : T3,
) -> Unit {
  let args = m_bluetooth_gatt_server_callback__on_descriptor_read_request.borrow_args(
    4,
  )
  let held0 = device.as_bluetooth_device().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, request_id)
  args.set_i32(2, offset)
  let held3 = descriptor.as_bluetooth_gatt_descriptor().as_jobject()
  args.set_obj(3, held3)
  m_bluetooth_gatt_server_callback__on_descriptor_read_request.invoke_void(
    self.0,
    args,
  )
  m_bluetooth_gatt_server_callback__on_descriptor_read_request.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held3)
}

///|
let m_bluetooth_gatt_server_callback__on_descriptor_write_request : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothGattServerCallback", b"onDescriptorWriteRequest",
  b"(Landroid/bluetooth/BluetoothDevice;ILandroid/bluetooth/BluetoothGattDescriptor;ZZI[B)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGattServerCallback#onDescriptorWriteRequest(android.bluetooth.BluetoothDevice,%20int,%20android.bluetooth.BluetoothGattDescriptor,%20boolean,%20boolean,%20int,%20byte[])>
pub fn[T0 : IsBluetoothDevice, T2 : IsBluetoothGattDescriptor] BluetoothGattServerCallback::on_descriptor_write_request(
  self : BluetoothGattServerCallback,
  device : T0,
  request_id : Int32,
  descriptor : T2,
  prepared_write : Bool,
  response_needed : Bool,
  offset : Int32,
  value : @JniRuntime.JByteArray,
) -> Unit {
  let args = m_bluetooth_gatt_server_callback__on_descriptor_write_request.borrow_args(
    7,
  )
  let held0 = device.as_bluetooth_device().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, request_id)
  let held2 = descriptor.as_bluetooth_gatt_descriptor().as_jobject()
  args.set_obj(2, held2)
  args.set_bool(3, prepared_write)
  args.set_bool(4, response_needed)
  args.set_i32(5, offset)
  let held6 = value.as_jobject()
  args.set_obj(6, held6)
  m_bluetooth_gatt_server_callback__on_descriptor_write_request.invoke_void(
    self.0,
    args,
  )
  m_bluetooth_gatt_server_callback__on_descriptor_write_request.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held6)
}

///|
let m_bluetooth_gatt_server_callback__on_execute_write : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothGattServerCallback", b"onExecuteWrite", b"(Landroid/bluetooth/BluetoothDevice;IZ)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGattServerCallback#onExecuteWrite(android.bluetooth.BluetoothDevice,%20int,%20boolean)>
pub fn[T : IsBluetoothDevice] BluetoothGattServerCallback::on_execute_write(
  self : BluetoothGattServerCallback,
  device : T,
  request_id : Int32,
  execute : Bool,
) -> Unit {
  let args = m_bluetooth_gatt_server_callback__on_execute_write.borrow_args(3)
  let held0 = device.as_bluetooth_device().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, request_id)
  args.set_bool(2, execute)
  m_bluetooth_gatt_server_callback__on_execute_write.invoke_void(self.0, args)
  m_bluetooth_gatt_server_callback__on_execute_write.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_bluetooth_gatt_server_callback__on_mtu_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothGattServerCallback", b"onMtuChanged", b"(Landroid/bluetooth/BluetoothDevice;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGattServerCallback#onMtuChanged(android.bluetooth.BluetoothDevice,%20int)>
pub fn[T : IsBluetoothDevice] BluetoothGattServerCallback::on_mtu_changed(
  self : BluetoothGattServerCallback,
  device : T,
  mtu : Int32,
) -> Unit {
  m_bluetooth_gatt_server_callback__on_mtu_changed.invoke_void_obj_i32(
    self.0,
    device.as_bluetooth_device().as_jobject(),
    mtu,
  )
}

///|
let m_bluetooth_gatt_server_callback__on_notification_sent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothGattServerCallback", b"onNotificationSent", b"(Landroid/bluetooth/BluetoothDevice;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGattServerCallback#onNotificationSent(android.bluetooth.BluetoothDevice,%20int)>
pub fn[T : IsBluetoothDevice] BluetoothGattServerCallback::on_notification_sent(
  self : BluetoothGattServerCallback,
  device : T,
  status : Int32,
) -> Unit {
  m_bluetooth_gatt_server_callback__on_notification_sent.invoke_void_obj_i32(
    self.0,
    device.as_bluetooth_device().as_jobject(),
    status,
  )
}

///|
let m_bluetooth_gatt_server_callback__on_phy_read : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothGattServerCallback", b"onPhyRead", b"(Landroid/bluetooth/BluetoothDevice;III)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGattServerCallback#onPhyRead(android.bluetooth.BluetoothDevice,%20int,%20int,%20int)>
pub fn[T : IsBluetoothDevice] BluetoothGattServerCallback::on_phy_read(
  self : BluetoothGattServerCallback,
  device : T,
  tx_phy : Int32,
  rx_phy : Int32,
  status : Int32,
) -> Unit {
  let args = m_bluetooth_gatt_server_callback__on_phy_read.borrow_args(4)
  let held0 = device.as_bluetooth_device().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, tx_phy)
  args.set_i32(2, rx_phy)
  args.set_i32(3, status)
  m_bluetooth_gatt_server_callback__on_phy_read.invoke_void(self.0, args)
  m_bluetooth_gatt_server_callback__on_phy_read.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_bluetooth_gatt_server_callback__on_phy_update : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothGattServerCallback", b"onPhyUpdate", b"(Landroid/bluetooth/BluetoothDevice;III)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGattServerCallback#onPhyUpdate(android.bluetooth.BluetoothDevice,%20int,%20int,%20int)>
pub fn[T : IsBluetoothDevice] BluetoothGattServerCallback::on_phy_update(
  self : BluetoothGattServerCallback,
  device : T,
  tx_phy : Int32,
  rx_phy : Int32,
  status : Int32,
) -> Unit {
  let args = m_bluetooth_gatt_server_callback__on_phy_update.borrow_args(4)
  let held0 = device.as_bluetooth_device().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, tx_phy)
  args.set_i32(2, rx_phy)
  args.set_i32(3, status)
  m_bluetooth_gatt_server_callback__on_phy_update.invoke_void(self.0, args)
  m_bluetooth_gatt_server_callback__on_phy_update.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_bluetooth_gatt_server_callback__on_service_added : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothGattServerCallback", b"onServiceAdded", b"(ILandroid/bluetooth/BluetoothGattService;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGattServerCallback#onServiceAdded(int,%20android.bluetooth.BluetoothGattService)>
pub fn[T : IsBluetoothGattService] BluetoothGattServerCallback::on_service_added(
  self : BluetoothGattServerCallback,
  status : Int32,
  service : T,
) -> Unit {
  m_bluetooth_gatt_server_callback__on_service_added.invoke_void_i32_obj(
    self.0,
    status,
    service.as_bluetooth_gatt_service().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] BluetoothGattServerCallback::cast(
  obj : T,
) -> BluetoothGattServerCallback? {
  @JniRuntime.cast(obj.as_jobject())
}
