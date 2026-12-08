///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGattCallback>
/// java: android.bluetooth.BluetoothGattCallback
pub struct BluetoothGattCallback(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for BluetoothGattCallback with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for BluetoothGattCallback with fn from_jobject(
  obj,
) {
  BluetoothGattCallback(obj)
}

///|
pub impl @JniRuntime.JavaObject for BluetoothGattCallback with fn static_class_name() {
  Some(b"android/bluetooth/BluetoothGattCallback")
}

///|
pub impl Eq for BluetoothGattCallback with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for BluetoothGattCallback with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for BluetoothGattCallback with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend BluetoothGattCallback with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend BluetoothGattCallback with Eq::{equal, not_equal}

///|
pub extend BluetoothGattCallback with Hash::{hash_combine, hash}

///|
pub extend BluetoothGattCallback with Show::{output, to_string}

///|
pub impl @debug.Debug for BluetoothGattCallback with fn to_repr(self) {
  @debug.Repr::opaque_(
    "BluetoothGattCallback",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend BluetoothGattCallback with @debug.Debug::{to_repr}

///|
pub(open) trait IsBluetoothGattCallback {
  fn as_bluetooth_gatt_callback(Self) -> BluetoothGattCallback
}

///|
pub impl IsBluetoothGattCallback for BluetoothGattCallback with fn as_bluetooth_gatt_callback(
  self,
) {
  self
}

///|
pub extend BluetoothGattCallback with IsBluetoothGattCallback::{
  as_bluetooth_gatt_callback,
}

///|
pub impl @JavaLang.IsObject for BluetoothGattCallback with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend BluetoothGattCallback with @JavaLang.IsObject::{as_object}

///|
let m_bluetooth_gatt_callback__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothGattCallback", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGattCallback#BluetoothGattCallback()>
pub fn BluetoothGattCallback::new() -> BluetoothGattCallback {
  let made = m_bluetooth_gatt_callback__new.invoke_new_0()
  match made {
    Some(obj) => BluetoothGattCallback::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      BluetoothGattCallback::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_bluetooth_gatt_callback__on_characteristic_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothGattCallback", b"onCharacteristicChanged", b"(Landroid/bluetooth/BluetoothGatt;Landroid/bluetooth/BluetoothGattCharacteristic;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGattCallback#onCharacteristicChanged(android.bluetooth.BluetoothGatt,%20android.bluetooth.BluetoothGattCharacteristic)>
pub fn[T0 : IsBluetoothGatt, T1 : IsBluetoothGattCharacteristic] BluetoothGattCallback::on_characteristic_changed(
  self : BluetoothGattCallback,
  gatt : T0,
  characteristic : T1,
) -> Unit {
  m_bluetooth_gatt_callback__on_characteristic_changed.invoke_void_obj_obj(
    self.0,
    gatt.as_bluetooth_gatt().as_jobject(),
    characteristic.as_bluetooth_gatt_characteristic().as_jobject(),
  )
}

///|
let m_bluetooth_gatt_callback__on_characteristic_changed_array_byte : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothGattCallback", b"onCharacteristicChanged", b"(Landroid/bluetooth/BluetoothGatt;Landroid/bluetooth/BluetoothGattCharacteristic;[B)V",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGattCallback#onCharacteristicChanged(android.bluetooth.BluetoothGatt,%20android.bluetooth.BluetoothGattCharacteristic,%20byte[])>
pub fn[T0 : IsBluetoothGatt, T1 : IsBluetoothGattCharacteristic] BluetoothGattCallback::on_characteristic_changed_array_byte(
  self : BluetoothGattCallback,
  gatt : T0,
  characteristic : T1,
  value : @JniRuntime.JByteArray,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_bluetooth_gatt_callback__on_characteristic_changed_array_byte.borrow_args(
    3,
  )
  let held0 = gatt.as_bluetooth_gatt().as_jobject()
  args.set_obj(0, held0)
  let held1 = characteristic.as_bluetooth_gatt_characteristic().as_jobject()
  args.set_obj(1, held1)
  let held2 = value.as_jobject()
  args.set_obj(2, held2)
  m_bluetooth_gatt_callback__on_characteristic_changed_array_byte.invoke_void(
    self.0,
    args,
  )
  m_bluetooth_gatt_callback__on_characteristic_changed_array_byte.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
pub fn BluetoothGattCallback::on_characteristic_changed_array_byte_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_bluetooth_gatt_callback__on_characteristic_read : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothGattCallback", b"onCharacteristicRead", b"(Landroid/bluetooth/BluetoothGatt;Landroid/bluetooth/BluetoothGattCharacteristic;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGattCallback#onCharacteristicRead(android.bluetooth.BluetoothGatt,%20android.bluetooth.BluetoothGattCharacteristic,%20int)>
pub fn[T0 : IsBluetoothGatt, T1 : IsBluetoothGattCharacteristic] BluetoothGattCallback::on_characteristic_read(
  self : BluetoothGattCallback,
  gatt : T0,
  characteristic : T1,
  status : Int32,
) -> Unit {
  let args = m_bluetooth_gatt_callback__on_characteristic_read.borrow_args(3)
  let held0 = gatt.as_bluetooth_gatt().as_jobject()
  args.set_obj(0, held0)
  let held1 = characteristic.as_bluetooth_gatt_characteristic().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, status)
  m_bluetooth_gatt_callback__on_characteristic_read.invoke_void(self.0, args)
  m_bluetooth_gatt_callback__on_characteristic_read.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_bluetooth_gatt_callback__on_characteristic_read_array_byte_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothGattCallback", b"onCharacteristicRead", b"(Landroid/bluetooth/BluetoothGatt;Landroid/bluetooth/BluetoothGattCharacteristic;[BI)V",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGattCallback#onCharacteristicRead(android.bluetooth.BluetoothGatt,%20android.bluetooth.BluetoothGattCharacteristic,%20byte[],%20int)>
pub fn[T0 : IsBluetoothGatt, T1 : IsBluetoothGattCharacteristic] BluetoothGattCallback::on_characteristic_read_array_byte_int(
  self : BluetoothGattCallback,
  gatt : T0,
  characteristic : T1,
  value : @JniRuntime.JByteArray,
  status : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_bluetooth_gatt_callback__on_characteristic_read_array_byte_int.borrow_args(
    4,
  )
  let held0 = gatt.as_bluetooth_gatt().as_jobject()
  args.set_obj(0, held0)
  let held1 = characteristic.as_bluetooth_gatt_characteristic().as_jobject()
  args.set_obj(1, held1)
  let held2 = value.as_jobject()
  args.set_obj(2, held2)
  args.set_i32(3, status)
  m_bluetooth_gatt_callback__on_characteristic_read_array_byte_int.invoke_void(
    self.0,
    args,
  )
  m_bluetooth_gatt_callback__on_characteristic_read_array_byte_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
pub fn BluetoothGattCallback::on_characteristic_read_array_byte_int_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_bluetooth_gatt_callback__on_characteristic_write : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothGattCallback", b"onCharacteristicWrite", b"(Landroid/bluetooth/BluetoothGatt;Landroid/bluetooth/BluetoothGattCharacteristic;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGattCallback#onCharacteristicWrite(android.bluetooth.BluetoothGatt,%20android.bluetooth.BluetoothGattCharacteristic,%20int)>
pub fn[T0 : IsBluetoothGatt, T1 : IsBluetoothGattCharacteristic] BluetoothGattCallback::on_characteristic_write(
  self : BluetoothGattCallback,
  gatt : T0,
  characteristic : T1,
  status : Int32,
) -> Unit {
  let args = m_bluetooth_gatt_callback__on_characteristic_write.borrow_args(3)
  let held0 = gatt.as_bluetooth_gatt().as_jobject()
  args.set_obj(0, held0)
  let held1 = characteristic.as_bluetooth_gatt_characteristic().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, status)
  m_bluetooth_gatt_callback__on_characteristic_write.invoke_void(self.0, args)
  m_bluetooth_gatt_callback__on_characteristic_write.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_bluetooth_gatt_callback__on_connection_state_change : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothGattCallback", b"onConnectionStateChange", b"(Landroid/bluetooth/BluetoothGatt;II)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGattCallback#onConnectionStateChange(android.bluetooth.BluetoothGatt,%20int,%20int)>
pub fn[T : IsBluetoothGatt] BluetoothGattCallback::on_connection_state_change(
  self : BluetoothGattCallback,
  gatt : T,
  status : Int32,
  new_state : Int32,
) -> Unit {
  m_bluetooth_gatt_callback__on_connection_state_change.invoke_void_obj_i32_i32(
    self.0,
    gatt.as_bluetooth_gatt().as_jobject(),
    status,
    new_state,
  )
}

///|
let m_bluetooth_gatt_callback__on_descriptor_read : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothGattCallback", b"onDescriptorRead", b"(Landroid/bluetooth/BluetoothGatt;Landroid/bluetooth/BluetoothGattDescriptor;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGattCallback#onDescriptorRead(android.bluetooth.BluetoothGatt,%20android.bluetooth.BluetoothGattDescriptor,%20int)>
pub fn[T0 : IsBluetoothGatt, T1 : IsBluetoothGattDescriptor] BluetoothGattCallback::on_descriptor_read(
  self : BluetoothGattCallback,
  gatt : T0,
  descriptor : T1,
  status : Int32,
) -> Unit {
  let args = m_bluetooth_gatt_callback__on_descriptor_read.borrow_args(3)
  let held0 = gatt.as_bluetooth_gatt().as_jobject()
  args.set_obj(0, held0)
  let held1 = descriptor.as_bluetooth_gatt_descriptor().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, status)
  m_bluetooth_gatt_callback__on_descriptor_read.invoke_void(self.0, args)
  m_bluetooth_gatt_callback__on_descriptor_read.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_bluetooth_gatt_callback__on_descriptor_read_array_byte : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothGattCallback", b"onDescriptorRead", b"(Landroid/bluetooth/BluetoothGatt;Landroid/bluetooth/BluetoothGattDescriptor;I[B)V",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGattCallback#onDescriptorRead(android.bluetooth.BluetoothGatt,%20android.bluetooth.BluetoothGattDescriptor,%20int,%20byte[])>
pub fn[T0 : IsBluetoothGatt, T1 : IsBluetoothGattDescriptor] BluetoothGattCallback::on_descriptor_read_array_byte(
  self : BluetoothGattCallback,
  gatt : T0,
  descriptor : T1,
  status : Int32,
  value : @JniRuntime.JByteArray,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_bluetooth_gatt_callback__on_descriptor_read_array_byte.borrow_args(
    4,
  )
  let held0 = gatt.as_bluetooth_gatt().as_jobject()
  args.set_obj(0, held0)
  let held1 = descriptor.as_bluetooth_gatt_descriptor().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, status)
  let held3 = value.as_jobject()
  args.set_obj(3, held3)
  m_bluetooth_gatt_callback__on_descriptor_read_array_byte.invoke_void(
    self.0,
    args,
  )
  m_bluetooth_gatt_callback__on_descriptor_read_array_byte.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held3)
}

///|
pub fn BluetoothGattCallback::on_descriptor_read_array_byte_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_bluetooth_gatt_callback__on_descriptor_write : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothGattCallback", b"onDescriptorWrite", b"(Landroid/bluetooth/BluetoothGatt;Landroid/bluetooth/BluetoothGattDescriptor;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGattCallback#onDescriptorWrite(android.bluetooth.BluetoothGatt,%20android.bluetooth.BluetoothGattDescriptor,%20int)>
pub fn[T0 : IsBluetoothGatt, T1 : IsBluetoothGattDescriptor] BluetoothGattCallback::on_descriptor_write(
  self : BluetoothGattCallback,
  gatt : T0,
  descriptor : T1,
  status : Int32,
) -> Unit {
  let args = m_bluetooth_gatt_callback__on_descriptor_write.borrow_args(3)
  let held0 = gatt.as_bluetooth_gatt().as_jobject()
  args.set_obj(0, held0)
  let held1 = descriptor.as_bluetooth_gatt_descriptor().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, status)
  m_bluetooth_gatt_callback__on_descriptor_write.invoke_void(self.0, args)
  m_bluetooth_gatt_callback__on_descriptor_write.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_bluetooth_gatt_callback__on_mtu_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothGattCallback", b"onMtuChanged", b"(Landroid/bluetooth/BluetoothGatt;II)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGattCallback#onMtuChanged(android.bluetooth.BluetoothGatt,%20int,%20int)>
pub fn[T : IsBluetoothGatt] BluetoothGattCallback::on_mtu_changed(
  self : BluetoothGattCallback,
  gatt : T,
  mtu : Int32,
  status : Int32,
) -> Unit {
  m_bluetooth_gatt_callback__on_mtu_changed.invoke_void_obj_i32_i32(
    self.0,
    gatt.as_bluetooth_gatt().as_jobject(),
    mtu,
    status,
  )
}

///|
let m_bluetooth_gatt_callback__on_phy_read : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothGattCallback", b"onPhyRead", b"(Landroid/bluetooth/BluetoothGatt;III)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGattCallback#onPhyRead(android.bluetooth.BluetoothGatt,%20int,%20int,%20int)>
pub fn[T : IsBluetoothGatt] BluetoothGattCallback::on_phy_read(
  self : BluetoothGattCallback,
  gatt : T,
  tx_phy : Int32,
  rx_phy : Int32,
  status : Int32,
) -> Unit {
  let args = m_bluetooth_gatt_callback__on_phy_read.borrow_args(4)
  let held0 = gatt.as_bluetooth_gatt().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, tx_phy)
  args.set_i32(2, rx_phy)
  args.set_i32(3, status)
  m_bluetooth_gatt_callback__on_phy_read.invoke_void(self.0, args)
  m_bluetooth_gatt_callback__on_phy_read.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_bluetooth_gatt_callback__on_phy_update : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothGattCallback", b"onPhyUpdate", b"(Landroid/bluetooth/BluetoothGatt;III)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGattCallback#onPhyUpdate(android.bluetooth.BluetoothGatt,%20int,%20int,%20int)>
pub fn[T : IsBluetoothGatt] BluetoothGattCallback::on_phy_update(
  self : BluetoothGattCallback,
  gatt : T,
  tx_phy : Int32,
  rx_phy : Int32,
  status : Int32,
) -> Unit {
  let args = m_bluetooth_gatt_callback__on_phy_update.borrow_args(4)
  let held0 = gatt.as_bluetooth_gatt().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, tx_phy)
  args.set_i32(2, rx_phy)
  args.set_i32(3, status)
  m_bluetooth_gatt_callback__on_phy_update.invoke_void(self.0, args)
  m_bluetooth_gatt_callback__on_phy_update.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_bluetooth_gatt_callback__on_read_remote_rssi : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothGattCallback", b"onReadRemoteRssi", b"(Landroid/bluetooth/BluetoothGatt;II)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGattCallback#onReadRemoteRssi(android.bluetooth.BluetoothGatt,%20int,%20int)>
pub fn[T : IsBluetoothGatt] BluetoothGattCallback::on_read_remote_rssi(
  self : BluetoothGattCallback,
  gatt : T,
  rssi : Int32,
  status : Int32,
) -> Unit {
  m_bluetooth_gatt_callback__on_read_remote_rssi.invoke_void_obj_i32_i32(
    self.0,
    gatt.as_bluetooth_gatt().as_jobject(),
    rssi,
    status,
  )
}

///|
let m_bluetooth_gatt_callback__on_reliable_write_completed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothGattCallback", b"onReliableWriteCompleted", b"(Landroid/bluetooth/BluetoothGatt;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGattCallback#onReliableWriteCompleted(android.bluetooth.BluetoothGatt,%20int)>
pub fn[T : IsBluetoothGatt] BluetoothGattCallback::on_reliable_write_completed(
  self : BluetoothGattCallback,
  gatt : T,
  status : Int32,
) -> Unit {
  m_bluetooth_gatt_callback__on_reliable_write_completed.invoke_void_obj_i32(
    self.0,
    gatt.as_bluetooth_gatt().as_jobject(),
    status,
  )
}

///|
let m_bluetooth_gatt_callback__on_service_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothGattCallback", b"onServiceChanged", b"(Landroid/bluetooth/BluetoothGatt;)V",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGattCallback#onServiceChanged(android.bluetooth.BluetoothGatt)>
pub fn[T : IsBluetoothGatt] BluetoothGattCallback::on_service_changed(
  self : BluetoothGattCallback,
  gatt : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  m_bluetooth_gatt_callback__on_service_changed.invoke_void_obj(
    self.0,
    gatt.as_bluetooth_gatt().as_jobject(),
  )
}

///|
pub fn BluetoothGattCallback::on_service_changed_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_bluetooth_gatt_callback__on_services_discovered : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothGattCallback", b"onServicesDiscovered", b"(Landroid/bluetooth/BluetoothGatt;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothGattCallback#onServicesDiscovered(android.bluetooth.BluetoothGatt,%20int)>
pub fn[T : IsBluetoothGatt] BluetoothGattCallback::on_services_discovered(
  self : BluetoothGattCallback,
  gatt : T,
  status : Int32,
) -> Unit {
  m_bluetooth_gatt_callback__on_services_discovered.invoke_void_obj_i32(
    self.0,
    gatt.as_bluetooth_gatt().as_jobject(),
    status,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] BluetoothGattCallback::cast(
  obj : T,
) -> BluetoothGattCallback? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// MoonBit side of `mbt.sub.android.bluetooth.BluetoothGattCallback`, a generated Java subclass of this type.
/// Each method gets the Java object first. A `raise` becomes a
/// `RuntimeException` in Java. Methods marked `= _` default to nothing (when
/// void auto-super runs first) or call `super_<method>`.
pub(open) trait BluetoothGattCallbackImpl {
  fn on_connection_state_change(
    Self,
    BluetoothGattCallback,
    BluetoothGatt?,
    Int32,
    Int32,
  ) -> Unit raise = _
  fn on_services_discovered(Self, BluetoothGattCallback, BluetoothGatt?, Int32) -> Unit raise = _
  fn on_characteristic_read(
    Self,
    BluetoothGattCallback,
    BluetoothGatt?,
    BluetoothGattCharacteristic?,
    Int32,
  ) -> Unit raise = _
  fn on_characteristic_write(
    Self,
    BluetoothGattCallback,
    BluetoothGatt?,
    BluetoothGattCharacteristic?,
    Int32,
  ) -> Unit raise = _
  fn on_characteristic_changed(
    Self,
    BluetoothGattCallback,
    BluetoothGatt?,
    BluetoothGattCharacteristic?,
  ) -> Unit raise = _
  fn on_descriptor_write(
    Self,
    BluetoothGattCallback,
    BluetoothGatt?,
    BluetoothGattDescriptor?,
    Int32,
  ) -> Unit raise = _
  fn on_mtu_changed(Self, BluetoothGattCallback, BluetoothGatt?, Int32, Int32) -> Unit raise = _
}

///|
let m_bluetooth_gatt_callback_super_on_connection_state_change : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothGattCallback", b"onConnectionStateChange", b"(Landroid/bluetooth/BluetoothGatt;II)V",
  false,
)

///|
/// Calls `super.onConnectionStateChange` non-virtually on `android.bluetooth.BluetoothGattCallback`.
pub fn BluetoothGattCallback::super_on_connection_state_change(
  self : BluetoothGattCallback,
  a0 : BluetoothGatt?,
  a1 : Int32,
  a2 : Int32,
) -> Unit raise @JniRuntime.JniError {
  let super_cls = match
    @JniRuntime.cached_class(b"android/bluetooth/BluetoothGattCallback") {
    Some(c) => c
    None => raise @JniRuntime.JniError::Missing
  }
  let args = m_bluetooth_gatt_callback_super_on_connection_state_change.borrow_args(
    3,
  )
  let held0 = match a0 {
    None => @JniRuntime.null_object()
    Some(v) => v.as_jobject()
  }
  args.set_obj(0, held0)
  args.set_i32(1, a1)
  args.set_i32(2, a2)
  m_bluetooth_gatt_callback_super_on_connection_state_change.invoke_nonvirtual_void(
    self.0,
    super_cls,
    args,
  )
  m_bluetooth_gatt_callback_super_on_connection_state_change.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.check_jni()
}

///|
let m_bluetooth_gatt_callback_super_on_services_discovered : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothGattCallback", b"onServicesDiscovered", b"(Landroid/bluetooth/BluetoothGatt;I)V",
  false,
)

///|
/// Calls `super.onServicesDiscovered` non-virtually on `android.bluetooth.BluetoothGattCallback`.
pub fn BluetoothGattCallback::super_on_services_discovered(
  self : BluetoothGattCallback,
  a0 : BluetoothGatt?,
  a1 : Int32,
) -> Unit raise @JniRuntime.JniError {
  let super_cls = match
    @JniRuntime.cached_class(b"android/bluetooth/BluetoothGattCallback") {
    Some(c) => c
    None => raise @JniRuntime.JniError::Missing
  }
  let args = m_bluetooth_gatt_callback_super_on_services_discovered.borrow_args(
    2,
  )
  let held0 = match a0 {
    None => @JniRuntime.null_object()
    Some(v) => v.as_jobject()
  }
  args.set_obj(0, held0)
  args.set_i32(1, a1)
  m_bluetooth_gatt_callback_super_on_services_discovered.invoke_nonvirtual_void(
    self.0,
    super_cls,
    args,
  )
  m_bluetooth_gatt_callback_super_on_services_discovered.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.check_jni()
}

///|
let m_bluetooth_gatt_callback_super_on_characteristic_read : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothGattCallback", b"onCharacteristicRead", b"(Landroid/bluetooth/BluetoothGatt;Landroid/bluetooth/BluetoothGattCharacteristic;I)V",
  false,
)

///|
/// Calls `super.onCharacteristicRead` non-virtually on `android.bluetooth.BluetoothGattCallback`.
pub fn BluetoothGattCallback::super_on_characteristic_read(
  self : BluetoothGattCallback,
  a0 : BluetoothGatt?,
  a1 : BluetoothGattCharacteristic?,
  a2 : Int32,
) -> Unit raise @JniRuntime.JniError {
  let super_cls = match
    @JniRuntime.cached_class(b"android/bluetooth/BluetoothGattCallback") {
    Some(c) => c
    None => raise @JniRuntime.JniError::Missing
  }
  let args = m_bluetooth_gatt_callback_super_on_characteristic_read.borrow_args(
    3,
  )
  let held0 = match a0 {
    None => @JniRuntime.null_object()
    Some(v) => v.as_jobject()
  }
  args.set_obj(0, held0)
  let held1 = match a1 {
    None => @JniRuntime.null_object()
    Some(v) => v.as_jobject()
  }
  args.set_obj(1, held1)
  args.set_i32(2, a2)
  m_bluetooth_gatt_callback_super_on_characteristic_read.invoke_nonvirtual_void(
    self.0,
    super_cls,
    args,
  )
  m_bluetooth_gatt_callback_super_on_characteristic_read.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
}

///|
let m_bluetooth_gatt_callback_super_on_characteristic_write : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothGattCallback", b"onCharacteristicWrite", b"(Landroid/bluetooth/BluetoothGatt;Landroid/bluetooth/BluetoothGattCharacteristic;I)V",
  false,
)

///|
/// Calls `super.onCharacteristicWrite` non-virtually on `android.bluetooth.BluetoothGattCallback`.
pub fn BluetoothGattCallback::super_on_characteristic_write(
  self : BluetoothGattCallback,
  a0 : BluetoothGatt?,
  a1 : BluetoothGattCharacteristic?,
  a2 : Int32,
) -> Unit raise @JniRuntime.JniError {
  let super_cls = match
    @JniRuntime.cached_class(b"android/bluetooth/BluetoothGattCallback") {
    Some(c) => c
    None => raise @JniRuntime.JniError::Missing
  }
  let args = m_bluetooth_gatt_callback_super_on_characteristic_write.borrow_args(
    3,
  )
  let held0 = match a0 {
    None => @JniRuntime.null_object()
    Some(v) => v.as_jobject()
  }
  args.set_obj(0, held0)
  let held1 = match a1 {
    None => @JniRuntime.null_object()
    Some(v) => v.as_jobject()
  }
  args.set_obj(1, held1)
  args.set_i32(2, a2)
  m_bluetooth_gatt_callback_super_on_characteristic_write.invoke_nonvirtual_void(
    self.0,
    super_cls,
    args,
  )
  m_bluetooth_gatt_callback_super_on_characteristic_write.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
}

///|
let m_bluetooth_gatt_callback_super_on_characteristic_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothGattCallback", b"onCharacteristicChanged", b"(Landroid/bluetooth/BluetoothGatt;Landroid/bluetooth/BluetoothGattCharacteristic;)V",
  false,
)

///|
/// Calls `super.onCharacteristicChanged` non-virtually on `android.bluetooth.BluetoothGattCallback`.
pub fn BluetoothGattCallback::super_on_characteristic_changed(
  self : BluetoothGattCallback,
  a0 : BluetoothGatt?,
  a1 : BluetoothGattCharacteristic?,
) -> Unit raise @JniRuntime.JniError {
  let super_cls = match
    @JniRuntime.cached_class(b"android/bluetooth/BluetoothGattCallback") {
    Some(c) => c
    None => raise @JniRuntime.JniError::Missing
  }
  let args = m_bluetooth_gatt_callback_super_on_characteristic_changed.borrow_args(
    2,
  )
  let held0 = match a0 {
    None => @JniRuntime.null_object()
    Some(v) => v.as_jobject()
  }
  args.set_obj(0, held0)
  let held1 = match a1 {
    None => @JniRuntime.null_object()
    Some(v) => v.as_jobject()
  }
  args.set_obj(1, held1)
  m_bluetooth_gatt_callback_super_on_characteristic_changed.invoke_nonvirtual_void(
    self.0,
    super_cls,
    args,
  )
  m_bluetooth_gatt_callback_super_on_characteristic_changed.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
}

///|
let m_bluetooth_gatt_callback_super_on_descriptor_write : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothGattCallback", b"onDescriptorWrite", b"(Landroid/bluetooth/BluetoothGatt;Landroid/bluetooth/BluetoothGattDescriptor;I)V",
  false,
)

///|
/// Calls `super.onDescriptorWrite` non-virtually on `android.bluetooth.BluetoothGattCallback`.
pub fn BluetoothGattCallback::super_on_descriptor_write(
  self : BluetoothGattCallback,
  a0 : BluetoothGatt?,
  a1 : BluetoothGattDescriptor?,
  a2 : Int32,
) -> Unit raise @JniRuntime.JniError {
  let super_cls = match
    @JniRuntime.cached_class(b"android/bluetooth/BluetoothGattCallback") {
    Some(c) => c
    None => raise @JniRuntime.JniError::Missing
  }
  let args = m_bluetooth_gatt_callback_super_on_descriptor_write.borrow_args(3)
  let held0 = match a0 {
    None => @JniRuntime.null_object()
    Some(v) => v.as_jobject()
  }
  args.set_obj(0, held0)
  let held1 = match a1 {
    None => @JniRuntime.null_object()
    Some(v) => v.as_jobject()
  }
  args.set_obj(1, held1)
  args.set_i32(2, a2)
  m_bluetooth_gatt_callback_super_on_descriptor_write.invoke_nonvirtual_void(
    self.0,
    super_cls,
    args,
  )
  m_bluetooth_gatt_callback_super_on_descriptor_write.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
}

///|
let m_bluetooth_gatt_callback_super_on_mtu_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothGattCallback", b"onMtuChanged", b"(Landroid/bluetooth/BluetoothGatt;II)V",
  false,
)

///|
/// Calls `super.onMtuChanged` non-virtually on `android.bluetooth.BluetoothGattCallback`.
pub fn BluetoothGattCallback::super_on_mtu_changed(
  self : BluetoothGattCallback,
  a0 : BluetoothGatt?,
  a1 : Int32,
  a2 : Int32,
) -> Unit raise @JniRuntime.JniError {
  let super_cls = match
    @JniRuntime.cached_class(b"android/bluetooth/BluetoothGattCallback") {
    Some(c) => c
    None => raise @JniRuntime.JniError::Missing
  }
  let args = m_bluetooth_gatt_callback_super_on_mtu_changed.borrow_args(3)
  let held0 = match a0 {
    None => @JniRuntime.null_object()
    Some(v) => v.as_jobject()
  }
  args.set_obj(0, held0)
  args.set_i32(1, a1)
  args.set_i32(2, a2)
  m_bluetooth_gatt_callback_super_on_mtu_changed.invoke_nonvirtual_void(
    self.0,
    super_cls,
    args,
  )
  m_bluetooth_gatt_callback_super_on_mtu_changed.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.check_jni()
}

///|
/// Java already ran `super.onConnectionStateChange`.
impl BluetoothGattCallbackImpl with fn on_connection_state_change(
  _self,
  _host,
  _a0,
  _a1,
  _a2,
) {
  ()
}

///|
/// Java already ran `super.onServicesDiscovered`.
impl BluetoothGattCallbackImpl with fn on_services_discovered(
  _self,
  _host,
  _a0,
  _a1,
) {
  ()
}

///|
/// Java already ran `super.onCharacteristicRead`.
impl BluetoothGattCallbackImpl with fn on_characteristic_read(
  _self,
  _host,
  _a0,
  _a1,
  _a2,
) {
  ()
}

///|
/// Java already ran `super.onCharacteristicWrite`.
impl BluetoothGattCallbackImpl with fn on_characteristic_write(
  _self,
  _host,
  _a0,
  _a1,
  _a2,
) {
  ()
}

///|
/// Java already ran `super.onCharacteristicChanged`.
impl BluetoothGattCallbackImpl with fn on_characteristic_changed(
  _self,
  _host,
  _a0,
  _a1,
) {
  ()
}

///|
/// Java already ran `super.onDescriptorWrite`.
impl BluetoothGattCallbackImpl with fn on_descriptor_write(
  _self,
  _host,
  _a0,
  _a1,
  _a2,
) {
  ()
}

///|
/// Java already ran `super.onMtuChanged`.
impl BluetoothGattCallbackImpl with fn on_mtu_changed(
  _self,
  _host,
  _a0,
  _a1,
  _a2,
) {
  ()
}

///|
fn dispatch_bluetooth_gatt_callback_impl(
  target : &BluetoothGattCallbackImpl,
  obj : @JniRuntime.JObject,
  key : String,
  args : Array[@JniRuntime.JObject?],
) -> @JniRuntime.JObject? raise {
  ignore(args)
  let host : BluetoothGattCallback = BluetoothGattCallback::from_jobject(obj)
  match key {
    "on_connection_state_change" => {
      let a0 = match args[1] {
        None => None
        Some(obj) => Some(BluetoothGatt::from_jobject(obj))
      }
      let a1 = @JniRuntime.unbox_int(args[2])
      let a2 = @JniRuntime.unbox_int(args[3])
      target.on_connection_state_change(host, a0, a1, a2)
      None
    }
    "on_services_discovered" => {
      let a0 = match args[1] {
        None => None
        Some(obj) => Some(BluetoothGatt::from_jobject(obj))
      }
      let a1 = @JniRuntime.unbox_int(args[2])
      target.on_services_discovered(host, a0, a1)
      None
    }
    "on_characteristic_read" => {
      let a0 = match args[1] {
        None => None
        Some(obj) => Some(BluetoothGatt::from_jobject(obj))
      }
      let a1 = match args[2] {
        None => None
        Some(obj) => Some(BluetoothGattCharacteristic::from_jobject(obj))
      }
      let a2 = @JniRuntime.unbox_int(args[3])
      target.on_characteristic_read(host, a0, a1, a2)
      None
    }
    "on_characteristic_write" => {
      let a0 = match args[1] {
        None => None
        Some(obj) => Some(BluetoothGatt::from_jobject(obj))
      }
      let a1 = match args[2] {
        None => None
        Some(obj) => Some(BluetoothGattCharacteristic::from_jobject(obj))
      }
      let a2 = @JniRuntime.unbox_int(args[3])
      target.on_characteristic_write(host, a0, a1, a2)
      None
    }
    "on_characteristic_changed" => {
      let a0 = match args[1] {
        None => None
        Some(obj) => Some(BluetoothGatt::from_jobject(obj))
      }
      let a1 = match args[2] {
        None => None
        Some(obj) => Some(BluetoothGattCharacteristic::from_jobject(obj))
      }
      target.on_characteristic_changed(host, a0, a1)
      None
    }
    "on_descriptor_write" => {
      let a0 = match args[1] {
        None => None
        Some(obj) => Some(BluetoothGatt::from_jobject(obj))
      }
      let a1 = match args[2] {
        None => None
        Some(obj) => Some(BluetoothGattDescriptor::from_jobject(obj))
      }
      let a2 = @JniRuntime.unbox_int(args[3])
      target.on_descriptor_write(host, a0, a1, a2)
      None
    }
    "on_mtu_changed" => {
      let a0 = match args[1] {
        None => None
        Some(obj) => Some(BluetoothGatt::from_jobject(obj))
      }
      let a1 = @JniRuntime.unbox_int(args[2])
      let a2 = @JniRuntime.unbox_int(args[3])
      target.on_mtu_changed(host, a0, a1, a2)
      None
    }
    _ => None
  }
}

///|
let m_bluetooth_gatt_callback_impl_new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"mbt/sub/android/bluetooth/BluetoothGattCallback", b"<init>", b"(J)V", false,
)

///|
/// A new `mbt.sub.android.bluetooth.BluetoothGattCallback` whose overridden methods call `target`.
/// The Java object owns `target`: it is released after the object is
/// collected. Keep a `JWeak`, not the object itself, inside `target`.
pub fn BluetoothGattCallback::from_impl(
  target : &BluetoothGattCallbackImpl,
) -> BluetoothGattCallback raise @JniRuntime.JniError {
  let handle = @JniRuntime.pin_override((obj, key, args) => {
    dispatch_bluetooth_gatt_callback_impl(target, obj, key, args)
  })
  let args = @JniRuntime.Args::make(1)
  args.set_i64(0, handle)
  let made = m_bluetooth_gatt_callback_impl_new.invoke_new(args)
  match made {
    Some(obj) => BluetoothGattCallback::from_jobject(obj)
    None => {
      @JniRuntime.drop_override(handle)
      @JniRuntime.check_jni()
      raise @JniRuntime.JniError::Missing
    }
  }
}

///|
/// Java code that creates `mbt.sub.android.bluetooth.BluetoothGattCallback` itself (WorkManager, FragmentManager,
/// a manifest entry) gets its MoonBit side from `make`. One factory per class:
/// raises `JniError` (`IllegalStateException`) when one is registered already;
/// use `BluetoothGattCallback::replace_impl_factory` to swap it.
pub fn BluetoothGattCallback::register_impl_factory(
  make : (BluetoothGattCallback) -> &BluetoothGattCallbackImpl raise,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.register_override_factory(
    "mbt/sub/android/bluetooth/BluetoothGattCallback",
    obj => {
      let target = make(BluetoothGattCallback::from_jobject(obj))
      @JniRuntime.pin_override((stub, key, args) => {
        dispatch_bluetooth_gatt_callback_impl(target, stub, key, args)
      })
    },
  )
}

///|
/// Installs `make` as the factory of `mbt.sub.android.bluetooth.BluetoothGattCallback`, replacing an earlier one
/// (or registering the first). A Java constructor already running the old
/// factory finishes with it; the old factory is released after.
pub fn BluetoothGattCallback::replace_impl_factory(
  make : (BluetoothGattCallback) -> &BluetoothGattCallbackImpl raise,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.replace_override_factory(
    "mbt/sub/android/bluetooth/BluetoothGattCallback",
    obj => {
      let target = make(BluetoothGattCallback::from_jobject(obj))
      @JniRuntime.pin_override((stub, key, args) => {
        dispatch_bluetooth_gatt_callback_impl(target, stub, key, args)
      })
    },
  )
}

///|
/// `mbt.sub.android.bluetooth.BluetoothGattCallback`, for `Class` arguments and manifests.
pub fn BluetoothGattCallback::impl_class_name() -> String {
  "mbt.sub.android.bluetooth.BluetoothGattCallback"
}
