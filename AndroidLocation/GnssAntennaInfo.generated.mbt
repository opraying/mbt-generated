///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssAntennaInfo>
/// java: android.location.GnssAntennaInfo
pub struct GnssAntennaInfo(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for GnssAntennaInfo with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for GnssAntennaInfo with fn from_jobject(obj) {
  GnssAntennaInfo(obj)
}

///|
pub impl @JniRuntime.JavaObject for GnssAntennaInfo with fn static_class_name() {
  Some(b"android/location/GnssAntennaInfo")
}

///|
pub impl Eq for GnssAntennaInfo with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for GnssAntennaInfo with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for GnssAntennaInfo with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend GnssAntennaInfo with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend GnssAntennaInfo with Eq::{equal, not_equal}

///|
pub extend GnssAntennaInfo with Hash::{hash_combine, hash}

///|
pub extend GnssAntennaInfo with Show::{output, to_string}

///|
pub impl @debug.Debug for GnssAntennaInfo with fn to_repr(self) {
  @debug.Repr::opaque_(
    "GnssAntennaInfo",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend GnssAntennaInfo with @debug.Debug::{to_repr}

///|
pub(open) trait IsGnssAntennaInfo {
  fn as_gnss_antenna_info(Self) -> GnssAntennaInfo
}

///|
pub impl IsGnssAntennaInfo for GnssAntennaInfo with fn as_gnss_antenna_info(
  self,
) {
  self
}

///|
pub extend GnssAntennaInfo with IsGnssAntennaInfo::{as_gnss_antenna_info}

///|
pub impl @AndroidOs.IsParcelable for GnssAntennaInfo with fn as_parcelable(self) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend GnssAntennaInfo with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for GnssAntennaInfo with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend GnssAntennaInfo with @JavaLang.IsObject::{as_object}

///|
let f_gnss_antenna_info__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/location/GnssAntennaInfo", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/location/GnssAntennaInfo;>;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssAntennaInfo#CREATOR>
pub fn GnssAntennaInfo::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  match f_gnss_antenna_info__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
pub fn GnssAntennaInfo::creator_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_gnss_antenna_info__carrier_frequency_m_hz : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssAntennaInfo", b"getCarrierFrequencyMHz", b"()D", false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssAntennaInfo#getCarrierFrequencyMHz()>
pub fn GnssAntennaInfo::carrier_frequency_m_hz(
  self : GnssAntennaInfo,
) -> Double raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_gnss_antenna_info__carrier_frequency_m_hz.invoke_f64_0(self.0)
  value
}

///|
pub fn GnssAntennaInfo::carrier_frequency_m_hz_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_gnss_antenna_info__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssAntennaInfo", b"describeContents", b"()I", false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssAntennaInfo#describeContents()>
pub fn GnssAntennaInfo::describe_contents(
  self : GnssAntennaInfo,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_gnss_antenna_info__describe_contents.invoke_i32_0(self.0)
  value
}

///|
pub fn GnssAntennaInfo::describe_contents_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_gnss_antenna_info__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssAntennaInfo", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssAntennaInfo#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] GnssAntennaInfo::equals(
  self : GnssAntennaInfo,
  o : T,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_gnss_antenna_info__equals.invoke_bool_obj(
    self.0,
    o.as_object().as_jobject(),
  )
  value
}

///|
pub fn GnssAntennaInfo::equals_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_gnss_antenna_info__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssAntennaInfo", b"hashCode", b"()I", false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssAntennaInfo#hashCode()>
pub fn GnssAntennaInfo::hash_code(
  self : GnssAntennaInfo,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_gnss_antenna_info__hash_code.invoke_i32_0(self.0)
  value
}

///|
pub fn GnssAntennaInfo::hash_code_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_gnss_antenna_info__phase_center_offset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssAntennaInfo", b"getPhaseCenterOffset", b"()Landroid/location/GnssAntennaInfo$PhaseCenterOffset;",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssAntennaInfo#getPhaseCenterOffset()>
pub fn GnssAntennaInfo::phase_center_offset(
  self : GnssAntennaInfo,
) -> GnssAntennaInfo_PhaseCenterOffset raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_gnss_antenna_info__phase_center_offset.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      GnssAntennaInfo_PhaseCenterOffset::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => GnssAntennaInfo_PhaseCenterOffset::from_jobject(obj)
  }
}

///|
pub fn GnssAntennaInfo::phase_center_offset_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_gnss_antenna_info__phase_center_variation_corrections : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssAntennaInfo", b"getPhaseCenterVariationCorrections", b"()Landroid/location/GnssAntennaInfo$SphericalCorrections;",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssAntennaInfo#getPhaseCenterVariationCorrections()>
pub fn GnssAntennaInfo::phase_center_variation_corrections(
  self : GnssAntennaInfo,
) -> GnssAntennaInfo_SphericalCorrections? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_gnss_antenna_info__phase_center_variation_corrections.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(GnssAntennaInfo_SphericalCorrections::from_jobject(obj))
  }
}

///|
pub fn GnssAntennaInfo::phase_center_variation_corrections_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_gnss_antenna_info__signal_gain_corrections : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssAntennaInfo", b"getSignalGainCorrections", b"()Landroid/location/GnssAntennaInfo$SphericalCorrections;",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssAntennaInfo#getSignalGainCorrections()>
pub fn GnssAntennaInfo::signal_gain_corrections(
  self : GnssAntennaInfo,
) -> GnssAntennaInfo_SphericalCorrections? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_gnss_antenna_info__signal_gain_corrections.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(GnssAntennaInfo_SphericalCorrections::from_jobject(obj))
  }
}

///|
pub fn GnssAntennaInfo::signal_gain_corrections_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_gnss_antenna_info__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssAntennaInfo", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssAntennaInfo#toString()>
pub fn GnssAntennaInfo::to_string_(
  self : GnssAntennaInfo,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_gnss_antenna_info__to_string_.invoke_string_0(self.0)
  value
}

///|
pub fn GnssAntennaInfo::to_string__available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_gnss_antenna_info__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssAntennaInfo", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssAntennaInfo#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] GnssAntennaInfo::write_to_parcel(
  self : GnssAntennaInfo,
  parcel : T,
  flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  m_gnss_antenna_info__write_to_parcel.invoke_void_obj_i32(
    self.0,
    parcel.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn GnssAntennaInfo::write_to_parcel_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
pub fn[T : @JniRuntime.JavaObject] GnssAntennaInfo::cast(
  obj : T,
) -> GnssAntennaInfo? {
  @JniRuntime.cast(obj.as_jobject())
}
