///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/BluetoothLeAdvertiser>
/// java: android.bluetooth.le.BluetoothLeAdvertiser
pub struct BluetoothLeAdvertiser(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for BluetoothLeAdvertiser with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for BluetoothLeAdvertiser with fn from_jobject(
  obj,
) {
  BluetoothLeAdvertiser(obj)
}

///|
pub impl @JniRuntime.JavaObject for BluetoothLeAdvertiser with fn static_class_name() {
  Some(b"android/bluetooth/le/BluetoothLeAdvertiser")
}

///|
pub impl Eq for BluetoothLeAdvertiser with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for BluetoothLeAdvertiser with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for BluetoothLeAdvertiser with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend BluetoothLeAdvertiser with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend BluetoothLeAdvertiser with Eq::{equal, not_equal}

///|
pub extend BluetoothLeAdvertiser with Hash::{hash_combine, hash}

///|
pub extend BluetoothLeAdvertiser with Show::{output, to_string}

///|
pub impl @debug.Debug for BluetoothLeAdvertiser with fn to_repr(self) {
  @debug.Repr::opaque_(
    "BluetoothLeAdvertiser",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend BluetoothLeAdvertiser with @debug.Debug::{to_repr}

///|
pub(open) trait IsBluetoothLeAdvertiser {
  fn as_bluetooth_le_advertiser(Self) -> BluetoothLeAdvertiser
}

///|
pub impl IsBluetoothLeAdvertiser for BluetoothLeAdvertiser with fn as_bluetooth_le_advertiser(
  self,
) {
  self
}

///|
pub extend BluetoothLeAdvertiser with IsBluetoothLeAdvertiser::{
  as_bluetooth_le_advertiser,
}

///|
pub impl @JavaLang.IsObject for BluetoothLeAdvertiser with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend BluetoothLeAdvertiser with @JavaLang.IsObject::{as_object}

///|
let m_bluetooth_le_advertiser__start_advertising : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/BluetoothLeAdvertiser", b"startAdvertising", b"(Landroid/bluetooth/le/AdvertiseSettings;Landroid/bluetooth/le/AdvertiseData;Landroid/bluetooth/le/AdvertiseCallback;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/BluetoothLeAdvertiser#startAdvertising(android.bluetooth.le.AdvertiseSettings,%20android.bluetooth.le.AdvertiseData,%20android.bluetooth.le.AdvertiseCallback)>
pub fn[T0 : IsAdvertiseSettings, T1 : IsAdvertiseData, T2 : IsAdvertiseCallback] BluetoothLeAdvertiser::start_advertising(
  self : BluetoothLeAdvertiser,
  settings : T0,
  advertise_data : T1,
  callback : T2,
) -> Unit {
  let args = m_bluetooth_le_advertiser__start_advertising.borrow_args(3)
  let held0 = settings.as_advertise_settings().as_jobject()
  args.set_obj(0, held0)
  let held1 = advertise_data.as_advertise_data().as_jobject()
  args.set_obj(1, held1)
  let held2 = callback.as_advertise_callback().as_jobject()
  args.set_obj(2, held2)
  m_bluetooth_le_advertiser__start_advertising.invoke_void(self.0, args)
  m_bluetooth_le_advertiser__start_advertising.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
let m_bluetooth_le_advertiser__start_advertising_advertise_data_advertise_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/BluetoothLeAdvertiser", b"startAdvertising", b"(Landroid/bluetooth/le/AdvertiseSettings;Landroid/bluetooth/le/AdvertiseData;Landroid/bluetooth/le/AdvertiseData;Landroid/bluetooth/le/AdvertiseCallback;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/BluetoothLeAdvertiser#startAdvertising(android.bluetooth.le.AdvertiseSettings,%20android.bluetooth.le.AdvertiseData,%20android.bluetooth.le.AdvertiseData,%20android.bluetooth.le.AdvertiseCallback)>
pub fn[
  T0 : IsAdvertiseSettings,
  T1 : IsAdvertiseData,
  T2 : IsAdvertiseData,
  T3 : IsAdvertiseCallback,
] BluetoothLeAdvertiser::start_advertising_advertise_data_advertise_callback(
  self : BluetoothLeAdvertiser,
  settings : T0,
  advertise_data : T1,
  scan_response : T2,
  callback : T3,
) -> Unit {
  let args = m_bluetooth_le_advertiser__start_advertising_advertise_data_advertise_callback.borrow_args(
    4,
  )
  let held0 = settings.as_advertise_settings().as_jobject()
  args.set_obj(0, held0)
  let held1 = advertise_data.as_advertise_data().as_jobject()
  args.set_obj(1, held1)
  let held2 = scan_response.as_advertise_data().as_jobject()
  args.set_obj(2, held2)
  let held3 = callback.as_advertise_callback().as_jobject()
  args.set_obj(3, held3)
  m_bluetooth_le_advertiser__start_advertising_advertise_data_advertise_callback.invoke_void(
    self.0,
    args,
  )
  m_bluetooth_le_advertiser__start_advertising_advertise_data_advertise_callback.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
}

///|
let m_bluetooth_le_advertiser__start_advertising_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/BluetoothLeAdvertiser", b"startAdvertisingSet", b"(Landroid/bluetooth/le/AdvertisingSetParameters;Landroid/bluetooth/le/AdvertiseData;Landroid/bluetooth/le/AdvertiseData;Landroid/bluetooth/le/PeriodicAdvertisingParameters;Landroid/bluetooth/le/AdvertiseData;Landroid/bluetooth/le/AdvertisingSetCallback;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/BluetoothLeAdvertiser#startAdvertisingSet(android.bluetooth.le.AdvertisingSetParameters,%20android.bluetooth.le.AdvertiseData,%20android.bluetooth.le.AdvertiseData,%20android.bluetooth.le.PeriodicAdvertisingParameters,%20android.bluetooth.le.AdvertiseData,%20android.bluetooth.le.AdvertisingSetCallback)>
pub fn[
  T0 : IsAdvertisingSetParameters,
  T1 : IsAdvertiseData,
  T2 : IsAdvertiseData,
  T3 : IsPeriodicAdvertisingParameters,
  T4 : IsAdvertiseData,
  T5 : IsAdvertisingSetCallback,
] BluetoothLeAdvertiser::start_advertising_set(
  self : BluetoothLeAdvertiser,
  parameters : T0,
  advertise_data : T1,
  scan_response : T2,
  periodic_parameters : T3,
  periodic_data : T4,
  callback : T5,
) -> Unit {
  let args = m_bluetooth_le_advertiser__start_advertising_set.borrow_args(6)
  let held0 = parameters.as_advertising_set_parameters().as_jobject()
  args.set_obj(0, held0)
  let held1 = advertise_data.as_advertise_data().as_jobject()
  args.set_obj(1, held1)
  let held2 = scan_response.as_advertise_data().as_jobject()
  args.set_obj(2, held2)
  let held3 = periodic_parameters
    .as_periodic_advertising_parameters()
    .as_jobject()
  args.set_obj(3, held3)
  let held4 = periodic_data.as_advertise_data().as_jobject()
  args.set_obj(4, held4)
  let held5 = callback.as_advertising_set_callback().as_jobject()
  args.set_obj(5, held5)
  m_bluetooth_le_advertiser__start_advertising_set.invoke_void(self.0, args)
  m_bluetooth_le_advertiser__start_advertising_set.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
  @JniRuntime.keepalive(held5)
}

///|
let m_bluetooth_le_advertiser__start_advertising_set_handler : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/BluetoothLeAdvertiser", b"startAdvertisingSet", b"(Landroid/bluetooth/le/AdvertisingSetParameters;Landroid/bluetooth/le/AdvertiseData;Landroid/bluetooth/le/AdvertiseData;Landroid/bluetooth/le/PeriodicAdvertisingParameters;Landroid/bluetooth/le/AdvertiseData;Landroid/bluetooth/le/AdvertisingSetCallback;Landroid/os/Handler;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/BluetoothLeAdvertiser#startAdvertisingSet(android.bluetooth.le.AdvertisingSetParameters,%20android.bluetooth.le.AdvertiseData,%20android.bluetooth.le.AdvertiseData,%20android.bluetooth.le.PeriodicAdvertisingParameters,%20android.bluetooth.le.AdvertiseData,%20android.bluetooth.le.AdvertisingSetCallback,%20android.os.Handler)>
pub fn[
  T0 : IsAdvertisingSetParameters,
  T1 : IsAdvertiseData,
  T2 : IsAdvertiseData,
  T3 : IsPeriodicAdvertisingParameters,
  T4 : IsAdvertiseData,
  T5 : IsAdvertisingSetCallback,
  T6 : @AndroidOs.IsHandler,
] BluetoothLeAdvertiser::start_advertising_set_handler(
  self : BluetoothLeAdvertiser,
  parameters : T0,
  advertise_data : T1,
  scan_response : T2,
  periodic_parameters : T3,
  periodic_data : T4,
  callback : T5,
  handler : T6,
) -> Unit {
  let args = m_bluetooth_le_advertiser__start_advertising_set_handler.borrow_args(
    7,
  )
  let held0 = parameters.as_advertising_set_parameters().as_jobject()
  args.set_obj(0, held0)
  let held1 = advertise_data.as_advertise_data().as_jobject()
  args.set_obj(1, held1)
  let held2 = scan_response.as_advertise_data().as_jobject()
  args.set_obj(2, held2)
  let held3 = periodic_parameters
    .as_periodic_advertising_parameters()
    .as_jobject()
  args.set_obj(3, held3)
  let held4 = periodic_data.as_advertise_data().as_jobject()
  args.set_obj(4, held4)
  let held5 = callback.as_advertising_set_callback().as_jobject()
  args.set_obj(5, held5)
  let held6 = handler.as_handler().as_jobject()
  args.set_obj(6, held6)
  m_bluetooth_le_advertiser__start_advertising_set_handler.invoke_void(
    self.0,
    args,
  )
  m_bluetooth_le_advertiser__start_advertising_set_handler.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
  @JniRuntime.keepalive(held5)
  @JniRuntime.keepalive(held6)
}

///|
let m_bluetooth_le_advertiser__start_advertising_set_int_int_advertising_set_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/BluetoothLeAdvertiser", b"startAdvertisingSet", b"(Landroid/bluetooth/le/AdvertisingSetParameters;Landroid/bluetooth/le/AdvertiseData;Landroid/bluetooth/le/AdvertiseData;Landroid/bluetooth/le/PeriodicAdvertisingParameters;Landroid/bluetooth/le/AdvertiseData;IILandroid/bluetooth/le/AdvertisingSetCallback;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/BluetoothLeAdvertiser#startAdvertisingSet(android.bluetooth.le.AdvertisingSetParameters,%20android.bluetooth.le.AdvertiseData,%20android.bluetooth.le.AdvertiseData,%20android.bluetooth.le.PeriodicAdvertisingParameters,%20android.bluetooth.le.AdvertiseData,%20int,%20int,%20android.bluetooth.le.AdvertisingSetCallback)>
pub fn[
  T0 : IsAdvertisingSetParameters,
  T1 : IsAdvertiseData,
  T2 : IsAdvertiseData,
  T3 : IsPeriodicAdvertisingParameters,
  T4 : IsAdvertiseData,
  T7 : IsAdvertisingSetCallback,
] BluetoothLeAdvertiser::start_advertising_set_int_int_advertising_set_callback(
  self : BluetoothLeAdvertiser,
  parameters : T0,
  advertise_data : T1,
  scan_response : T2,
  periodic_parameters : T3,
  periodic_data : T4,
  duration : Int32,
  max_extended_advertising_events : Int32,
  callback : T7,
) -> Unit {
  let args = m_bluetooth_le_advertiser__start_advertising_set_int_int_advertising_set_callback.borrow_args(
    8,
  )
  let held0 = parameters.as_advertising_set_parameters().as_jobject()
  args.set_obj(0, held0)
  let held1 = advertise_data.as_advertise_data().as_jobject()
  args.set_obj(1, held1)
  let held2 = scan_response.as_advertise_data().as_jobject()
  args.set_obj(2, held2)
  let held3 = periodic_parameters
    .as_periodic_advertising_parameters()
    .as_jobject()
  args.set_obj(3, held3)
  let held4 = periodic_data.as_advertise_data().as_jobject()
  args.set_obj(4, held4)
  args.set_i32(5, duration)
  args.set_i32(6, max_extended_advertising_events)
  let held7 = callback.as_advertising_set_callback().as_jobject()
  args.set_obj(7, held7)
  m_bluetooth_le_advertiser__start_advertising_set_int_int_advertising_set_callback.invoke_void(
    self.0,
    args,
  )
  m_bluetooth_le_advertiser__start_advertising_set_int_int_advertising_set_callback.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
  @JniRuntime.keepalive(held7)
}

///|
let m_bluetooth_le_advertiser__start_advertising_set_int_int_advertising_set_callback_handler : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/BluetoothLeAdvertiser", b"startAdvertisingSet", b"(Landroid/bluetooth/le/AdvertisingSetParameters;Landroid/bluetooth/le/AdvertiseData;Landroid/bluetooth/le/AdvertiseData;Landroid/bluetooth/le/PeriodicAdvertisingParameters;Landroid/bluetooth/le/AdvertiseData;IILandroid/bluetooth/le/AdvertisingSetCallback;Landroid/os/Handler;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/BluetoothLeAdvertiser#startAdvertisingSet(android.bluetooth.le.AdvertisingSetParameters,%20android.bluetooth.le.AdvertiseData,%20android.bluetooth.le.AdvertiseData,%20android.bluetooth.le.PeriodicAdvertisingParameters,%20android.bluetooth.le.AdvertiseData,%20int,%20int,%20android.bluetooth.le.AdvertisingSetCallback,%20android.os.Handler)>
pub fn[
  T0 : IsAdvertisingSetParameters,
  T1 : IsAdvertiseData,
  T2 : IsAdvertiseData,
  T3 : IsPeriodicAdvertisingParameters,
  T4 : IsAdvertiseData,
  T7 : IsAdvertisingSetCallback,
  T8 : @AndroidOs.IsHandler,
] BluetoothLeAdvertiser::start_advertising_set_int_int_advertising_set_callback_handler(
  self : BluetoothLeAdvertiser,
  parameters : T0,
  advertise_data : T1,
  scan_response : T2,
  periodic_parameters : T3,
  periodic_data : T4,
  duration : Int32,
  max_extended_advertising_events : Int32,
  callback : T7,
  handler : T8,
) -> Unit {
  let args = m_bluetooth_le_advertiser__start_advertising_set_int_int_advertising_set_callback_handler.borrow_args(
    9,
  )
  let held0 = parameters.as_advertising_set_parameters().as_jobject()
  args.set_obj(0, held0)
  let held1 = advertise_data.as_advertise_data().as_jobject()
  args.set_obj(1, held1)
  let held2 = scan_response.as_advertise_data().as_jobject()
  args.set_obj(2, held2)
  let held3 = periodic_parameters
    .as_periodic_advertising_parameters()
    .as_jobject()
  args.set_obj(3, held3)
  let held4 = periodic_data.as_advertise_data().as_jobject()
  args.set_obj(4, held4)
  args.set_i32(5, duration)
  args.set_i32(6, max_extended_advertising_events)
  let held7 = callback.as_advertising_set_callback().as_jobject()
  args.set_obj(7, held7)
  let held8 = handler.as_handler().as_jobject()
  args.set_obj(8, held8)
  m_bluetooth_le_advertiser__start_advertising_set_int_int_advertising_set_callback_handler.invoke_void(
    self.0,
    args,
  )
  m_bluetooth_le_advertiser__start_advertising_set_int_int_advertising_set_callback_handler.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
  @JniRuntime.keepalive(held7)
  @JniRuntime.keepalive(held8)
}

///|
let m_bluetooth_le_advertiser__stop_advertising : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/BluetoothLeAdvertiser", b"stopAdvertising", b"(Landroid/bluetooth/le/AdvertiseCallback;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/BluetoothLeAdvertiser#stopAdvertising(android.bluetooth.le.AdvertiseCallback)>
pub fn[T : IsAdvertiseCallback] BluetoothLeAdvertiser::stop_advertising(
  self : BluetoothLeAdvertiser,
  callback : T,
) -> Unit {
  m_bluetooth_le_advertiser__stop_advertising.invoke_void_obj(
    self.0,
    callback.as_advertise_callback().as_jobject(),
  )
}

///|
let m_bluetooth_le_advertiser__stop_advertising_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/BluetoothLeAdvertiser", b"stopAdvertisingSet", b"(Landroid/bluetooth/le/AdvertisingSetCallback;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/BluetoothLeAdvertiser#stopAdvertisingSet(android.bluetooth.le.AdvertisingSetCallback)>
pub fn[T : IsAdvertisingSetCallback] BluetoothLeAdvertiser::stop_advertising_set(
  self : BluetoothLeAdvertiser,
  callback : T,
) -> Unit {
  m_bluetooth_le_advertiser__stop_advertising_set.invoke_void_obj(
    self.0,
    callback.as_advertising_set_callback().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] BluetoothLeAdvertiser::cast(
  obj : T,
) -> BluetoothLeAdvertiser? {
  @JniRuntime.cast(obj.as_jobject())
}
