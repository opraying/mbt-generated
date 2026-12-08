///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/ScanResult>
/// java: android.bluetooth.le.ScanResult
pub struct ScanResult(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ScanResult with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ScanResult with fn from_jobject(obj) {
  ScanResult(obj)
}

///|
pub impl @JniRuntime.JavaObject for ScanResult with fn static_class_name() {
  Some(b"android/bluetooth/le/ScanResult")
}

///|
pub impl Eq for ScanResult with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ScanResult with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ScanResult with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ScanResult with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ScanResult with Eq::{equal, not_equal}

///|
pub extend ScanResult with Hash::{hash_combine, hash}

///|
pub extend ScanResult with Show::{output, to_string}

///|
pub impl @debug.Debug for ScanResult with fn to_repr(self) {
  @debug.Repr::opaque_("ScanResult", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend ScanResult with @debug.Debug::{to_repr}

///|
pub(open) trait IsScanResult {
  fn as_scan_result(Self) -> ScanResult
}

///|
pub impl IsScanResult for ScanResult with fn as_scan_result(self) {
  self
}

///|
pub extend ScanResult with IsScanResult::{as_scan_result}

///|
pub impl @AndroidOs.IsParcelable for ScanResult with fn as_parcelable(self) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend ScanResult with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for ScanResult with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ScanResult with @JavaLang.IsObject::{as_object}

///|
let f_scan_result__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/bluetooth/le/ScanResult", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/bluetooth/le/ScanResult;>;
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/ScanResult#CREATOR>
pub fn ScanResult::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] {
  match f_scan_result__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/ScanResult#DATA_COMPLETE>
pub const ScanResult_DATA_COMPLETE : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/ScanResult#DATA_TRUNCATED>
pub const ScanResult_DATA_TRUNCATED : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/ScanResult#PERIODIC_INTERVAL_NOT_PRESENT>
pub const ScanResult_PERIODIC_INTERVAL_NOT_PRESENT : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/ScanResult#PHY_UNUSED>
pub const ScanResult_PHY_UNUSED : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/ScanResult#SID_NOT_PRESENT>
pub const ScanResult_SID_NOT_PRESENT : Int32 = 255

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/ScanResult#TX_POWER_NOT_PRESENT>
pub const ScanResult_TX_POWER_NOT_PRESENT : Int32 = 127

///|
let m_scan_result__advertising_sid : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/ScanResult", b"getAdvertisingSid", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/ScanResult#getAdvertisingSid()>
pub fn ScanResult::advertising_sid(self : ScanResult) -> Int32 {
  let value = m_scan_result__advertising_sid.invoke_i32_0(self.0)
  value
}

///|
let m_scan_result__data_status : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/ScanResult", b"getDataStatus", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/ScanResult#getDataStatus()>
pub fn ScanResult::data_status(self : ScanResult) -> Int32 {
  let value = m_scan_result__data_status.invoke_i32_0(self.0)
  value
}

///|
let m_scan_result__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/ScanResult", b"describeContents", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/ScanResult#describeContents()>
pub fn ScanResult::describe_contents(self : ScanResult) -> Int32 {
  let value = m_scan_result__describe_contents.invoke_i32_0(self.0)
  value
}

///|
let m_scan_result__device : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/ScanResult", b"getDevice", b"()Landroid/bluetooth/BluetoothDevice;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/ScanResult#getDevice()>
pub fn ScanResult::device(
  self : ScanResult,
) -> @AndroidBluetooth.BluetoothDevice? {
  let value = m_scan_result__device.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidBluetooth.BluetoothDevice::from_jobject(obj))
  }
}

///|
let m_scan_result__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/ScanResult", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/ScanResult#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] ScanResult::equals(
  self : ScanResult,
  obj : T?,
) -> Bool {
  let held0 = match obj {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_scan_result__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
let m_scan_result__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/ScanResult", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/ScanResult#hashCode()>
pub fn ScanResult::hash_code(self : ScanResult) -> Int32 {
  let value = m_scan_result__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_scan_result__is_connectable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/ScanResult", b"isConnectable", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/ScanResult#isConnectable()>
pub fn ScanResult::is_connectable(self : ScanResult) -> Bool {
  let value = m_scan_result__is_connectable.invoke_bool_0(self.0)
  value
}

///|
let m_scan_result__is_legacy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/ScanResult", b"isLegacy", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/ScanResult#isLegacy()>
pub fn ScanResult::is_legacy(self : ScanResult) -> Bool {
  let value = m_scan_result__is_legacy.invoke_bool_0(self.0)
  value
}

///|
let m_scan_result__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/ScanResult", b"<init>", b"(Landroid/bluetooth/BluetoothDevice;Landroid/bluetooth/le/ScanRecord;IJ)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/ScanResult#ScanResult(android.bluetooth.BluetoothDevice,%20android.bluetooth.le.ScanRecord,%20int,%20long)>
pub fn[T0 : @AndroidBluetooth.IsBluetoothDevice, T1 : IsScanRecord] ScanResult::new(
  device : T0,
  scan_record : T1,
  rssi : Int32,
  timestamp_nanos : Int64,
) -> ScanResult {
  let args = m_scan_result__new.borrow_args(4)
  let held0 = device.as_bluetooth_device().as_jobject()
  args.set_obj(0, held0)
  let held1 = scan_record.as_scan_record().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, rssi)
  args.set_i64(3, timestamp_nanos)
  let made = m_scan_result__new.invoke_new(args)
  m_scan_result__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => ScanResult::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ScanResult::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_scan_result__new_int_int_int_int_int_int_int_scan_record_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/ScanResult", b"<init>", b"(Landroid/bluetooth/BluetoothDevice;IIIIIIILandroid/bluetooth/le/ScanRecord;J)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/ScanResult#ScanResult(android.bluetooth.BluetoothDevice,%20int,%20int,%20int,%20int,%20int,%20int,%20int,%20android.bluetooth.le.ScanRecord,%20long)>
pub fn[T0 : @AndroidBluetooth.IsBluetoothDevice, T8 : IsScanRecord] ScanResult::new_int_int_int_int_int_int_int_scan_record_long(
  device : T0,
  event_type : Int32,
  primary_phy : Int32,
  secondary_phy : Int32,
  advertising_sid : Int32,
  tx_power : Int32,
  rssi : Int32,
  periodic_advertising_interval : Int32,
  scan_record : T8,
  timestamp_nanos : Int64,
) -> ScanResult {
  let args = m_scan_result__new_int_int_int_int_int_int_int_scan_record_long.borrow_args(
    10,
  )
  let held0 = device.as_bluetooth_device().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, event_type)
  args.set_i32(2, primary_phy)
  args.set_i32(3, secondary_phy)
  args.set_i32(4, advertising_sid)
  args.set_i32(5, tx_power)
  args.set_i32(6, rssi)
  args.set_i32(7, periodic_advertising_interval)
  let held8 = scan_record.as_scan_record().as_jobject()
  args.set_obj(8, held8)
  args.set_i64(9, timestamp_nanos)
  let made = m_scan_result__new_int_int_int_int_int_int_int_scan_record_long.invoke_new(
    args,
  )
  m_scan_result__new_int_int_int_int_int_int_int_scan_record_long.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held8)
  match made {
    Some(obj) => ScanResult::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ScanResult::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_scan_result__periodic_advertising_interval : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/ScanResult", b"getPeriodicAdvertisingInterval", b"()I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/ScanResult#getPeriodicAdvertisingInterval()>
pub fn ScanResult::periodic_advertising_interval(self : ScanResult) -> Int32 {
  let value = m_scan_result__periodic_advertising_interval.invoke_i32_0(self.0)
  value
}

///|
let m_scan_result__primary_phy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/ScanResult", b"getPrimaryPhy", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/ScanResult#getPrimaryPhy()>
pub fn ScanResult::primary_phy(self : ScanResult) -> Int32 {
  let value = m_scan_result__primary_phy.invoke_i32_0(self.0)
  value
}

///|
let m_scan_result__rssi : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/ScanResult", b"getRssi", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/ScanResult#getRssi()>
pub fn ScanResult::rssi(self : ScanResult) -> Int32 {
  let value = m_scan_result__rssi.invoke_i32_0(self.0)
  value
}

///|
let m_scan_result__scan_record : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/ScanResult", b"getScanRecord", b"()Landroid/bluetooth/le/ScanRecord;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/ScanResult#getScanRecord()>
pub fn ScanResult::scan_record(self : ScanResult) -> ScanRecord? {
  let value = m_scan_result__scan_record.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(ScanRecord::from_jobject(obj))
  }
}

///|
let m_scan_result__secondary_phy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/ScanResult", b"getSecondaryPhy", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/ScanResult#getSecondaryPhy()>
pub fn ScanResult::secondary_phy(self : ScanResult) -> Int32 {
  let value = m_scan_result__secondary_phy.invoke_i32_0(self.0)
  value
}

///|
let m_scan_result__timestamp_nanos : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/ScanResult", b"getTimestampNanos", b"()J", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/ScanResult#getTimestampNanos()>
pub fn ScanResult::timestamp_nanos(self : ScanResult) -> Int64 {
  let value = m_scan_result__timestamp_nanos.invoke_i64_0(self.0)
  value
}

///|
let m_scan_result__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/ScanResult", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/ScanResult#toString()>
pub fn ScanResult::to_string_(self : ScanResult) -> String? {
  let value = m_scan_result__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_scan_result__tx_power : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/ScanResult", b"getTxPower", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/ScanResult#getTxPower()>
pub fn ScanResult::tx_power(self : ScanResult) -> Int32 {
  let value = m_scan_result__tx_power.invoke_i32_0(self.0)
  value
}

///|
let m_scan_result__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/ScanResult", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/ScanResult#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] ScanResult::write_to_parcel(
  self : ScanResult,
  dest : T,
  flags : Int32,
) -> Unit {
  m_scan_result__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] ScanResult::cast(obj : T) -> ScanResult? {
  @JniRuntime.cast(obj.as_jobject())
}
