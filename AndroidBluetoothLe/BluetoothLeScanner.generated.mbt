///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/BluetoothLeScanner>
/// java: android.bluetooth.le.BluetoothLeScanner
pub struct BluetoothLeScanner(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for BluetoothLeScanner with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for BluetoothLeScanner with fn from_jobject(obj) {
  BluetoothLeScanner(obj)
}

///|
pub impl @JniRuntime.JavaObject for BluetoothLeScanner with fn static_class_name() {
  Some(b"android/bluetooth/le/BluetoothLeScanner")
}

///|
pub impl Eq for BluetoothLeScanner with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for BluetoothLeScanner with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for BluetoothLeScanner with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend BluetoothLeScanner with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend BluetoothLeScanner with Eq::{equal, not_equal}

///|
pub extend BluetoothLeScanner with Hash::{hash_combine, hash}

///|
pub extend BluetoothLeScanner with Show::{output, to_string}

///|
pub impl @debug.Debug for BluetoothLeScanner with fn to_repr(self) {
  @debug.Repr::opaque_(
    "BluetoothLeScanner",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend BluetoothLeScanner with @debug.Debug::{to_repr}

///|
pub(open) trait IsBluetoothLeScanner {
  fn as_bluetooth_le_scanner(Self) -> BluetoothLeScanner
}

///|
pub impl IsBluetoothLeScanner for BluetoothLeScanner with fn as_bluetooth_le_scanner(
  self,
) {
  self
}

///|
pub extend BluetoothLeScanner with IsBluetoothLeScanner::{
  as_bluetooth_le_scanner,
}

///|
pub impl @JavaLang.IsObject for BluetoothLeScanner with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend BluetoothLeScanner with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/BluetoothLeScanner#EXTRA_CALLBACK_TYPE>
pub const BluetoothLeScanner_EXTRA_CALLBACK_TYPE : String = "android.bluetooth.le.extra.CALLBACK_TYPE"

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/BluetoothLeScanner#EXTRA_ERROR_CODE>
pub const BluetoothLeScanner_EXTRA_ERROR_CODE : String = "android.bluetooth.le.extra.ERROR_CODE"

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/BluetoothLeScanner#EXTRA_LIST_SCAN_RESULT>
pub const BluetoothLeScanner_EXTRA_LIST_SCAN_RESULT : String = "android.bluetooth.le.extra.LIST_SCAN_RESULT"

///|
let m_bluetooth_le_scanner__flush_pending_scan_results : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/BluetoothLeScanner", b"flushPendingScanResults", b"(Landroid/bluetooth/le/ScanCallback;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/BluetoothLeScanner#flushPendingScanResults(android.bluetooth.le.ScanCallback)>
pub fn[T : IsScanCallback] BluetoothLeScanner::flush_pending_scan_results(
  self : BluetoothLeScanner,
  callback : T,
) -> Unit {
  m_bluetooth_le_scanner__flush_pending_scan_results.invoke_void_obj(
    self.0,
    callback.as_scan_callback().as_jobject(),
  )
}

///|
let m_bluetooth_le_scanner__start_scan : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/BluetoothLeScanner", b"startScan", b"(Landroid/bluetooth/le/ScanCallback;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/BluetoothLeScanner#startScan(android.bluetooth.le.ScanCallback)>
pub fn[T : IsScanCallback] BluetoothLeScanner::start_scan(
  self : BluetoothLeScanner,
  callback : T,
) -> Unit {
  m_bluetooth_le_scanner__start_scan.invoke_void_obj(
    self.0,
    callback.as_scan_callback().as_jobject(),
  )
}

///|
let m_bluetooth_le_scanner__start_scan_list_scan_settings_pending_intent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/BluetoothLeScanner", b"startScan", b"(Ljava/util/List;Landroid/bluetooth/le/ScanSettings;Landroid/app/PendingIntent;)I",
  false,
)

///|
/// signature: (Ljava/util/List<Landroid/bluetooth/le/ScanFilter;>;Landroid/bluetooth/le/ScanSettings;Landroid/app/PendingIntent;)I
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/BluetoothLeScanner#startScan(java.util.List,%20android.bluetooth.le.ScanSettings,%20android.app.PendingIntent)>
pub fn[T0 : @JavaUtil.IsList, T1 : IsScanSettings] BluetoothLeScanner::start_scan_list_scan_settings_pending_intent(
  self : BluetoothLeScanner,
  filters : T0?,
  settings : T1?,
  callback_intent : @JniRuntime.JObject,
) -> Int32 {
  let args = m_bluetooth_le_scanner__start_scan_list_scan_settings_pending_intent.borrow_args(
    3,
  )
  let held0 = match filters {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_list().as_jobject()
  }
  args.set_obj(0, held0)
  let held1 = match settings {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_scan_settings().as_jobject()
  }
  args.set_obj(1, held1)
  let held2 = callback_intent.as_jobject()
  args.set_obj(2, held2)
  let value = m_bluetooth_le_scanner__start_scan_list_scan_settings_pending_intent.invoke_i32(
    self.0,
    args,
  )
  m_bluetooth_le_scanner__start_scan_list_scan_settings_pending_intent.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  value
}

///|
let m_bluetooth_le_scanner__start_scan_list_scan_settings_scan_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/BluetoothLeScanner", b"startScan", b"(Ljava/util/List;Landroid/bluetooth/le/ScanSettings;Landroid/bluetooth/le/ScanCallback;)V",
  false,
)

///|
/// signature: (Ljava/util/List<Landroid/bluetooth/le/ScanFilter;>;Landroid/bluetooth/le/ScanSettings;Landroid/bluetooth/le/ScanCallback;)V
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/BluetoothLeScanner#startScan(java.util.List,%20android.bluetooth.le.ScanSettings,%20android.bluetooth.le.ScanCallback)>
pub fn[T0 : @JavaUtil.IsList, T1 : IsScanSettings, T2 : IsScanCallback] BluetoothLeScanner::start_scan_list_scan_settings_scan_callback(
  self : BluetoothLeScanner,
  filters : T0,
  settings : T1,
  callback : T2,
) -> Unit {
  let args = m_bluetooth_le_scanner__start_scan_list_scan_settings_scan_callback.borrow_args(
    3,
  )
  let held0 = filters.as_list().as_jobject()
  args.set_obj(0, held0)
  let held1 = settings.as_scan_settings().as_jobject()
  args.set_obj(1, held1)
  let held2 = callback.as_scan_callback().as_jobject()
  args.set_obj(2, held2)
  m_bluetooth_le_scanner__start_scan_list_scan_settings_scan_callback.invoke_void(
    self.0,
    args,
  )
  m_bluetooth_le_scanner__start_scan_list_scan_settings_scan_callback.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
let m_bluetooth_le_scanner__stop_scan : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/BluetoothLeScanner", b"stopScan", b"(Landroid/bluetooth/le/ScanCallback;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/BluetoothLeScanner#stopScan(android.bluetooth.le.ScanCallback)>
pub fn[T : IsScanCallback] BluetoothLeScanner::stop_scan(
  self : BluetoothLeScanner,
  callback : T,
) -> Unit {
  m_bluetooth_le_scanner__stop_scan.invoke_void_obj(
    self.0,
    callback.as_scan_callback().as_jobject(),
  )
}

///|
let m_bluetooth_le_scanner__stop_scan_pending_intent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/BluetoothLeScanner", b"stopScan", b"(Landroid/app/PendingIntent;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/BluetoothLeScanner#stopScan(android.app.PendingIntent)>
pub fn BluetoothLeScanner::stop_scan_pending_intent(
  self : BluetoothLeScanner,
  callback_intent : @JniRuntime.JObject,
) -> Unit {
  m_bluetooth_le_scanner__stop_scan_pending_intent.invoke_void_obj(
    self.0,
    callback_intent.as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] BluetoothLeScanner::cast(
  obj : T,
) -> BluetoothLeScanner? {
  @JniRuntime.cast(obj.as_jobject())
}
