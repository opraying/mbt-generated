///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/ScanSettings>
/// java: android.bluetooth.le.ScanSettings
pub struct ScanSettings(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ScanSettings with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ScanSettings with fn from_jobject(obj) {
  ScanSettings(obj)
}

///|
pub impl @JniRuntime.JavaObject for ScanSettings with fn static_class_name() {
  Some(b"android/bluetooth/le/ScanSettings")
}

///|
pub impl Eq for ScanSettings with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ScanSettings with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ScanSettings with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ScanSettings with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ScanSettings with Eq::{equal, not_equal}

///|
pub extend ScanSettings with Hash::{hash_combine, hash}

///|
pub extend ScanSettings with Show::{output, to_string}

///|
pub impl @debug.Debug for ScanSettings with fn to_repr(self) {
  @debug.Repr::opaque_("ScanSettings", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend ScanSettings with @debug.Debug::{to_repr}

///|
pub(open) trait IsScanSettings {
  fn as_scan_settings(Self) -> ScanSettings
}

///|
pub impl IsScanSettings for ScanSettings with fn as_scan_settings(self) {
  self
}

///|
pub extend ScanSettings with IsScanSettings::{as_scan_settings}

///|
pub impl @AndroidOs.IsParcelable for ScanSettings with fn as_parcelable(self) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend ScanSettings with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for ScanSettings with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ScanSettings with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/ScanSettings#AUTO_BATCH_MIN_REPORT_DELAY_MILLIS>
pub const ScanSettings_AUTO_BATCH_MIN_REPORT_DELAY_MILLIS : Int64 = 600000L

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/ScanSettings#CALLBACK_TYPE_ALL_MATCHES>
pub const ScanSettings_CALLBACK_TYPE_ALL_MATCHES : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/ScanSettings#CALLBACK_TYPE_ALL_MATCHES_AUTO_BATCH>
pub const ScanSettings_CALLBACK_TYPE_ALL_MATCHES_AUTO_BATCH : Int32 = 8

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/ScanSettings#CALLBACK_TYPE_FIRST_MATCH>
pub const ScanSettings_CALLBACK_TYPE_FIRST_MATCH : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/ScanSettings#CALLBACK_TYPE_MATCH_LOST>
pub const ScanSettings_CALLBACK_TYPE_MATCH_LOST : Int32 = 4

///|
let f_scan_settings__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/bluetooth/le/ScanSettings", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/bluetooth/le/ScanSettings;>;
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/ScanSettings#CREATOR>
pub fn ScanSettings::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] {
  match f_scan_settings__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/ScanSettings#MATCH_MODE_AGGRESSIVE>
pub const ScanSettings_MATCH_MODE_AGGRESSIVE : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/ScanSettings#MATCH_MODE_STICKY>
pub const ScanSettings_MATCH_MODE_STICKY : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/ScanSettings#MATCH_NUM_FEW_ADVERTISEMENT>
pub const ScanSettings_MATCH_NUM_FEW_ADVERTISEMENT : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/ScanSettings#MATCH_NUM_MAX_ADVERTISEMENT>
pub const ScanSettings_MATCH_NUM_MAX_ADVERTISEMENT : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/ScanSettings#MATCH_NUM_ONE_ADVERTISEMENT>
pub const ScanSettings_MATCH_NUM_ONE_ADVERTISEMENT : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/ScanSettings#PHY_LE_ALL_SUPPORTED>
pub const ScanSettings_PHY_LE_ALL_SUPPORTED : Int32 = 255

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/ScanSettings#SCAN_MODE_BALANCED>
pub const ScanSettings_SCAN_MODE_BALANCED : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/ScanSettings#SCAN_MODE_LOW_LATENCY>
pub const ScanSettings_SCAN_MODE_LOW_LATENCY : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/ScanSettings#SCAN_MODE_LOW_POWER>
pub const ScanSettings_SCAN_MODE_LOW_POWER : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/ScanSettings#SCAN_MODE_OPPORTUNISTIC>
pub const ScanSettings_SCAN_MODE_OPPORTUNISTIC : Int32 = -1

///|
let m_scan_settings__callback_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/ScanSettings", b"getCallbackType", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/ScanSettings#getCallbackType()>
pub fn ScanSettings::callback_type(self : ScanSettings) -> Int32 {
  let value = m_scan_settings__callback_type.invoke_i32_0(self.0)
  value
}

///|
let m_scan_settings__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/ScanSettings", b"describeContents", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/ScanSettings#describeContents()>
pub fn ScanSettings::describe_contents(self : ScanSettings) -> Int32 {
  let value = m_scan_settings__describe_contents.invoke_i32_0(self.0)
  value
}

///|
let m_scan_settings__legacy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/ScanSettings", b"getLegacy", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/ScanSettings#getLegacy()>
pub fn ScanSettings::legacy(self : ScanSettings) -> Bool {
  let value = m_scan_settings__legacy.invoke_bool_0(self.0)
  value
}

///|
let m_scan_settings__phy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/ScanSettings", b"getPhy", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/ScanSettings#getPhy()>
pub fn ScanSettings::phy(self : ScanSettings) -> Int32 {
  let value = m_scan_settings__phy.invoke_i32_0(self.0)
  value
}

///|
let m_scan_settings__report_delay_millis : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/ScanSettings", b"getReportDelayMillis", b"()J", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/ScanSettings#getReportDelayMillis()>
pub fn ScanSettings::report_delay_millis(self : ScanSettings) -> Int64 {
  let value = m_scan_settings__report_delay_millis.invoke_i64_0(self.0)
  value
}

///|
let m_scan_settings__scan_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/ScanSettings", b"getScanMode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/ScanSettings#getScanMode()>
pub fn ScanSettings::scan_mode(self : ScanSettings) -> Int32 {
  let value = m_scan_settings__scan_mode.invoke_i32_0(self.0)
  value
}

///|
let m_scan_settings__scan_result_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/ScanSettings", b"getScanResultType", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/ScanSettings#getScanResultType()>
pub fn ScanSettings::scan_result_type(self : ScanSettings) -> Int32 {
  let value = m_scan_settings__scan_result_type.invoke_i32_0(self.0)
  value
}

///|
let m_scan_settings__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/ScanSettings", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/ScanSettings#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] ScanSettings::write_to_parcel(
  self : ScanSettings,
  dest : T,
  flags : Int32,
) -> Unit {
  m_scan_settings__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] ScanSettings::cast(obj : T) -> ScanSettings? {
  @JniRuntime.cast(obj.as_jobject())
}
