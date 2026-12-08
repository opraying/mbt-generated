///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothHidDevice.Callback>
/// java: android.bluetooth.BluetoothHidDevice$Callback
pub struct BluetoothHidDevice_Callback(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for BluetoothHidDevice_Callback with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for BluetoothHidDevice_Callback with fn from_jobject(
  obj,
) {
  BluetoothHidDevice_Callback(obj)
}

///|
pub impl @JniRuntime.JavaObject for BluetoothHidDevice_Callback with fn static_class_name() {
  Some(b"android/bluetooth/BluetoothHidDevice$Callback")
}

///|
pub impl Eq for BluetoothHidDevice_Callback with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for BluetoothHidDevice_Callback with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for BluetoothHidDevice_Callback with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend BluetoothHidDevice_Callback with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend BluetoothHidDevice_Callback with Eq::{equal, not_equal}

///|
pub extend BluetoothHidDevice_Callback with Hash::{hash_combine, hash}

///|
pub extend BluetoothHidDevice_Callback with Show::{output, to_string}

///|
pub impl @debug.Debug for BluetoothHidDevice_Callback with fn to_repr(self) {
  @debug.Repr::opaque_(
    "BluetoothHidDevice_Callback",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend BluetoothHidDevice_Callback with @debug.Debug::{to_repr}

///|
pub(open) trait IsBluetoothHidDevice_Callback {
  fn as_bluetooth_hid_device_callback(Self) -> BluetoothHidDevice_Callback
}

///|
pub impl IsBluetoothHidDevice_Callback for BluetoothHidDevice_Callback with fn as_bluetooth_hid_device_callback(
  self,
) {
  self
}

///|
pub extend BluetoothHidDevice_Callback with IsBluetoothHidDevice_Callback::{
  as_bluetooth_hid_device_callback,
}

///|
pub impl @JavaLang.IsObject for BluetoothHidDevice_Callback with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend BluetoothHidDevice_Callback with @JavaLang.IsObject::{as_object}

///|
let m_bluetooth_hid_device_callback__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothHidDevice$Callback", b"<init>", b"()V", false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothHidDevice.Callback#Callback()>
pub fn BluetoothHidDevice_Callback::new() -> BluetoothHidDevice_Callback raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let made = m_bluetooth_hid_device_callback__new.invoke_new_0()
  match made {
    Some(obj) => BluetoothHidDevice_Callback::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      BluetoothHidDevice_Callback::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn BluetoothHidDevice_Callback::new_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_bluetooth_hid_device_callback__on_app_status_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothHidDevice$Callback", b"onAppStatusChanged", b"(Landroid/bluetooth/BluetoothDevice;Z)V",
  false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothHidDevice.Callback#onAppStatusChanged(android.bluetooth.BluetoothDevice,%20boolean)>
pub fn[T : IsBluetoothDevice] BluetoothHidDevice_Callback::on_app_status_changed(
  self : BluetoothHidDevice_Callback,
  plugged_device : T,
  registered : Bool,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let args = m_bluetooth_hid_device_callback__on_app_status_changed.borrow_args(
    2,
  )
  let held0 = plugged_device.as_bluetooth_device().as_jobject()
  args.set_obj(0, held0)
  args.set_bool(1, registered)
  m_bluetooth_hid_device_callback__on_app_status_changed.invoke_void(
    self.0,
    args,
  )
  m_bluetooth_hid_device_callback__on_app_status_changed.release_args()
  @JniRuntime.keepalive(held0)
}

///|
pub fn BluetoothHidDevice_Callback::on_app_status_changed_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_bluetooth_hid_device_callback__on_connection_state_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothHidDevice$Callback", b"onConnectionStateChanged",
  b"(Landroid/bluetooth/BluetoothDevice;I)V", false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothHidDevice.Callback#onConnectionStateChanged(android.bluetooth.BluetoothDevice,%20int)>
pub fn[T : IsBluetoothDevice] BluetoothHidDevice_Callback::on_connection_state_changed(
  self : BluetoothHidDevice_Callback,
  device : T,
  state : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  m_bluetooth_hid_device_callback__on_connection_state_changed.invoke_void_obj_i32(
    self.0,
    device.as_bluetooth_device().as_jobject(),
    state,
  )
}

///|
pub fn BluetoothHidDevice_Callback::on_connection_state_changed_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_bluetooth_hid_device_callback__on_get_report : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothHidDevice$Callback", b"onGetReport", b"(Landroid/bluetooth/BluetoothDevice;BBI)V",
  false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothHidDevice.Callback#onGetReport(android.bluetooth.BluetoothDevice,%20byte,%20byte,%20int)>
pub fn[T : IsBluetoothDevice] BluetoothHidDevice_Callback::on_get_report(
  self : BluetoothHidDevice_Callback,
  device : T,
  type_ : Byte,
  id : Byte,
  buffer_size : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let args = m_bluetooth_hid_device_callback__on_get_report.borrow_args(4)
  let held0 = device.as_bluetooth_device().as_jobject()
  args.set_obj(0, held0)
  args.set_byte(1, type_)
  args.set_byte(2, id)
  args.set_i32(3, buffer_size)
  m_bluetooth_hid_device_callback__on_get_report.invoke_void(self.0, args)
  m_bluetooth_hid_device_callback__on_get_report.release_args()
  @JniRuntime.keepalive(held0)
}

///|
pub fn BluetoothHidDevice_Callback::on_get_report_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_bluetooth_hid_device_callback__on_interrupt_data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothHidDevice$Callback", b"onInterruptData", b"(Landroid/bluetooth/BluetoothDevice;B[B)V",
  false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothHidDevice.Callback#onInterruptData(android.bluetooth.BluetoothDevice,%20byte,%20byte[])>
pub fn[T : IsBluetoothDevice] BluetoothHidDevice_Callback::on_interrupt_data(
  self : BluetoothHidDevice_Callback,
  device : T,
  report_id : Byte,
  data : @JniRuntime.JByteArray,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let args = m_bluetooth_hid_device_callback__on_interrupt_data.borrow_args(3)
  let held0 = device.as_bluetooth_device().as_jobject()
  args.set_obj(0, held0)
  args.set_byte(1, report_id)
  let held2 = data.as_jobject()
  args.set_obj(2, held2)
  m_bluetooth_hid_device_callback__on_interrupt_data.invoke_void(self.0, args)
  m_bluetooth_hid_device_callback__on_interrupt_data.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
}

///|
pub fn BluetoothHidDevice_Callback::on_interrupt_data_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_bluetooth_hid_device_callback__on_set_protocol : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothHidDevice$Callback", b"onSetProtocol", b"(Landroid/bluetooth/BluetoothDevice;B)V",
  false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothHidDevice.Callback#onSetProtocol(android.bluetooth.BluetoothDevice,%20byte)>
pub fn[T : IsBluetoothDevice] BluetoothHidDevice_Callback::on_set_protocol(
  self : BluetoothHidDevice_Callback,
  device : T,
  protocol : Byte,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let args = m_bluetooth_hid_device_callback__on_set_protocol.borrow_args(2)
  let held0 = device.as_bluetooth_device().as_jobject()
  args.set_obj(0, held0)
  args.set_byte(1, protocol)
  m_bluetooth_hid_device_callback__on_set_protocol.invoke_void(self.0, args)
  m_bluetooth_hid_device_callback__on_set_protocol.release_args()
  @JniRuntime.keepalive(held0)
}

///|
pub fn BluetoothHidDevice_Callback::on_set_protocol_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_bluetooth_hid_device_callback__on_set_report : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothHidDevice$Callback", b"onSetReport", b"(Landroid/bluetooth/BluetoothDevice;BB[B)V",
  false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothHidDevice.Callback#onSetReport(android.bluetooth.BluetoothDevice,%20byte,%20byte,%20byte[])>
pub fn[T : IsBluetoothDevice] BluetoothHidDevice_Callback::on_set_report(
  self : BluetoothHidDevice_Callback,
  device : T,
  type_ : Byte,
  id : Byte,
  data : @JniRuntime.JByteArray,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let args = m_bluetooth_hid_device_callback__on_set_report.borrow_args(4)
  let held0 = device.as_bluetooth_device().as_jobject()
  args.set_obj(0, held0)
  args.set_byte(1, type_)
  args.set_byte(2, id)
  let held3 = data.as_jobject()
  args.set_obj(3, held3)
  m_bluetooth_hid_device_callback__on_set_report.invoke_void(self.0, args)
  m_bluetooth_hid_device_callback__on_set_report.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held3)
}

///|
pub fn BluetoothHidDevice_Callback::on_set_report_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_bluetooth_hid_device_callback__on_virtual_cable_unplug : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothHidDevice$Callback", b"onVirtualCableUnplug", b"(Landroid/bluetooth/BluetoothDevice;)V",
  false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothHidDevice.Callback#onVirtualCableUnplug(android.bluetooth.BluetoothDevice)>
pub fn[T : IsBluetoothDevice] BluetoothHidDevice_Callback::on_virtual_cable_unplug(
  self : BluetoothHidDevice_Callback,
  device : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  m_bluetooth_hid_device_callback__on_virtual_cable_unplug.invoke_void_obj(
    self.0,
    device.as_bluetooth_device().as_jobject(),
  )
}

///|
pub fn BluetoothHidDevice_Callback::on_virtual_cable_unplug_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
pub fn[T : @JniRuntime.JavaObject] BluetoothHidDevice_Callback::cast(
  obj : T,
) -> BluetoothHidDevice_Callback? {
  @JniRuntime.cast(obj.as_jobject())
}
