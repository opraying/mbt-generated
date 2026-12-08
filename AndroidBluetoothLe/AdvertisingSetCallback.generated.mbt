///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/AdvertisingSetCallback>
/// java: android.bluetooth.le.AdvertisingSetCallback
pub struct AdvertisingSetCallback(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AdvertisingSetCallback with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AdvertisingSetCallback with fn from_jobject(
  obj,
) {
  AdvertisingSetCallback(obj)
}

///|
pub impl @JniRuntime.JavaObject for AdvertisingSetCallback with fn static_class_name() {
  Some(b"android/bluetooth/le/AdvertisingSetCallback")
}

///|
pub impl Eq for AdvertisingSetCallback with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AdvertisingSetCallback with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AdvertisingSetCallback with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AdvertisingSetCallback with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AdvertisingSetCallback with Eq::{equal, not_equal}

///|
pub extend AdvertisingSetCallback with Hash::{hash_combine, hash}

///|
pub extend AdvertisingSetCallback with Show::{output, to_string}

///|
pub impl @debug.Debug for AdvertisingSetCallback with fn to_repr(self) {
  @debug.Repr::opaque_(
    "AdvertisingSetCallback",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AdvertisingSetCallback with @debug.Debug::{to_repr}

///|
pub(open) trait IsAdvertisingSetCallback {
  fn as_advertising_set_callback(Self) -> AdvertisingSetCallback
}

///|
pub impl IsAdvertisingSetCallback for AdvertisingSetCallback with fn as_advertising_set_callback(
  self,
) {
  self
}

///|
pub extend AdvertisingSetCallback with IsAdvertisingSetCallback::{
  as_advertising_set_callback,
}

///|
pub impl @JavaLang.IsObject for AdvertisingSetCallback with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AdvertisingSetCallback with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/AdvertisingSetCallback#ADVERTISE_FAILED_ALREADY_STARTED>
pub const AdvertisingSetCallback_ADVERTISE_FAILED_ALREADY_STARTED : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/AdvertisingSetCallback#ADVERTISE_FAILED_DATA_TOO_LARGE>
pub const AdvertisingSetCallback_ADVERTISE_FAILED_DATA_TOO_LARGE : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/AdvertisingSetCallback#ADVERTISE_FAILED_FEATURE_UNSUPPORTED>
pub const AdvertisingSetCallback_ADVERTISE_FAILED_FEATURE_UNSUPPORTED : Int32 = 5

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/AdvertisingSetCallback#ADVERTISE_FAILED_INTERNAL_ERROR>
pub const AdvertisingSetCallback_ADVERTISE_FAILED_INTERNAL_ERROR : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/AdvertisingSetCallback#ADVERTISE_FAILED_TOO_MANY_ADVERTISERS>
pub const AdvertisingSetCallback_ADVERTISE_FAILED_TOO_MANY_ADVERTISERS : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/AdvertisingSetCallback#ADVERTISE_SUCCESS>
pub const AdvertisingSetCallback_ADVERTISE_SUCCESS : Int32 = 0

///|
let m_advertising_set_callback__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/AdvertisingSetCallback", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/AdvertisingSetCallback#AdvertisingSetCallback()>
pub fn AdvertisingSetCallback::new() -> AdvertisingSetCallback {
  let made = m_advertising_set_callback__new.invoke_new_0()
  match made {
    Some(obj) => AdvertisingSetCallback::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AdvertisingSetCallback::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_advertising_set_callback__on_advertising_data_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/AdvertisingSetCallback", b"onAdvertisingDataSet", b"(Landroid/bluetooth/le/AdvertisingSet;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/AdvertisingSetCallback#onAdvertisingDataSet(android.bluetooth.le.AdvertisingSet,%20int)>
pub fn[T : IsAdvertisingSet] AdvertisingSetCallback::on_advertising_data_set(
  self : AdvertisingSetCallback,
  advertising_set : T,
  status : Int32,
) -> Unit {
  m_advertising_set_callback__on_advertising_data_set.invoke_void_obj_i32(
    self.0,
    advertising_set.as_advertising_set().as_jobject(),
    status,
  )
}

///|
let m_advertising_set_callback__on_advertising_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/AdvertisingSetCallback", b"onAdvertisingEnabled", b"(Landroid/bluetooth/le/AdvertisingSet;ZI)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/AdvertisingSetCallback#onAdvertisingEnabled(android.bluetooth.le.AdvertisingSet,%20boolean,%20int)>
pub fn[T : IsAdvertisingSet] AdvertisingSetCallback::on_advertising_enabled(
  self : AdvertisingSetCallback,
  advertising_set : T,
  enable : Bool,
  status : Int32,
) -> Unit {
  let args = m_advertising_set_callback__on_advertising_enabled.borrow_args(3)
  let held0 = advertising_set.as_advertising_set().as_jobject()
  args.set_obj(0, held0)
  args.set_bool(1, enable)
  args.set_i32(2, status)
  m_advertising_set_callback__on_advertising_enabled.invoke_void(self.0, args)
  m_advertising_set_callback__on_advertising_enabled.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_advertising_set_callback__on_advertising_parameters_updated : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/AdvertisingSetCallback", b"onAdvertisingParametersUpdated",
  b"(Landroid/bluetooth/le/AdvertisingSet;II)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/AdvertisingSetCallback#onAdvertisingParametersUpdated(android.bluetooth.le.AdvertisingSet,%20int,%20int)>
pub fn[T : IsAdvertisingSet] AdvertisingSetCallback::on_advertising_parameters_updated(
  self : AdvertisingSetCallback,
  advertising_set : T,
  tx_power : Int32,
  status : Int32,
) -> Unit {
  m_advertising_set_callback__on_advertising_parameters_updated.invoke_void_obj_i32_i32(
    self.0,
    advertising_set.as_advertising_set().as_jobject(),
    tx_power,
    status,
  )
}

///|
let m_advertising_set_callback__on_advertising_set_started : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/AdvertisingSetCallback", b"onAdvertisingSetStarted", b"(Landroid/bluetooth/le/AdvertisingSet;II)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/AdvertisingSetCallback#onAdvertisingSetStarted(android.bluetooth.le.AdvertisingSet,%20int,%20int)>
pub fn[T : IsAdvertisingSet] AdvertisingSetCallback::on_advertising_set_started(
  self : AdvertisingSetCallback,
  advertising_set : T,
  tx_power : Int32,
  status : Int32,
) -> Unit {
  m_advertising_set_callback__on_advertising_set_started.invoke_void_obj_i32_i32(
    self.0,
    advertising_set.as_advertising_set().as_jobject(),
    tx_power,
    status,
  )
}

///|
let m_advertising_set_callback__on_advertising_set_stopped : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/AdvertisingSetCallback", b"onAdvertisingSetStopped", b"(Landroid/bluetooth/le/AdvertisingSet;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/AdvertisingSetCallback#onAdvertisingSetStopped(android.bluetooth.le.AdvertisingSet)>
pub fn[T : IsAdvertisingSet] AdvertisingSetCallback::on_advertising_set_stopped(
  self : AdvertisingSetCallback,
  advertising_set : T,
) -> Unit {
  m_advertising_set_callback__on_advertising_set_stopped.invoke_void_obj(
    self.0,
    advertising_set.as_advertising_set().as_jobject(),
  )
}

///|
let m_advertising_set_callback__on_periodic_advertising_data_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/AdvertisingSetCallback", b"onPeriodicAdvertisingDataSet",
  b"(Landroid/bluetooth/le/AdvertisingSet;I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/AdvertisingSetCallback#onPeriodicAdvertisingDataSet(android.bluetooth.le.AdvertisingSet,%20int)>
pub fn[T : IsAdvertisingSet] AdvertisingSetCallback::on_periodic_advertising_data_set(
  self : AdvertisingSetCallback,
  advertising_set : T,
  status : Int32,
) -> Unit {
  m_advertising_set_callback__on_periodic_advertising_data_set.invoke_void_obj_i32(
    self.0,
    advertising_set.as_advertising_set().as_jobject(),
    status,
  )
}

///|
let m_advertising_set_callback__on_periodic_advertising_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/AdvertisingSetCallback", b"onPeriodicAdvertisingEnabled",
  b"(Landroid/bluetooth/le/AdvertisingSet;ZI)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/AdvertisingSetCallback#onPeriodicAdvertisingEnabled(android.bluetooth.le.AdvertisingSet,%20boolean,%20int)>
pub fn[T : IsAdvertisingSet] AdvertisingSetCallback::on_periodic_advertising_enabled(
  self : AdvertisingSetCallback,
  advertising_set : T,
  enable : Bool,
  status : Int32,
) -> Unit {
  let args = m_advertising_set_callback__on_periodic_advertising_enabled.borrow_args(
    3,
  )
  let held0 = advertising_set.as_advertising_set().as_jobject()
  args.set_obj(0, held0)
  args.set_bool(1, enable)
  args.set_i32(2, status)
  m_advertising_set_callback__on_periodic_advertising_enabled.invoke_void(
    self.0,
    args,
  )
  m_advertising_set_callback__on_periodic_advertising_enabled.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_advertising_set_callback__on_periodic_advertising_parameters_updated : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/AdvertisingSetCallback", b"onPeriodicAdvertisingParametersUpdated",
  b"(Landroid/bluetooth/le/AdvertisingSet;I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/AdvertisingSetCallback#onPeriodicAdvertisingParametersUpdated(android.bluetooth.le.AdvertisingSet,%20int)>
pub fn[T : IsAdvertisingSet] AdvertisingSetCallback::on_periodic_advertising_parameters_updated(
  self : AdvertisingSetCallback,
  advertising_set : T,
  status : Int32,
) -> Unit {
  m_advertising_set_callback__on_periodic_advertising_parameters_updated.invoke_void_obj_i32(
    self.0,
    advertising_set.as_advertising_set().as_jobject(),
    status,
  )
}

///|
let m_advertising_set_callback__on_scan_response_data_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/AdvertisingSetCallback", b"onScanResponseDataSet", b"(Landroid/bluetooth/le/AdvertisingSet;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/AdvertisingSetCallback#onScanResponseDataSet(android.bluetooth.le.AdvertisingSet,%20int)>
pub fn[T : IsAdvertisingSet] AdvertisingSetCallback::on_scan_response_data_set(
  self : AdvertisingSetCallback,
  advertising_set : T,
  status : Int32,
) -> Unit {
  m_advertising_set_callback__on_scan_response_data_set.invoke_void_obj_i32(
    self.0,
    advertising_set.as_advertising_set().as_jobject(),
    status,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] AdvertisingSetCallback::cast(
  obj : T,
) -> AdvertisingSetCallback? {
  @JniRuntime.cast(obj.as_jobject())
}
