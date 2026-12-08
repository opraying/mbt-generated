///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAdapter.LeScanCallback>
/// java: android.bluetooth.BluetoothAdapter$LeScanCallback
pub struct BluetoothAdapter_LeScanCallback(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for BluetoothAdapter_LeScanCallback with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for BluetoothAdapter_LeScanCallback with fn from_jobject(
  obj,
) {
  BluetoothAdapter_LeScanCallback(obj)
}

///|
pub impl @JniRuntime.JavaObject for BluetoothAdapter_LeScanCallback with fn static_class_name() {
  Some(b"android/bluetooth/BluetoothAdapter$LeScanCallback")
}

///|
pub impl Eq for BluetoothAdapter_LeScanCallback with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for BluetoothAdapter_LeScanCallback with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for BluetoothAdapter_LeScanCallback with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend BluetoothAdapter_LeScanCallback with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend BluetoothAdapter_LeScanCallback with Eq::{equal, not_equal}

///|
pub extend BluetoothAdapter_LeScanCallback with Hash::{hash_combine, hash}

///|
pub extend BluetoothAdapter_LeScanCallback with Show::{output, to_string}

///|
pub impl @debug.Debug for BluetoothAdapter_LeScanCallback with fn to_repr(self) {
  @debug.Repr::opaque_(
    "BluetoothAdapter_LeScanCallback",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend BluetoothAdapter_LeScanCallback with @debug.Debug::{to_repr}

///|
pub(open) trait IsBluetoothAdapter_LeScanCallback {
  fn as_bluetooth_adapter_le_scan_callback(Self) -> BluetoothAdapter_LeScanCallback
}

///|
pub impl IsBluetoothAdapter_LeScanCallback for BluetoothAdapter_LeScanCallback with fn as_bluetooth_adapter_le_scan_callback(
  self,
) {
  self
}

///|
pub extend BluetoothAdapter_LeScanCallback with IsBluetoothAdapter_LeScanCallback::{
  as_bluetooth_adapter_le_scan_callback,
}

///|
pub impl @JavaLang.IsObject for BluetoothAdapter_LeScanCallback with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend BluetoothAdapter_LeScanCallback with @JavaLang.IsObject::{as_object}

///|
let m_bluetooth_adapter_le_scan_callback__on_le_scan : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothAdapter$LeScanCallback", b"onLeScan", b"(Landroid/bluetooth/BluetoothDevice;I[B)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAdapter.LeScanCallback#onLeScan(android.bluetooth.BluetoothDevice,%20int,%20byte[])>
pub fn[T : IsBluetoothDevice] BluetoothAdapter_LeScanCallback::on_le_scan(
  self : BluetoothAdapter_LeScanCallback,
  arg0 : T,
  arg1 : Int32,
  arg2 : @JniRuntime.JByteArray,
) -> Unit {
  let args = m_bluetooth_adapter_le_scan_callback__on_le_scan.borrow_args(3)
  let held0 = arg0.as_bluetooth_device().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, arg1)
  let held2 = arg2.as_jobject()
  args.set_obj(2, held2)
  m_bluetooth_adapter_le_scan_callback__on_le_scan.invoke_void(self.0, args)
  m_bluetooth_adapter_le_scan_callback__on_le_scan.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
}

///|
pub fn[T : @JniRuntime.JavaObject] BluetoothAdapter_LeScanCallback::cast(
  obj : T,
) -> BluetoothAdapter_LeScanCallback? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.bluetooth.BluetoothAdapter$LeScanCallback.onLeScan`.
pub fn BluetoothAdapter_LeScanCallback::implement(
  on_le_scan : (BluetoothDevice?, Int32, @JniRuntime.JByteArray?) -> Unit raise?,
) -> BluetoothAdapter_LeScanCallback raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/bluetooth/BluetoothAdapter$LeScanCallback"],
    (__sig, __args) => {
      if __sig == "onLeScan(Landroid/bluetooth/BluetoothDevice;I[B)V" &&
        __args.length() >= 3 {
        let __a0 : BluetoothDevice? = match __args[0] {
          None => None
          Some(obj) => Some(BluetoothDevice::from_jobject(obj))
        }
        let __a1 = @JniRuntime.unbox_int(__args[1])
        let __a2 : @JniRuntime.JByteArray? = match __args[2] {
          None => None
          Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
        }
        on_le_scan(__a0, __a1, __a2)
        None
      } else {
        None
      }
    },
  )
  BluetoothAdapter_LeScanCallback::from_jobject(__proxy)
}
