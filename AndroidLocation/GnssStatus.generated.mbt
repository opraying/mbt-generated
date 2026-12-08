///|
/// Docs: <https://developer.android.com/reference/android/location/GnssStatus>
/// java: android.location.GnssStatus
pub struct GnssStatus(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for GnssStatus with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for GnssStatus with fn from_jobject(obj) {
  GnssStatus(obj)
}

///|
pub impl @JniRuntime.JavaObject for GnssStatus with fn static_class_name() {
  Some(b"android/location/GnssStatus")
}

///|
pub impl Eq for GnssStatus with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for GnssStatus with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for GnssStatus with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend GnssStatus with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend GnssStatus with Eq::{equal, not_equal}

///|
pub extend GnssStatus with Hash::{hash_combine, hash}

///|
pub extend GnssStatus with Show::{output, to_string}

///|
pub impl @debug.Debug for GnssStatus with fn to_repr(self) {
  @debug.Repr::opaque_("GnssStatus", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend GnssStatus with @debug.Debug::{to_repr}

///|
pub(open) trait IsGnssStatus {
  fn as_gnss_status(Self) -> GnssStatus
}

///|
pub impl IsGnssStatus for GnssStatus with fn as_gnss_status(self) {
  self
}

///|
pub extend GnssStatus with IsGnssStatus::{as_gnss_status}

///|
pub impl @AndroidOs.IsParcelable for GnssStatus with fn as_parcelable(self) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend GnssStatus with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for GnssStatus with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend GnssStatus with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/location/GnssStatus#CONSTELLATION_BEIDOU>
pub const GnssStatus_CONSTELLATION_BEIDOU : Int32 = 5

///|
/// Docs: <https://developer.android.com/reference/android/location/GnssStatus#CONSTELLATION_GALILEO>
pub const GnssStatus_CONSTELLATION_GALILEO : Int32 = 6

///|
/// Docs: <https://developer.android.com/reference/android/location/GnssStatus#CONSTELLATION_GLONASS>
pub const GnssStatus_CONSTELLATION_GLONASS : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/location/GnssStatus#CONSTELLATION_GPS>
pub const GnssStatus_CONSTELLATION_GPS : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/location/GnssStatus#CONSTELLATION_IRNSS>
pub const GnssStatus_CONSTELLATION_IRNSS : Int32 = 7

///|
/// Docs: <https://developer.android.com/reference/android/location/GnssStatus#CONSTELLATION_QZSS>
pub const GnssStatus_CONSTELLATION_QZSS : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/location/GnssStatus#CONSTELLATION_SBAS>
pub const GnssStatus_CONSTELLATION_SBAS : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/location/GnssStatus#CONSTELLATION_UNKNOWN>
pub const GnssStatus_CONSTELLATION_UNKNOWN : Int32 = 0

///|
let f_gnss_status__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/location/GnssStatus", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/location/GnssStatus;>;
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssStatus#CREATOR>
pub fn GnssStatus::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  match f_gnss_status__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
pub fn GnssStatus::creator_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_gnss_status__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssStatus", b"describeContents", b"()I", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssStatus#describeContents()>
pub fn GnssStatus::describe_contents(
  self : GnssStatus,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_gnss_status__describe_contents.invoke_i32_0(self.0)
  value
}

///|
pub fn GnssStatus::describe_contents_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_gnss_status__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssStatus", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/GnssStatus#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] GnssStatus::equals(
  self : GnssStatus,
  o : T,
) -> Bool {
  let value = m_gnss_status__equals.invoke_bool_obj(
    self.0,
    o.as_object().as_jobject(),
  )
  value
}

///|
let m_gnss_status__get_azimuth_degrees : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssStatus", b"getAzimuthDegrees", b"(I)F", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/GnssStatus#getAzimuthDegrees(int)>
pub fn GnssStatus::get_azimuth_degrees(
  self : GnssStatus,
  satellite_index : Int32,
) -> Float {
  let value = m_gnss_status__get_azimuth_degrees.invoke_f32_i32(
    self.0,
    satellite_index,
  )
  value
}

///|
let m_gnss_status__get_baseband_cn0db_hz : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssStatus", b"getBasebandCn0DbHz", b"(I)F", false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssStatus#getBasebandCn0DbHz(int)>
pub fn GnssStatus::get_baseband_cn0db_hz(
  self : GnssStatus,
  satellite_index : Int32,
) -> Float raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_gnss_status__get_baseband_cn0db_hz.invoke_f32_i32(
    self.0,
    satellite_index,
  )
  value
}

///|
pub fn GnssStatus::get_baseband_cn0db_hz_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_gnss_status__get_carrier_frequency_hz : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssStatus", b"getCarrierFrequencyHz", b"(I)F", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/GnssStatus#getCarrierFrequencyHz(int)>
pub fn GnssStatus::get_carrier_frequency_hz(
  self : GnssStatus,
  satellite_index : Int32,
) -> Float {
  let value = m_gnss_status__get_carrier_frequency_hz.invoke_f32_i32(
    self.0,
    satellite_index,
  )
  value
}

///|
let m_gnss_status__get_cn0db_hz : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssStatus", b"getCn0DbHz", b"(I)F", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/GnssStatus#getCn0DbHz(int)>
pub fn GnssStatus::get_cn0db_hz(
  self : GnssStatus,
  satellite_index : Int32,
) -> Float {
  let value = m_gnss_status__get_cn0db_hz.invoke_f32_i32(
    self.0,
    satellite_index,
  )
  value
}

///|
let m_gnss_status__get_constellation_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssStatus", b"getConstellationType", b"(I)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/GnssStatus#getConstellationType(int)>
pub fn GnssStatus::get_constellation_type(
  self : GnssStatus,
  satellite_index : Int32,
) -> Int32 {
  let value = m_gnss_status__get_constellation_type.invoke_i32_i32(
    self.0,
    satellite_index,
  )
  value
}

///|
let m_gnss_status__get_elevation_degrees : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssStatus", b"getElevationDegrees", b"(I)F", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/GnssStatus#getElevationDegrees(int)>
pub fn GnssStatus::get_elevation_degrees(
  self : GnssStatus,
  satellite_index : Int32,
) -> Float {
  let value = m_gnss_status__get_elevation_degrees.invoke_f32_i32(
    self.0,
    satellite_index,
  )
  value
}

///|
let m_gnss_status__get_svid : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssStatus", b"getSvid", b"(I)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/GnssStatus#getSvid(int)>
pub fn GnssStatus::get_svid(
  self : GnssStatus,
  satellite_index : Int32,
) -> Int32 {
  let value = m_gnss_status__get_svid.invoke_i32_i32(self.0, satellite_index)
  value
}

///|
let m_gnss_status__has_almanac_data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssStatus", b"hasAlmanacData", b"(I)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/GnssStatus#hasAlmanacData(int)>
pub fn GnssStatus::has_almanac_data(
  self : GnssStatus,
  satellite_index : Int32,
) -> Bool {
  let value = m_gnss_status__has_almanac_data.invoke_bool_i32(
    self.0,
    satellite_index,
  )
  value
}

///|
let m_gnss_status__has_baseband_cn0db_hz : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssStatus", b"hasBasebandCn0DbHz", b"(I)Z", false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssStatus#hasBasebandCn0DbHz(int)>
pub fn GnssStatus::has_baseband_cn0db_hz(
  self : GnssStatus,
  satellite_index : Int32,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_gnss_status__has_baseband_cn0db_hz.invoke_bool_i32(
    self.0,
    satellite_index,
  )
  value
}

///|
pub fn GnssStatus::has_baseband_cn0db_hz_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_gnss_status__has_carrier_frequency_hz : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssStatus", b"hasCarrierFrequencyHz", b"(I)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/GnssStatus#hasCarrierFrequencyHz(int)>
pub fn GnssStatus::has_carrier_frequency_hz(
  self : GnssStatus,
  satellite_index : Int32,
) -> Bool {
  let value = m_gnss_status__has_carrier_frequency_hz.invoke_bool_i32(
    self.0,
    satellite_index,
  )
  value
}

///|
let m_gnss_status__has_ephemeris_data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssStatus", b"hasEphemerisData", b"(I)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/GnssStatus#hasEphemerisData(int)>
pub fn GnssStatus::has_ephemeris_data(
  self : GnssStatus,
  satellite_index : Int32,
) -> Bool {
  let value = m_gnss_status__has_ephemeris_data.invoke_bool_i32(
    self.0,
    satellite_index,
  )
  value
}

///|
let m_gnss_status__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssStatus", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/GnssStatus#hashCode()>
pub fn GnssStatus::hash_code(self : GnssStatus) -> Int32 {
  let value = m_gnss_status__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_gnss_status__satellite_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssStatus", b"getSatelliteCount", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/GnssStatus#getSatelliteCount()>
pub fn GnssStatus::satellite_count(self : GnssStatus) -> Int32 {
  let value = m_gnss_status__satellite_count.invoke_i32_0(self.0)
  value
}

///|
let m_gnss_status__used_in_fix : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssStatus", b"usedInFix", b"(I)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/GnssStatus#usedInFix(int)>
pub fn GnssStatus::used_in_fix(
  self : GnssStatus,
  satellite_index : Int32,
) -> Bool {
  let value = m_gnss_status__used_in_fix.invoke_bool_i32(
    self.0,
    satellite_index,
  )
  value
}

///|
let m_gnss_status__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssStatus", b"writeToParcel", b"(Landroid/os/Parcel;I)V", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssStatus#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] GnssStatus::write_to_parcel(
  self : GnssStatus,
  parcel : T,
  flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  m_gnss_status__write_to_parcel.invoke_void_obj_i32(
    self.0,
    parcel.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn GnssStatus::write_to_parcel_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
pub fn[T : @JniRuntime.JavaObject] GnssStatus::cast(obj : T) -> GnssStatus? {
  @JniRuntime.cast(obj.as_jobject())
}
