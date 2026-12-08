///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothHealthCallback>
/// java: android.bluetooth.BluetoothHealthCallback
pub struct BluetoothHealthCallback(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for BluetoothHealthCallback with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for BluetoothHealthCallback with fn from_jobject(
  obj,
) {
  BluetoothHealthCallback(obj)
}

///|
pub impl @JniRuntime.JavaObject for BluetoothHealthCallback with fn static_class_name() {
  Some(b"android/bluetooth/BluetoothHealthCallback")
}

///|
pub impl Eq for BluetoothHealthCallback with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for BluetoothHealthCallback with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for BluetoothHealthCallback with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend BluetoothHealthCallback with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend BluetoothHealthCallback with Eq::{equal, not_equal}

///|
pub extend BluetoothHealthCallback with Hash::{hash_combine, hash}

///|
pub extend BluetoothHealthCallback with Show::{output, to_string}

///|
pub impl @debug.Debug for BluetoothHealthCallback with fn to_repr(self) {
  @debug.Repr::opaque_(
    "BluetoothHealthCallback",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend BluetoothHealthCallback with @debug.Debug::{to_repr}

///|
pub(open) trait IsBluetoothHealthCallback {
  fn as_bluetooth_health_callback(Self) -> BluetoothHealthCallback
}

///|
pub impl IsBluetoothHealthCallback for BluetoothHealthCallback with fn as_bluetooth_health_callback(
  self,
) {
  self
}

///|
pub extend BluetoothHealthCallback with IsBluetoothHealthCallback::{
  as_bluetooth_health_callback,
}

///|
pub impl @JavaLang.IsObject for BluetoothHealthCallback with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend BluetoothHealthCallback with @JavaLang.IsObject::{as_object}

///|
let m_bluetooth_health_callback__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothHealthCallback", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothHealthCallback#BluetoothHealthCallback()>
pub fn BluetoothHealthCallback::new() -> BluetoothHealthCallback {
  let made = m_bluetooth_health_callback__new.invoke_new_0()
  match made {
    Some(obj) => BluetoothHealthCallback::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      BluetoothHealthCallback::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_bluetooth_health_callback__on_health_app_configuration_status_change : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothHealthCallback", b"onHealthAppConfigurationStatusChange",
  b"(Landroid/bluetooth/BluetoothHealthAppConfiguration;I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothHealthCallback#onHealthAppConfigurationStatusChange(android.bluetooth.BluetoothHealthAppConfiguration,%20int)>
pub fn[T : IsBluetoothHealthAppConfiguration] BluetoothHealthCallback::on_health_app_configuration_status_change(
  self : BluetoothHealthCallback,
  config : T,
  status : Int32,
) -> Unit {
  m_bluetooth_health_callback__on_health_app_configuration_status_change.invoke_void_obj_i32(
    self.0,
    config.as_bluetooth_health_app_configuration().as_jobject(),
    status,
  )
}

///|
let m_bluetooth_health_callback__on_health_channel_state_change : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothHealthCallback", b"onHealthChannelStateChange", b"(Landroid/bluetooth/BluetoothHealthAppConfiguration;Landroid/bluetooth/BluetoothDevice;IILandroid/os/ParcelFileDescriptor;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothHealthCallback#onHealthChannelStateChange(android.bluetooth.BluetoothHealthAppConfiguration,%20android.bluetooth.BluetoothDevice,%20int,%20int,%20android.os.ParcelFileDescriptor,%20int)>
pub fn[
  T0 : IsBluetoothHealthAppConfiguration,
  T1 : IsBluetoothDevice,
  T4 : @AndroidOs.IsParcelFileDescriptor,
] BluetoothHealthCallback::on_health_channel_state_change(
  self : BluetoothHealthCallback,
  config : T0,
  device : T1,
  prev_state : Int32,
  new_state : Int32,
  fd : T4,
  channel_id : Int32,
) -> Unit {
  let args = m_bluetooth_health_callback__on_health_channel_state_change.borrow_args(
    6,
  )
  let held0 = config.as_bluetooth_health_app_configuration().as_jobject()
  args.set_obj(0, held0)
  let held1 = device.as_bluetooth_device().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, prev_state)
  args.set_i32(3, new_state)
  let held4 = fd.as_parcel_file_descriptor().as_jobject()
  args.set_obj(4, held4)
  args.set_i32(5, channel_id)
  m_bluetooth_health_callback__on_health_channel_state_change.invoke_void(
    self.0,
    args,
  )
  m_bluetooth_health_callback__on_health_channel_state_change.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held4)
}

///|
pub fn[T : @JniRuntime.JavaObject] BluetoothHealthCallback::cast(
  obj : T,
) -> BluetoothHealthCallback? {
  @JniRuntime.cast(obj.as_jobject())
}
