///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothHidDeviceAppQosSettings>
/// java: android.bluetooth.BluetoothHidDeviceAppQosSettings
pub struct BluetoothHidDeviceAppQosSettings(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for BluetoothHidDeviceAppQosSettings with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for BluetoothHidDeviceAppQosSettings with fn from_jobject(
  obj,
) {
  BluetoothHidDeviceAppQosSettings(obj)
}

///|
pub impl @JniRuntime.JavaObject for BluetoothHidDeviceAppQosSettings with fn static_class_name() {
  Some(b"android/bluetooth/BluetoothHidDeviceAppQosSettings")
}

///|
pub impl Eq for BluetoothHidDeviceAppQosSettings with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for BluetoothHidDeviceAppQosSettings with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for BluetoothHidDeviceAppQosSettings with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend BluetoothHidDeviceAppQosSettings with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend BluetoothHidDeviceAppQosSettings with Eq::{equal, not_equal}

///|
pub extend BluetoothHidDeviceAppQosSettings with Hash::{hash_combine, hash}

///|
pub extend BluetoothHidDeviceAppQosSettings with Show::{output, to_string}

///|
pub impl @debug.Debug for BluetoothHidDeviceAppQosSettings with fn to_repr(self) {
  @debug.Repr::opaque_(
    "BluetoothHidDeviceAppQosSettings",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend BluetoothHidDeviceAppQosSettings with @debug.Debug::{to_repr}

///|
pub(open) trait IsBluetoothHidDeviceAppQosSettings {
  fn as_bluetooth_hid_device_app_qos_settings(Self) -> BluetoothHidDeviceAppQosSettings
}

///|
pub impl IsBluetoothHidDeviceAppQosSettings for BluetoothHidDeviceAppQosSettings with fn as_bluetooth_hid_device_app_qos_settings(
  self,
) {
  self
}

///|
pub extend BluetoothHidDeviceAppQosSettings with IsBluetoothHidDeviceAppQosSettings::{
  as_bluetooth_hid_device_app_qos_settings,
}

///|
pub impl @AndroidOs.IsParcelable for BluetoothHidDeviceAppQosSettings with fn as_parcelable(
  self,
) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend BluetoothHidDeviceAppQosSettings with @AndroidOs.IsParcelable::{
  as_parcelable,
}

///|
pub impl @JavaLang.IsObject for BluetoothHidDeviceAppQosSettings with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend BluetoothHidDeviceAppQosSettings with @JavaLang.IsObject::{as_object}

///|
let f_bluetooth_hid_device_app_qos_settings__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/bluetooth/BluetoothHidDeviceAppQosSettings", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/bluetooth/BluetoothHidDeviceAppQosSettings;>;
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothHidDeviceAppQosSettings#CREATOR>
pub fn BluetoothHidDeviceAppQosSettings::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  match f_bluetooth_hid_device_app_qos_settings__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
pub fn BluetoothHidDeviceAppQosSettings::creator_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothHidDeviceAppQosSettings#MAX>
pub const BluetoothHidDeviceAppQosSettings_MAX : Int32 = -1

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothHidDeviceAppQosSettings#SERVICE_BEST_EFFORT>
pub const BluetoothHidDeviceAppQosSettings_SERVICE_BEST_EFFORT : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothHidDeviceAppQosSettings#SERVICE_GUARANTEED>
pub const BluetoothHidDeviceAppQosSettings_SERVICE_GUARANTEED : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothHidDeviceAppQosSettings#SERVICE_NO_TRAFFIC>
pub const BluetoothHidDeviceAppQosSettings_SERVICE_NO_TRAFFIC : Int32 = 0

///|
let m_bluetooth_hid_device_app_qos_settings__delay_variation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothHidDeviceAppQosSettings", b"getDelayVariation", b"()I",
  false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothHidDeviceAppQosSettings#getDelayVariation()>
pub fn BluetoothHidDeviceAppQosSettings::delay_variation(
  self : BluetoothHidDeviceAppQosSettings,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_bluetooth_hid_device_app_qos_settings__delay_variation.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn BluetoothHidDeviceAppQosSettings::delay_variation_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_bluetooth_hid_device_app_qos_settings__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothHidDeviceAppQosSettings", b"describeContents", b"()I",
  false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothHidDeviceAppQosSettings#describeContents()>
pub fn BluetoothHidDeviceAppQosSettings::describe_contents(
  self : BluetoothHidDeviceAppQosSettings,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_bluetooth_hid_device_app_qos_settings__describe_contents.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn BluetoothHidDeviceAppQosSettings::describe_contents_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_bluetooth_hid_device_app_qos_settings__latency : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothHidDeviceAppQosSettings", b"getLatency", b"()I", false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothHidDeviceAppQosSettings#getLatency()>
pub fn BluetoothHidDeviceAppQosSettings::latency(
  self : BluetoothHidDeviceAppQosSettings,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_bluetooth_hid_device_app_qos_settings__latency.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn BluetoothHidDeviceAppQosSettings::latency_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_bluetooth_hid_device_app_qos_settings__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothHidDeviceAppQosSettings", b"<init>", b"(IIIIII)V",
  false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothHidDeviceAppQosSettings#BluetoothHidDeviceAppQosSettings(int,%20int,%20int,%20int,%20int,%20int)>
pub fn BluetoothHidDeviceAppQosSettings::new(
  service_type : Int32,
  token_rate : Int32,
  token_bucket_size : Int32,
  peak_bandwidth : Int32,
  latency : Int32,
  delay_variation : Int32,
) -> BluetoothHidDeviceAppQosSettings raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let args = m_bluetooth_hid_device_app_qos_settings__new.borrow_args(6)
  args.set_i32(0, service_type)
  args.set_i32(1, token_rate)
  args.set_i32(2, token_bucket_size)
  args.set_i32(3, peak_bandwidth)
  args.set_i32(4, latency)
  args.set_i32(5, delay_variation)
  let made = m_bluetooth_hid_device_app_qos_settings__new.invoke_new(args)
  m_bluetooth_hid_device_app_qos_settings__new.release_args()
  match made {
    Some(obj) => BluetoothHidDeviceAppQosSettings::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      BluetoothHidDeviceAppQosSettings::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn BluetoothHidDeviceAppQosSettings::new_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_bluetooth_hid_device_app_qos_settings__peak_bandwidth : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothHidDeviceAppQosSettings", b"getPeakBandwidth", b"()I",
  false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothHidDeviceAppQosSettings#getPeakBandwidth()>
pub fn BluetoothHidDeviceAppQosSettings::peak_bandwidth(
  self : BluetoothHidDeviceAppQosSettings,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_bluetooth_hid_device_app_qos_settings__peak_bandwidth.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn BluetoothHidDeviceAppQosSettings::peak_bandwidth_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_bluetooth_hid_device_app_qos_settings__service_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothHidDeviceAppQosSettings", b"getServiceType", b"()I",
  false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothHidDeviceAppQosSettings#getServiceType()>
pub fn BluetoothHidDeviceAppQosSettings::service_type(
  self : BluetoothHidDeviceAppQosSettings,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_bluetooth_hid_device_app_qos_settings__service_type.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn BluetoothHidDeviceAppQosSettings::service_type_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_bluetooth_hid_device_app_qos_settings__token_bucket_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothHidDeviceAppQosSettings", b"getTokenBucketSize", b"()I",
  false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothHidDeviceAppQosSettings#getTokenBucketSize()>
pub fn BluetoothHidDeviceAppQosSettings::token_bucket_size(
  self : BluetoothHidDeviceAppQosSettings,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_bluetooth_hid_device_app_qos_settings__token_bucket_size.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn BluetoothHidDeviceAppQosSettings::token_bucket_size_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_bluetooth_hid_device_app_qos_settings__token_rate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothHidDeviceAppQosSettings", b"getTokenRate", b"()I",
  false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothHidDeviceAppQosSettings#getTokenRate()>
pub fn BluetoothHidDeviceAppQosSettings::token_rate(
  self : BluetoothHidDeviceAppQosSettings,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_bluetooth_hid_device_app_qos_settings__token_rate.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn BluetoothHidDeviceAppQosSettings::token_rate_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_bluetooth_hid_device_app_qos_settings__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothHidDeviceAppQosSettings", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothHidDeviceAppQosSettings#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] BluetoothHidDeviceAppQosSettings::write_to_parcel(
  self : BluetoothHidDeviceAppQosSettings,
  out : T,
  flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  m_bluetooth_hid_device_app_qos_settings__write_to_parcel.invoke_void_obj_i32(
    self.0,
    out.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn BluetoothHidDeviceAppQosSettings::write_to_parcel_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
pub fn[T : @JniRuntime.JavaObject] BluetoothHidDeviceAppQosSettings::cast(
  obj : T,
) -> BluetoothHidDeviceAppQosSettings? {
  @JniRuntime.cast(obj.as_jobject())
}
