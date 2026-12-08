///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothStatusCodes>
/// java: android.bluetooth.BluetoothStatusCodes
pub struct BluetoothStatusCodes(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for BluetoothStatusCodes with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for BluetoothStatusCodes with fn from_jobject(
  obj,
) {
  BluetoothStatusCodes(obj)
}

///|
pub impl @JniRuntime.JavaObject for BluetoothStatusCodes with fn static_class_name() {
  Some(b"android/bluetooth/BluetoothStatusCodes")
}

///|
pub impl Eq for BluetoothStatusCodes with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for BluetoothStatusCodes with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for BluetoothStatusCodes with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend BluetoothStatusCodes with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend BluetoothStatusCodes with Eq::{equal, not_equal}

///|
pub extend BluetoothStatusCodes with Hash::{hash_combine, hash}

///|
pub extend BluetoothStatusCodes with Show::{output, to_string}

///|
pub impl @debug.Debug for BluetoothStatusCodes with fn to_repr(self) {
  @debug.Repr::opaque_(
    "BluetoothStatusCodes",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend BluetoothStatusCodes with @debug.Debug::{to_repr}

///|
pub(open) trait IsBluetoothStatusCodes {
  fn as_bluetooth_status_codes(Self) -> BluetoothStatusCodes
}

///|
pub impl IsBluetoothStatusCodes for BluetoothStatusCodes with fn as_bluetooth_status_codes(
  self,
) {
  self
}

///|
pub extend BluetoothStatusCodes with IsBluetoothStatusCodes::{
  as_bluetooth_status_codes,
}

///|
pub impl @JavaLang.IsObject for BluetoothStatusCodes with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend BluetoothStatusCodes with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothStatusCodes#ERROR_BLUETOOTH_NOT_ALLOWED>
pub const BluetoothStatusCodes_ERROR_BLUETOOTH_NOT_ALLOWED : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothStatusCodes#ERROR_BLUETOOTH_NOT_ENABLED>
pub const BluetoothStatusCodes_ERROR_BLUETOOTH_NOT_ENABLED : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothStatusCodes#ERROR_DEVICE_NOT_BONDED>
pub const BluetoothStatusCodes_ERROR_DEVICE_NOT_BONDED : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothStatusCodes#ERROR_GATT_WRITE_NOT_ALLOWED>
pub const BluetoothStatusCodes_ERROR_GATT_WRITE_NOT_ALLOWED : Int32 = 200

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothStatusCodes#ERROR_GATT_WRITE_REQUEST_BUSY>
pub const BluetoothStatusCodes_ERROR_GATT_WRITE_REQUEST_BUSY : Int32 = 201

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothStatusCodes#ERROR_MISSING_BLUETOOTH_CONNECT_PERMISSION>
pub const BluetoothStatusCodes_ERROR_MISSING_BLUETOOTH_CONNECT_PERMISSION : Int32 = 6

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothStatusCodes#ERROR_PROFILE_SERVICE_NOT_BOUND>
pub const BluetoothStatusCodes_ERROR_PROFILE_SERVICE_NOT_BOUND : Int32 = 9

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothStatusCodes#ERROR_UNKNOWN>
pub const BluetoothStatusCodes_ERROR_UNKNOWN : Int32 = 2147483647

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothStatusCodes#FEATURE_NOT_CONFIGURED>
pub const BluetoothStatusCodes_FEATURE_NOT_CONFIGURED : Int32 = 30

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothStatusCodes#FEATURE_NOT_SUPPORTED>
pub const BluetoothStatusCodes_FEATURE_NOT_SUPPORTED : Int32 = 11

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothStatusCodes#FEATURE_SUPPORTED>
pub const BluetoothStatusCodes_FEATURE_SUPPORTED : Int32 = 10

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothStatusCodes#SUCCESS>
pub const BluetoothStatusCodes_SUCCESS : Int32 = 0

///|
pub fn[T : @JniRuntime.JavaObject] BluetoothStatusCodes::cast(
  obj : T,
) -> BluetoothStatusCodes? {
  @JniRuntime.cast(obj.as_jobject())
}
