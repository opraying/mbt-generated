///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/AdvertiseSettings>
/// java: android.bluetooth.le.AdvertiseSettings
pub struct AdvertiseSettings(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AdvertiseSettings with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AdvertiseSettings with fn from_jobject(obj) {
  AdvertiseSettings(obj)
}

///|
pub impl @JniRuntime.JavaObject for AdvertiseSettings with fn static_class_name() {
  Some(b"android/bluetooth/le/AdvertiseSettings")
}

///|
pub impl Eq for AdvertiseSettings with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AdvertiseSettings with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AdvertiseSettings with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AdvertiseSettings with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AdvertiseSettings with Eq::{equal, not_equal}

///|
pub extend AdvertiseSettings with Hash::{hash_combine, hash}

///|
pub extend AdvertiseSettings with Show::{output, to_string}

///|
pub impl @debug.Debug for AdvertiseSettings with fn to_repr(self) {
  @debug.Repr::opaque_(
    "AdvertiseSettings",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AdvertiseSettings with @debug.Debug::{to_repr}

///|
pub(open) trait IsAdvertiseSettings {
  fn as_advertise_settings(Self) -> AdvertiseSettings
}

///|
pub impl IsAdvertiseSettings for AdvertiseSettings with fn as_advertise_settings(
  self,
) {
  self
}

///|
pub extend AdvertiseSettings with IsAdvertiseSettings::{as_advertise_settings}

///|
pub impl @AndroidOs.IsParcelable for AdvertiseSettings with fn as_parcelable(
  self,
) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend AdvertiseSettings with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for AdvertiseSettings with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AdvertiseSettings with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/AdvertiseSettings#ADVERTISE_MODE_BALANCED>
pub const AdvertiseSettings_ADVERTISE_MODE_BALANCED : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/AdvertiseSettings#ADVERTISE_MODE_LOW_LATENCY>
pub const AdvertiseSettings_ADVERTISE_MODE_LOW_LATENCY : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/AdvertiseSettings#ADVERTISE_MODE_LOW_POWER>
pub const AdvertiseSettings_ADVERTISE_MODE_LOW_POWER : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/AdvertiseSettings#ADVERTISE_TX_POWER_HIGH>
pub const AdvertiseSettings_ADVERTISE_TX_POWER_HIGH : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/AdvertiseSettings#ADVERTISE_TX_POWER_LOW>
pub const AdvertiseSettings_ADVERTISE_TX_POWER_LOW : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/AdvertiseSettings#ADVERTISE_TX_POWER_MEDIUM>
pub const AdvertiseSettings_ADVERTISE_TX_POWER_MEDIUM : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/AdvertiseSettings#ADVERTISE_TX_POWER_ULTRA_LOW>
pub const AdvertiseSettings_ADVERTISE_TX_POWER_ULTRA_LOW : Int32 = 0

///|
let f_advertise_settings__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/bluetooth/le/AdvertiseSettings", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/bluetooth/le/AdvertiseSettings;>;
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/AdvertiseSettings#CREATOR>
pub fn AdvertiseSettings::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] {
  match f_advertise_settings__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
let m_advertise_settings__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/AdvertiseSettings", b"describeContents", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/AdvertiseSettings#describeContents()>
pub fn AdvertiseSettings::describe_contents(self : AdvertiseSettings) -> Int32 {
  let value = m_advertise_settings__describe_contents.invoke_i32_0(self.0)
  value
}

///|
let m_advertise_settings__is_connectable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/AdvertiseSettings", b"isConnectable", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/AdvertiseSettings#isConnectable()>
pub fn AdvertiseSettings::is_connectable(self : AdvertiseSettings) -> Bool {
  let value = m_advertise_settings__is_connectable.invoke_bool_0(self.0)
  value
}

///|
let m_advertise_settings__is_discoverable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/AdvertiseSettings", b"isDiscoverable", b"()Z", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/AdvertiseSettings#isDiscoverable()>
pub fn AdvertiseSettings::is_discoverable(
  self : AdvertiseSettings,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_advertise_settings__is_discoverable.invoke_bool_0(self.0)
  value
}

///|
pub fn AdvertiseSettings::is_discoverable_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_advertise_settings__mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/AdvertiseSettings", b"getMode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/AdvertiseSettings#getMode()>
pub fn AdvertiseSettings::mode(self : AdvertiseSettings) -> Int32 {
  let value = m_advertise_settings__mode.invoke_i32_0(self.0)
  value
}

///|
let m_advertise_settings__timeout : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/AdvertiseSettings", b"getTimeout", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/AdvertiseSettings#getTimeout()>
pub fn AdvertiseSettings::timeout(self : AdvertiseSettings) -> Int32 {
  let value = m_advertise_settings__timeout.invoke_i32_0(self.0)
  value
}

///|
let m_advertise_settings__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/AdvertiseSettings", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/AdvertiseSettings#toString()>
pub fn AdvertiseSettings::to_string_(self : AdvertiseSettings) -> String? {
  let value = m_advertise_settings__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_advertise_settings__tx_power_level : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/AdvertiseSettings", b"getTxPowerLevel", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/AdvertiseSettings#getTxPowerLevel()>
pub fn AdvertiseSettings::tx_power_level(self : AdvertiseSettings) -> Int32 {
  let value = m_advertise_settings__tx_power_level.invoke_i32_0(self.0)
  value
}

///|
let m_advertise_settings__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/AdvertiseSettings", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/AdvertiseSettings#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] AdvertiseSettings::write_to_parcel(
  self : AdvertiseSettings,
  dest : T,
  flags : Int32,
) -> Unit {
  m_advertise_settings__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] AdvertiseSettings::cast(
  obj : T,
) -> AdvertiseSettings? {
  @JniRuntime.cast(obj.as_jobject())
}
