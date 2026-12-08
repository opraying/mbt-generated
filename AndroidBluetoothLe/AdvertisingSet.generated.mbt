///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/AdvertisingSet>
/// java: android.bluetooth.le.AdvertisingSet
pub struct AdvertisingSet(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AdvertisingSet with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AdvertisingSet with fn from_jobject(obj) {
  AdvertisingSet(obj)
}

///|
pub impl @JniRuntime.JavaObject for AdvertisingSet with fn static_class_name() {
  Some(b"android/bluetooth/le/AdvertisingSet")
}

///|
pub impl Eq for AdvertisingSet with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AdvertisingSet with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AdvertisingSet with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AdvertisingSet with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AdvertisingSet with Eq::{equal, not_equal}

///|
pub extend AdvertisingSet with Hash::{hash_combine, hash}

///|
pub extend AdvertisingSet with Show::{output, to_string}

///|
pub impl @debug.Debug for AdvertisingSet with fn to_repr(self) {
  @debug.Repr::opaque_(
    "AdvertisingSet",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AdvertisingSet with @debug.Debug::{to_repr}

///|
pub(open) trait IsAdvertisingSet {
  fn as_advertising_set(Self) -> AdvertisingSet
}

///|
pub impl IsAdvertisingSet for AdvertisingSet with fn as_advertising_set(self) {
  self
}

///|
pub extend AdvertisingSet with IsAdvertisingSet::{as_advertising_set}

///|
pub impl @JavaLang.IsObject for AdvertisingSet with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AdvertisingSet with @JavaLang.IsObject::{as_object}

///|
let m_advertising_set__enable_advertising : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/AdvertisingSet", b"enableAdvertising", b"(ZII)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/AdvertisingSet#enableAdvertising(boolean,%20int,%20int)>
pub fn AdvertisingSet::enable_advertising(
  self : AdvertisingSet,
  enable : Bool,
  duration : Int32,
  max_extended_advertising_events : Int32,
) -> Unit {
  let args = m_advertising_set__enable_advertising.borrow_args(3)
  args.set_bool(0, enable)
  args.set_i32(1, duration)
  args.set_i32(2, max_extended_advertising_events)
  m_advertising_set__enable_advertising.invoke_void(self.0, args)
  m_advertising_set__enable_advertising.release_args()
}

///|
let m_advertising_set__set_advertising_data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/AdvertisingSet", b"setAdvertisingData", b"(Landroid/bluetooth/le/AdvertiseData;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/AdvertisingSet#setAdvertisingData(android.bluetooth.le.AdvertiseData)>
pub fn[T : IsAdvertiseData] AdvertisingSet::set_advertising_data(
  self : AdvertisingSet,
  advertise_data : T,
) -> Unit {
  m_advertising_set__set_advertising_data.invoke_void_obj(
    self.0,
    advertise_data.as_advertise_data().as_jobject(),
  )
}

///|
let m_advertising_set__set_advertising_parameters : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/AdvertisingSet", b"setAdvertisingParameters", b"(Landroid/bluetooth/le/AdvertisingSetParameters;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/AdvertisingSet#setAdvertisingParameters(android.bluetooth.le.AdvertisingSetParameters)>
pub fn[T : IsAdvertisingSetParameters] AdvertisingSet::set_advertising_parameters(
  self : AdvertisingSet,
  parameters : T,
) -> Unit {
  m_advertising_set__set_advertising_parameters.invoke_void_obj(
    self.0,
    parameters.as_advertising_set_parameters().as_jobject(),
  )
}

///|
let m_advertising_set__set_periodic_advertising_data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/AdvertisingSet", b"setPeriodicAdvertisingData", b"(Landroid/bluetooth/le/AdvertiseData;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/AdvertisingSet#setPeriodicAdvertisingData(android.bluetooth.le.AdvertiseData)>
pub fn[T : IsAdvertiseData] AdvertisingSet::set_periodic_advertising_data(
  self : AdvertisingSet,
  periodic_data : T,
) -> Unit {
  m_advertising_set__set_periodic_advertising_data.invoke_void_obj(
    self.0,
    periodic_data.as_advertise_data().as_jobject(),
  )
}

///|
let m_advertising_set__set_periodic_advertising_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/AdvertisingSet", b"setPeriodicAdvertisingEnabled", b"(Z)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/AdvertisingSet#setPeriodicAdvertisingEnabled(boolean)>
pub fn AdvertisingSet::set_periodic_advertising_enabled(
  self : AdvertisingSet,
  enable : Bool,
) -> Unit {
  m_advertising_set__set_periodic_advertising_enabled.invoke_void_bool(
    self.0,
    enable,
  )
}

///|
let m_advertising_set__set_periodic_advertising_parameters : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/AdvertisingSet", b"setPeriodicAdvertisingParameters", b"(Landroid/bluetooth/le/PeriodicAdvertisingParameters;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/AdvertisingSet#setPeriodicAdvertisingParameters(android.bluetooth.le.PeriodicAdvertisingParameters)>
pub fn[T : IsPeriodicAdvertisingParameters] AdvertisingSet::set_periodic_advertising_parameters(
  self : AdvertisingSet,
  parameters : T,
) -> Unit {
  m_advertising_set__set_periodic_advertising_parameters.invoke_void_obj(
    self.0,
    parameters.as_periodic_advertising_parameters().as_jobject(),
  )
}

///|
let m_advertising_set__set_scan_response_data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/AdvertisingSet", b"setScanResponseData", b"(Landroid/bluetooth/le/AdvertiseData;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/AdvertisingSet#setScanResponseData(android.bluetooth.le.AdvertiseData)>
pub fn[T : IsAdvertiseData] AdvertisingSet::set_scan_response_data(
  self : AdvertisingSet,
  scan_response : T,
) -> Unit {
  m_advertising_set__set_scan_response_data.invoke_void_obj(
    self.0,
    scan_response.as_advertise_data().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] AdvertisingSet::cast(
  obj : T,
) -> AdvertisingSet? {
  @JniRuntime.cast(obj.as_jobject())
}
