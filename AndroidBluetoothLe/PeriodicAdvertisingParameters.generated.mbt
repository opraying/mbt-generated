/// Docs: <https://developer.android.com/reference/android/bluetooth/le/PeriodicAdvertisingParameters>
/// java: android.bluetooth.le.PeriodicAdvertisingParameters
pub struct PeriodicAdvertisingParameters(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for PeriodicAdvertisingParameters with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for PeriodicAdvertisingParameters with from_jobject(obj) {
  PeriodicAdvertisingParameters(obj)
}

pub impl @JniRuntime.JavaObject for PeriodicAdvertisingParameters with static_class_name() {
  Some(b"android/bluetooth/le/PeriodicAdvertisingParameters")
}

pub impl Eq for PeriodicAdvertisingParameters with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for PeriodicAdvertisingParameters with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for PeriodicAdvertisingParameters with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend PeriodicAdvertisingParameters with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend PeriodicAdvertisingParameters with Eq::{equal, not_equal}

pub extend PeriodicAdvertisingParameters with Hash::{hash_combine, hash}

pub extend PeriodicAdvertisingParameters with Show::{output, to_string}

pub impl @debug.Debug for PeriodicAdvertisingParameters with to_repr(self) {
  @debug.Repr::opaque_("PeriodicAdvertisingParameters", @debug.Repr::literal(self.0.to_string()))
}

pub extend PeriodicAdvertisingParameters with @debug.Debug::{to_repr}

pub(open) trait IsPeriodicAdvertisingParameters {
  as_periodic_advertising_parameters(Self) -> PeriodicAdvertisingParameters
}

pub impl IsPeriodicAdvertisingParameters for PeriodicAdvertisingParameters with as_periodic_advertising_parameters(self) {
  self
}

pub extend PeriodicAdvertisingParameters with IsPeriodicAdvertisingParameters::{as_periodic_advertising_parameters}

pub impl @AndroidOs.IsParcelable for PeriodicAdvertisingParameters with as_parcelable(self) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

pub extend PeriodicAdvertisingParameters with @AndroidOs.IsParcelable::{as_parcelable}

pub impl @JavaLang.IsObject for PeriodicAdvertisingParameters with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend PeriodicAdvertisingParameters with @JavaLang.IsObject::{as_object}

let f_periodic_advertising_parameters__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(b"android/bluetooth/le/PeriodicAdvertisingParameters", b"CREATOR", b"Landroid/os/Parcelable$Creator;", true)
/// signature: Landroid/os/Parcelable$Creator<Landroid/bluetooth/le/PeriodicAdvertisingParameters;>;
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/PeriodicAdvertisingParameters#CREATOR>
pub fn PeriodicAdvertisingParameters::get_creator() -> @AndroidOs.Parcelable_Creator[@JniRuntime.JObject]? {
  match f_periodic_advertising_parameters__creator.get_static_obj() {
    None => None
    Some(obj) => Some(@AndroidOs.Parcelable_Creator::from_jobject(obj))
  }
}

let m_periodic_advertising_parameters__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/bluetooth/le/PeriodicAdvertisingParameters", b"describeContents", b"()I", false)
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/PeriodicAdvertisingParameters#describeContents()>
pub fn PeriodicAdvertisingParameters::describe_contents(self : PeriodicAdvertisingParameters) -> Int {
  let value = m_periodic_advertising_parameters__describe_contents.invoke_i32_0(self.0)
  value
}

let m_periodic_advertising_parameters__include_tx_power : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/bluetooth/le/PeriodicAdvertisingParameters", b"getIncludeTxPower", b"()Z", false)
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/PeriodicAdvertisingParameters#getIncludeTxPower()>
pub fn PeriodicAdvertisingParameters::include_tx_power(self : PeriodicAdvertisingParameters) -> Bool {
  let value = m_periodic_advertising_parameters__include_tx_power.invoke_bool_0(self.0)
  value
}

let m_periodic_advertising_parameters__interval : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/bluetooth/le/PeriodicAdvertisingParameters", b"getInterval", b"()I", false)
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/PeriodicAdvertisingParameters#getInterval()>
pub fn PeriodicAdvertisingParameters::interval(self : PeriodicAdvertisingParameters) -> Int {
  let value = m_periodic_advertising_parameters__interval.invoke_i32_0(self.0)
  value
}

let m_periodic_advertising_parameters__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/bluetooth/le/PeriodicAdvertisingParameters", b"writeToParcel", b"(Landroid/os/Parcel;I)V", false)
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/PeriodicAdvertisingParameters#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] PeriodicAdvertisingParameters::write_to_parcel(self : PeriodicAdvertisingParameters, dest : T, flags : Int) -> Unit {
  m_periodic_advertising_parameters__write_to_parcel.invoke_void_obj_i32(self.0, dest.as_parcel().as_jobject(), flags)
}

pub fn[T : @JniRuntime.JavaObject] PeriodicAdvertisingParameters::cast(obj : T) -> PeriodicAdvertisingParameters? {
  @JniRuntime.cast(obj.as_jobject())
}

