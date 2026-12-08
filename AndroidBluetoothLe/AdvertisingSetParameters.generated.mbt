///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/AdvertisingSetParameters>
/// java: android.bluetooth.le.AdvertisingSetParameters
pub struct AdvertisingSetParameters(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AdvertisingSetParameters with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AdvertisingSetParameters with fn from_jobject(
  obj,
) {
  AdvertisingSetParameters(obj)
}

///|
pub impl @JniRuntime.JavaObject for AdvertisingSetParameters with fn static_class_name() {
  Some(b"android/bluetooth/le/AdvertisingSetParameters")
}

///|
pub impl Eq for AdvertisingSetParameters with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AdvertisingSetParameters with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AdvertisingSetParameters with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AdvertisingSetParameters with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AdvertisingSetParameters with Eq::{equal, not_equal}

///|
pub extend AdvertisingSetParameters with Hash::{hash_combine, hash}

///|
pub extend AdvertisingSetParameters with Show::{output, to_string}

///|
pub impl @debug.Debug for AdvertisingSetParameters with fn to_repr(self) {
  @debug.Repr::opaque_(
    "AdvertisingSetParameters",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AdvertisingSetParameters with @debug.Debug::{to_repr}

///|
pub(open) trait IsAdvertisingSetParameters {
  fn as_advertising_set_parameters(Self) -> AdvertisingSetParameters
}

///|
pub impl IsAdvertisingSetParameters for AdvertisingSetParameters with fn as_advertising_set_parameters(
  self,
) {
  self
}

///|
pub extend AdvertisingSetParameters with IsAdvertisingSetParameters::{
  as_advertising_set_parameters,
}

///|
pub impl @AndroidOs.IsParcelable for AdvertisingSetParameters with fn as_parcelable(
  self,
) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend AdvertisingSetParameters with @AndroidOs.IsParcelable::{
  as_parcelable,
}

///|
pub impl @JavaLang.IsObject for AdvertisingSetParameters with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AdvertisingSetParameters with @JavaLang.IsObject::{as_object}

///|
let f_advertising_set_parameters__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/bluetooth/le/AdvertisingSetParameters", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/bluetooth/le/AdvertisingSetParameters;>;
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/AdvertisingSetParameters#CREATOR>
pub fn AdvertisingSetParameters::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] {
  match f_advertising_set_parameters__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/AdvertisingSetParameters#INTERVAL_HIGH>
pub const AdvertisingSetParameters_INTERVAL_HIGH : Int32 = 1600

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/AdvertisingSetParameters#INTERVAL_LOW>
pub const AdvertisingSetParameters_INTERVAL_LOW : Int32 = 160

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/AdvertisingSetParameters#INTERVAL_MAX>
pub const AdvertisingSetParameters_INTERVAL_MAX : Int32 = 16777215

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/AdvertisingSetParameters#INTERVAL_MEDIUM>
pub const AdvertisingSetParameters_INTERVAL_MEDIUM : Int32 = 400

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/AdvertisingSetParameters#INTERVAL_MIN>
pub const AdvertisingSetParameters_INTERVAL_MIN : Int32 = 160

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/AdvertisingSetParameters#TX_POWER_HIGH>
pub const AdvertisingSetParameters_TX_POWER_HIGH : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/AdvertisingSetParameters#TX_POWER_LOW>
pub const AdvertisingSetParameters_TX_POWER_LOW : Int32 = -15

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/AdvertisingSetParameters#TX_POWER_MAX>
pub const AdvertisingSetParameters_TX_POWER_MAX : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/AdvertisingSetParameters#TX_POWER_MEDIUM>
pub const AdvertisingSetParameters_TX_POWER_MEDIUM : Int32 = -7

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/AdvertisingSetParameters#TX_POWER_MIN>
pub const AdvertisingSetParameters_TX_POWER_MIN : Int32 = -127

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/AdvertisingSetParameters#TX_POWER_ULTRA_LOW>
pub const AdvertisingSetParameters_TX_POWER_ULTRA_LOW : Int32 = -21

///|
let m_advertising_set_parameters__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/AdvertisingSetParameters", b"describeContents", b"()I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/AdvertisingSetParameters#describeContents()>
pub fn AdvertisingSetParameters::describe_contents(
  self : AdvertisingSetParameters,
) -> Int32 {
  let value = m_advertising_set_parameters__describe_contents.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_advertising_set_parameters__include_tx_power : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/AdvertisingSetParameters", b"includeTxPower", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/AdvertisingSetParameters#includeTxPower()>
pub fn AdvertisingSetParameters::include_tx_power(
  self : AdvertisingSetParameters,
) -> Bool {
  let value = m_advertising_set_parameters__include_tx_power.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_advertising_set_parameters__interval : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/AdvertisingSetParameters", b"getInterval", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/AdvertisingSetParameters#getInterval()>
pub fn AdvertisingSetParameters::interval(
  self : AdvertisingSetParameters,
) -> Int32 {
  let value = m_advertising_set_parameters__interval.invoke_i32_0(self.0)
  value
}

///|
let m_advertising_set_parameters__is_anonymous : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/AdvertisingSetParameters", b"isAnonymous", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/AdvertisingSetParameters#isAnonymous()>
pub fn AdvertisingSetParameters::is_anonymous(
  self : AdvertisingSetParameters,
) -> Bool {
  let value = m_advertising_set_parameters__is_anonymous.invoke_bool_0(self.0)
  value
}

///|
let m_advertising_set_parameters__is_connectable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/AdvertisingSetParameters", b"isConnectable", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/AdvertisingSetParameters#isConnectable()>
pub fn AdvertisingSetParameters::is_connectable(
  self : AdvertisingSetParameters,
) -> Bool {
  let value = m_advertising_set_parameters__is_connectable.invoke_bool_0(self.0)
  value
}

///|
let m_advertising_set_parameters__is_discoverable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/AdvertisingSetParameters", b"isDiscoverable", b"()Z", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/AdvertisingSetParameters#isDiscoverable()>
pub fn AdvertisingSetParameters::is_discoverable(
  self : AdvertisingSetParameters,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_advertising_set_parameters__is_discoverable.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn AdvertisingSetParameters::is_discoverable_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_advertising_set_parameters__is_legacy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/AdvertisingSetParameters", b"isLegacy", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/AdvertisingSetParameters#isLegacy()>
pub fn AdvertisingSetParameters::is_legacy(
  self : AdvertisingSetParameters,
) -> Bool {
  let value = m_advertising_set_parameters__is_legacy.invoke_bool_0(self.0)
  value
}

///|
let m_advertising_set_parameters__is_scannable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/AdvertisingSetParameters", b"isScannable", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/AdvertisingSetParameters#isScannable()>
pub fn AdvertisingSetParameters::is_scannable(
  self : AdvertisingSetParameters,
) -> Bool {
  let value = m_advertising_set_parameters__is_scannable.invoke_bool_0(self.0)
  value
}

///|
let m_advertising_set_parameters__primary_phy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/AdvertisingSetParameters", b"getPrimaryPhy", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/AdvertisingSetParameters#getPrimaryPhy()>
pub fn AdvertisingSetParameters::primary_phy(
  self : AdvertisingSetParameters,
) -> Int32 {
  let value = m_advertising_set_parameters__primary_phy.invoke_i32_0(self.0)
  value
}

///|
let m_advertising_set_parameters__secondary_phy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/AdvertisingSetParameters", b"getSecondaryPhy", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/AdvertisingSetParameters#getSecondaryPhy()>
pub fn AdvertisingSetParameters::secondary_phy(
  self : AdvertisingSetParameters,
) -> Int32 {
  let value = m_advertising_set_parameters__secondary_phy.invoke_i32_0(self.0)
  value
}

///|
let m_advertising_set_parameters__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/AdvertisingSetParameters", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/AdvertisingSetParameters#toString()>
pub fn AdvertisingSetParameters::to_string_(
  self : AdvertisingSetParameters,
) -> String? {
  let value = m_advertising_set_parameters__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_advertising_set_parameters__tx_power_level : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/AdvertisingSetParameters", b"getTxPowerLevel", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/AdvertisingSetParameters#getTxPowerLevel()>
pub fn AdvertisingSetParameters::tx_power_level(
  self : AdvertisingSetParameters,
) -> Int32 {
  let value = m_advertising_set_parameters__tx_power_level.invoke_i32_0(self.0)
  value
}

///|
let m_advertising_set_parameters__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/AdvertisingSetParameters", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/AdvertisingSetParameters#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] AdvertisingSetParameters::write_to_parcel(
  self : AdvertisingSetParameters,
  dest : T,
  flags : Int32,
) -> Unit {
  m_advertising_set_parameters__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] AdvertisingSetParameters::cast(
  obj : T,
) -> AdvertisingSetParameters? {
  @JniRuntime.cast(obj.as_jobject())
}
