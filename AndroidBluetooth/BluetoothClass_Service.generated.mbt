///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothClass.Service>
/// java: android.bluetooth.BluetoothClass$Service
pub struct BluetoothClass_Service(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for BluetoothClass_Service with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for BluetoothClass_Service with fn from_jobject(
  obj,
) {
  BluetoothClass_Service(obj)
}

///|
pub impl @JniRuntime.JavaObject for BluetoothClass_Service with fn static_class_name() {
  Some(b"android/bluetooth/BluetoothClass$Service")
}

///|
pub impl Eq for BluetoothClass_Service with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for BluetoothClass_Service with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for BluetoothClass_Service with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend BluetoothClass_Service with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend BluetoothClass_Service with Eq::{equal, not_equal}

///|
pub extend BluetoothClass_Service with Hash::{hash_combine, hash}

///|
pub extend BluetoothClass_Service with Show::{output, to_string}

///|
pub impl @debug.Debug for BluetoothClass_Service with fn to_repr(self) {
  @debug.Repr::opaque_(
    "BluetoothClass_Service",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend BluetoothClass_Service with @debug.Debug::{to_repr}

///|
pub(open) trait IsBluetoothClass_Service {
  fn as_bluetooth_class_service(Self) -> BluetoothClass_Service
}

///|
pub impl IsBluetoothClass_Service for BluetoothClass_Service with fn as_bluetooth_class_service(
  self,
) {
  self
}

///|
pub extend BluetoothClass_Service with IsBluetoothClass_Service::{
  as_bluetooth_class_service,
}

///|
pub impl @JavaLang.IsObject for BluetoothClass_Service with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend BluetoothClass_Service with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothClass.Service#AUDIO>
pub const BluetoothClass_Service_AUDIO : Int32 = 2097152

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothClass.Service#CAPTURE>
pub const BluetoothClass_Service_CAPTURE : Int32 = 524288

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothClass.Service#INFORMATION>
pub const BluetoothClass_Service_INFORMATION : Int32 = 8388608

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothClass.Service#LE_AUDIO>
pub const BluetoothClass_Service_LE_AUDIO : Int32 = 16384

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothClass.Service#LIMITED_DISCOVERABILITY>
pub const BluetoothClass_Service_LIMITED_DISCOVERABILITY : Int32 = 8192

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothClass.Service#NETWORKING>
pub const BluetoothClass_Service_NETWORKING : Int32 = 131072

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothClass.Service#OBJECT_TRANSFER>
pub const BluetoothClass_Service_OBJECT_TRANSFER : Int32 = 1048576

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothClass.Service#POSITIONING>
pub const BluetoothClass_Service_POSITIONING : Int32 = 65536

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothClass.Service#RENDER>
pub const BluetoothClass_Service_RENDER : Int32 = 262144

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothClass.Service#TELEPHONY>
pub const BluetoothClass_Service_TELEPHONY : Int32 = 4194304

///|
let m_bluetooth_class_service__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothClass$Service", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothClass.Service#Service()>
pub fn BluetoothClass_Service::new() -> BluetoothClass_Service {
  let made = m_bluetooth_class_service__new.invoke_new_0()
  match made {
    Some(obj) => BluetoothClass_Service::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      BluetoothClass_Service::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] BluetoothClass_Service::cast(
  obj : T,
) -> BluetoothClass_Service? {
  @JniRuntime.cast(obj.as_jobject())
}
