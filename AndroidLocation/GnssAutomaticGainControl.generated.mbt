///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssAutomaticGainControl>
/// java: android.location.GnssAutomaticGainControl
pub struct GnssAutomaticGainControl(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for GnssAutomaticGainControl with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for GnssAutomaticGainControl with fn from_jobject(
  obj,
) {
  GnssAutomaticGainControl(obj)
}

///|
pub impl @JniRuntime.JavaObject for GnssAutomaticGainControl with fn static_class_name() {
  Some(b"android/location/GnssAutomaticGainControl")
}

///|
pub impl Eq for GnssAutomaticGainControl with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for GnssAutomaticGainControl with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for GnssAutomaticGainControl with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend GnssAutomaticGainControl with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend GnssAutomaticGainControl with Eq::{equal, not_equal}

///|
pub extend GnssAutomaticGainControl with Hash::{hash_combine, hash}

///|
pub extend GnssAutomaticGainControl with Show::{output, to_string}

///|
pub impl @debug.Debug for GnssAutomaticGainControl with fn to_repr(self) {
  @debug.Repr::opaque_(
    "GnssAutomaticGainControl",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend GnssAutomaticGainControl with @debug.Debug::{to_repr}

///|
pub(open) trait IsGnssAutomaticGainControl {
  fn as_gnss_automatic_gain_control(Self) -> GnssAutomaticGainControl
}

///|
pub impl IsGnssAutomaticGainControl for GnssAutomaticGainControl with fn as_gnss_automatic_gain_control(
  self,
) {
  self
}

///|
pub extend GnssAutomaticGainControl with IsGnssAutomaticGainControl::{
  as_gnss_automatic_gain_control,
}

///|
pub impl @AndroidOs.IsParcelable for GnssAutomaticGainControl with fn as_parcelable(
  self,
) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend GnssAutomaticGainControl with @AndroidOs.IsParcelable::{
  as_parcelable,
}

///|
pub impl @JavaLang.IsObject for GnssAutomaticGainControl with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend GnssAutomaticGainControl with @JavaLang.IsObject::{as_object}

///|
let f_gnss_automatic_gain_control__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/location/GnssAutomaticGainControl", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/location/GnssAutomaticGainControl;>;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssAutomaticGainControl#CREATOR>
pub fn GnssAutomaticGainControl::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  match f_gnss_automatic_gain_control__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
pub fn GnssAutomaticGainControl::creator_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_gnss_automatic_gain_control__carrier_frequency_hz : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssAutomaticGainControl", b"getCarrierFrequencyHz", b"()J",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssAutomaticGainControl#getCarrierFrequencyHz()>
pub fn GnssAutomaticGainControl::carrier_frequency_hz(
  self : GnssAutomaticGainControl,
) -> Int64 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_gnss_automatic_gain_control__carrier_frequency_hz.invoke_i64_0(
    self.0,
  )
  value
}

///|
pub fn GnssAutomaticGainControl::carrier_frequency_hz_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_gnss_automatic_gain_control__constellation_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssAutomaticGainControl", b"getConstellationType", b"()I",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssAutomaticGainControl#getConstellationType()>
pub fn GnssAutomaticGainControl::constellation_type(
  self : GnssAutomaticGainControl,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_gnss_automatic_gain_control__constellation_type.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn GnssAutomaticGainControl::constellation_type_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_gnss_automatic_gain_control__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssAutomaticGainControl", b"describeContents", b"()I", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssAutomaticGainControl#describeContents()>
pub fn GnssAutomaticGainControl::describe_contents(
  self : GnssAutomaticGainControl,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_gnss_automatic_gain_control__describe_contents.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn GnssAutomaticGainControl::describe_contents_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_gnss_automatic_gain_control__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssAutomaticGainControl", b"equals", b"(Ljava/lang/Object;)Z",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssAutomaticGainControl#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] GnssAutomaticGainControl::equals(
  self : GnssAutomaticGainControl,
  obj : T,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_gnss_automatic_gain_control__equals.invoke_bool_obj(
    self.0,
    obj.as_object().as_jobject(),
  )
  value
}

///|
pub fn GnssAutomaticGainControl::equals_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_gnss_automatic_gain_control__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssAutomaticGainControl", b"hashCode", b"()I", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssAutomaticGainControl#hashCode()>
pub fn GnssAutomaticGainControl::hash_code(
  self : GnssAutomaticGainControl,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_gnss_automatic_gain_control__hash_code.invoke_i32_0(self.0)
  value
}

///|
pub fn GnssAutomaticGainControl::hash_code_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_gnss_automatic_gain_control__level_db : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssAutomaticGainControl", b"getLevelDb", b"()D", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssAutomaticGainControl#getLevelDb()>
pub fn GnssAutomaticGainControl::level_db(
  self : GnssAutomaticGainControl,
) -> Double raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_gnss_automatic_gain_control__level_db.invoke_f64_0(self.0)
  value
}

///|
pub fn GnssAutomaticGainControl::level_db_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_gnss_automatic_gain_control__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssAutomaticGainControl", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssAutomaticGainControl#toString()>
pub fn GnssAutomaticGainControl::to_string_(
  self : GnssAutomaticGainControl,
) -> String raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_gnss_automatic_gain_control__to_string_.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
pub fn GnssAutomaticGainControl::to_string__available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_gnss_automatic_gain_control__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssAutomaticGainControl", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssAutomaticGainControl#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] GnssAutomaticGainControl::write_to_parcel(
  self : GnssAutomaticGainControl,
  parcel : T,
  flag : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  m_gnss_automatic_gain_control__write_to_parcel.invoke_void_obj_i32(
    self.0,
    parcel.as_parcel().as_jobject(),
    flag,
  )
}

///|
pub fn GnssAutomaticGainControl::write_to_parcel_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
pub fn[T : @JniRuntime.JavaObject] GnssAutomaticGainControl::cast(
  obj : T,
) -> GnssAutomaticGainControl? {
  @JniRuntime.cast(obj.as_jobject())
}
