///|
/// Docs: <https://developer.android.com/reference/android/location/Criteria>
/// java: android.location.Criteria
pub struct Criteria(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Criteria with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Criteria with fn from_jobject(obj) {
  Criteria(obj)
}

///|
pub impl @JniRuntime.JavaObject for Criteria with fn static_class_name() {
  Some(b"android/location/Criteria")
}

///|
pub impl Eq for Criteria with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Criteria with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Criteria with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Criteria with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Criteria with Eq::{equal, not_equal}

///|
pub extend Criteria with Hash::{hash_combine, hash}

///|
pub extend Criteria with Show::{output, to_string}

///|
pub impl @debug.Debug for Criteria with fn to_repr(self) {
  @debug.Repr::opaque_("Criteria", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Criteria with @debug.Debug::{to_repr}

///|
pub(open) trait IsCriteria {
  fn as_criteria(Self) -> Criteria
}

///|
pub impl IsCriteria for Criteria with fn as_criteria(self) {
  self
}

///|
pub extend Criteria with IsCriteria::{as_criteria}

///|
pub impl @AndroidOs.IsParcelable for Criteria with fn as_parcelable(self) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend Criteria with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for Criteria with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Criteria with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/location/Criteria#ACCURACY_COARSE>
pub const Criteria_ACCURACY_COARSE : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/location/Criteria#ACCURACY_FINE>
pub const Criteria_ACCURACY_FINE : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/location/Criteria#ACCURACY_HIGH>
pub const Criteria_ACCURACY_HIGH : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/location/Criteria#ACCURACY_LOW>
pub const Criteria_ACCURACY_LOW : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/location/Criteria#ACCURACY_MEDIUM>
pub const Criteria_ACCURACY_MEDIUM : Int32 = 2

///|
let f_criteria__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/location/Criteria", b"CREATOR", b"Landroid/os/Parcelable$Creator;", true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/location/Criteria;>;
/// Docs: <https://developer.android.com/reference/android/location/Criteria#CREATOR>
pub fn Criteria::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] {
  match f_criteria__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
/// Docs: <https://developer.android.com/reference/android/location/Criteria#NO_REQUIREMENT>
pub const Criteria_NO_REQUIREMENT : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/location/Criteria#POWER_HIGH>
pub const Criteria_POWER_HIGH : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/location/Criteria#POWER_LOW>
pub const Criteria_POWER_LOW : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/location/Criteria#POWER_MEDIUM>
pub const Criteria_POWER_MEDIUM : Int32 = 2

///|
let m_criteria__accuracy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/Criteria", b"getAccuracy", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/Criteria#getAccuracy()>
pub fn Criteria::accuracy(self : Criteria) -> Int32 {
  let value = m_criteria__accuracy.invoke_i32_0(self.0)
  value
}

///|
let m_criteria__bearing_accuracy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/Criteria", b"getBearingAccuracy", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/Criteria#getBearingAccuracy()>
pub fn Criteria::bearing_accuracy(self : Criteria) -> Int32 {
  let value = m_criteria__bearing_accuracy.invoke_i32_0(self.0)
  value
}

///|
let m_criteria__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/Criteria", b"describeContents", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/Criteria#describeContents()>
pub fn Criteria::describe_contents(self : Criteria) -> Int32 {
  let value = m_criteria__describe_contents.invoke_i32_0(self.0)
  value
}

///|
let m_criteria__horizontal_accuracy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/Criteria", b"getHorizontalAccuracy", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/Criteria#getHorizontalAccuracy()>
pub fn Criteria::horizontal_accuracy(self : Criteria) -> Int32 {
  let value = m_criteria__horizontal_accuracy.invoke_i32_0(self.0)
  value
}

///|
let m_criteria__is_altitude_required : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/Criteria", b"isAltitudeRequired", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/Criteria#isAltitudeRequired()>
pub fn Criteria::is_altitude_required(self : Criteria) -> Bool {
  let value = m_criteria__is_altitude_required.invoke_bool_0(self.0)
  value
}

///|
let m_criteria__is_bearing_required : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/Criteria", b"isBearingRequired", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/Criteria#isBearingRequired()>
pub fn Criteria::is_bearing_required(self : Criteria) -> Bool {
  let value = m_criteria__is_bearing_required.invoke_bool_0(self.0)
  value
}

///|
let m_criteria__is_cost_allowed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/Criteria", b"isCostAllowed", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/Criteria#isCostAllowed()>
pub fn Criteria::is_cost_allowed(self : Criteria) -> Bool {
  let value = m_criteria__is_cost_allowed.invoke_bool_0(self.0)
  value
}

///|
let m_criteria__is_speed_required : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/Criteria", b"isSpeedRequired", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/Criteria#isSpeedRequired()>
pub fn Criteria::is_speed_required(self : Criteria) -> Bool {
  let value = m_criteria__is_speed_required.invoke_bool_0(self.0)
  value
}

///|
let m_criteria__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/Criteria", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/Criteria#Criteria()>
pub fn Criteria::new() -> Criteria {
  let made = m_criteria__new.invoke_new_0()
  match made {
    Some(obj) => Criteria::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Criteria::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_criteria__new_criteria : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/Criteria", b"<init>", b"(Landroid/location/Criteria;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/Criteria#Criteria(android.location.Criteria)>
pub fn[T : IsCriteria] Criteria::new_criteria(criteria : T) -> Criteria {
  let made = m_criteria__new_criteria.invoke_new_obj(
    criteria.as_criteria().as_jobject(),
  )
  match made {
    Some(obj) => Criteria::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Criteria::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_criteria__power_requirement : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/Criteria", b"getPowerRequirement", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/Criteria#getPowerRequirement()>
pub fn Criteria::power_requirement(self : Criteria) -> Int32 {
  let value = m_criteria__power_requirement.invoke_i32_0(self.0)
  value
}

///|
let m_criteria__set_accuracy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/Criteria", b"setAccuracy", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/Criteria#setAccuracy(int)>
pub fn Criteria::set_accuracy(self : Criteria, accuracy : Int32) -> Unit {
  m_criteria__set_accuracy.invoke_void_i32(self.0, accuracy)
}

///|
let m_criteria__set_altitude_required : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/Criteria", b"setAltitudeRequired", b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/Criteria#setAltitudeRequired(boolean)>
pub fn Criteria::set_altitude_required(
  self : Criteria,
  altitude_required : Bool,
) -> Unit {
  m_criteria__set_altitude_required.invoke_void_bool(self.0, altitude_required)
}

///|
let m_criteria__set_bearing_accuracy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/Criteria", b"setBearingAccuracy", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/Criteria#setBearingAccuracy(int)>
pub fn Criteria::set_bearing_accuracy(
  self : Criteria,
  accuracy : Int32,
) -> Unit {
  m_criteria__set_bearing_accuracy.invoke_void_i32(self.0, accuracy)
}

///|
let m_criteria__set_bearing_required : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/Criteria", b"setBearingRequired", b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/Criteria#setBearingRequired(boolean)>
pub fn Criteria::set_bearing_required(
  self : Criteria,
  bearing_required : Bool,
) -> Unit {
  m_criteria__set_bearing_required.invoke_void_bool(self.0, bearing_required)
}

///|
let m_criteria__set_cost_allowed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/Criteria", b"setCostAllowed", b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/Criteria#setCostAllowed(boolean)>
pub fn Criteria::set_cost_allowed(self : Criteria, cost_allowed : Bool) -> Unit {
  m_criteria__set_cost_allowed.invoke_void_bool(self.0, cost_allowed)
}

///|
let m_criteria__set_horizontal_accuracy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/Criteria", b"setHorizontalAccuracy", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/Criteria#setHorizontalAccuracy(int)>
pub fn Criteria::set_horizontal_accuracy(
  self : Criteria,
  accuracy : Int32,
) -> Unit {
  m_criteria__set_horizontal_accuracy.invoke_void_i32(self.0, accuracy)
}

///|
let m_criteria__set_power_requirement : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/Criteria", b"setPowerRequirement", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/Criteria#setPowerRequirement(int)>
pub fn Criteria::set_power_requirement(
  self : Criteria,
  power_requirement : Int32,
) -> Unit {
  m_criteria__set_power_requirement.invoke_void_i32(self.0, power_requirement)
}

///|
let m_criteria__set_speed_accuracy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/Criteria", b"setSpeedAccuracy", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/Criteria#setSpeedAccuracy(int)>
pub fn Criteria::set_speed_accuracy(self : Criteria, accuracy : Int32) -> Unit {
  m_criteria__set_speed_accuracy.invoke_void_i32(self.0, accuracy)
}

///|
let m_criteria__set_speed_required : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/Criteria", b"setSpeedRequired", b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/Criteria#setSpeedRequired(boolean)>
pub fn Criteria::set_speed_required(
  self : Criteria,
  speed_required : Bool,
) -> Unit {
  m_criteria__set_speed_required.invoke_void_bool(self.0, speed_required)
}

///|
let m_criteria__set_vertical_accuracy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/Criteria", b"setVerticalAccuracy", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/Criteria#setVerticalAccuracy(int)>
pub fn Criteria::set_vertical_accuracy(
  self : Criteria,
  accuracy : Int32,
) -> Unit {
  m_criteria__set_vertical_accuracy.invoke_void_i32(self.0, accuracy)
}

///|
let m_criteria__speed_accuracy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/Criteria", b"getSpeedAccuracy", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/Criteria#getSpeedAccuracy()>
pub fn Criteria::speed_accuracy(self : Criteria) -> Int32 {
  let value = m_criteria__speed_accuracy.invoke_i32_0(self.0)
  value
}

///|
let m_criteria__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/Criteria", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/Criteria#toString()>
pub fn Criteria::to_string_(self : Criteria) -> String? {
  let value = m_criteria__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_criteria__vertical_accuracy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/Criteria", b"getVerticalAccuracy", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/Criteria#getVerticalAccuracy()>
pub fn Criteria::vertical_accuracy(self : Criteria) -> Int32 {
  let value = m_criteria__vertical_accuracy.invoke_i32_0(self.0)
  value
}

///|
let m_criteria__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/Criteria", b"writeToParcel", b"(Landroid/os/Parcel;I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/Criteria#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] Criteria::write_to_parcel(
  self : Criteria,
  parcel : T,
  flags : Int32,
) -> Unit {
  m_criteria__write_to_parcel.invoke_void_obj_i32(
    self.0,
    parcel.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] Criteria::cast(obj : T) -> Criteria? {
  @JniRuntime.cast(obj.as_jobject())
}
