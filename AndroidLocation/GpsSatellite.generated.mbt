///|
/// Docs: <https://developer.android.com/reference/android/location/GpsSatellite>
/// java: android.location.GpsSatellite
pub struct GpsSatellite(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for GpsSatellite with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for GpsSatellite with fn from_jobject(obj) {
  GpsSatellite(obj)
}

///|
pub impl @JniRuntime.JavaObject for GpsSatellite with fn static_class_name() {
  Some(b"android/location/GpsSatellite")
}

///|
pub impl Eq for GpsSatellite with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for GpsSatellite with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for GpsSatellite with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend GpsSatellite with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend GpsSatellite with Eq::{equal, not_equal}

///|
pub extend GpsSatellite with Hash::{hash_combine, hash}

///|
pub extend GpsSatellite with Show::{output, to_string}

///|
pub impl @debug.Debug for GpsSatellite with fn to_repr(self) {
  @debug.Repr::opaque_("GpsSatellite", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend GpsSatellite with @debug.Debug::{to_repr}

///|
pub(open) trait IsGpsSatellite {
  fn as_gps_satellite(Self) -> GpsSatellite
}

///|
pub impl IsGpsSatellite for GpsSatellite with fn as_gps_satellite(self) {
  self
}

///|
pub extend GpsSatellite with IsGpsSatellite::{as_gps_satellite}

///|
pub impl @JavaLang.IsObject for GpsSatellite with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend GpsSatellite with @JavaLang.IsObject::{as_object}

///|
let m_gps_satellite__azimuth : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GpsSatellite", b"getAzimuth", b"()F", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/GpsSatellite#getAzimuth()>
pub fn GpsSatellite::azimuth(self : GpsSatellite) -> Float {
  let value = m_gps_satellite__azimuth.invoke_f32_0(self.0)
  value
}

///|
let m_gps_satellite__elevation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GpsSatellite", b"getElevation", b"()F", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/GpsSatellite#getElevation()>
pub fn GpsSatellite::elevation(self : GpsSatellite) -> Float {
  let value = m_gps_satellite__elevation.invoke_f32_0(self.0)
  value
}

///|
let m_gps_satellite__has_almanac : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GpsSatellite", b"hasAlmanac", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/GpsSatellite#hasAlmanac()>
pub fn GpsSatellite::has_almanac(self : GpsSatellite) -> Bool {
  let value = m_gps_satellite__has_almanac.invoke_bool_0(self.0)
  value
}

///|
let m_gps_satellite__has_ephemeris : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GpsSatellite", b"hasEphemeris", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/GpsSatellite#hasEphemeris()>
pub fn GpsSatellite::has_ephemeris(self : GpsSatellite) -> Bool {
  let value = m_gps_satellite__has_ephemeris.invoke_bool_0(self.0)
  value
}

///|
let m_gps_satellite__prn : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GpsSatellite", b"getPrn", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/GpsSatellite#getPrn()>
pub fn GpsSatellite::prn(self : GpsSatellite) -> Int32 {
  let value = m_gps_satellite__prn.invoke_i32_0(self.0)
  value
}

///|
let m_gps_satellite__snr : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GpsSatellite", b"getSnr", b"()F", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/GpsSatellite#getSnr()>
pub fn GpsSatellite::snr(self : GpsSatellite) -> Float {
  let value = m_gps_satellite__snr.invoke_f32_0(self.0)
  value
}

///|
let m_gps_satellite__used_in_fix : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GpsSatellite", b"usedInFix", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/GpsSatellite#usedInFix()>
pub fn GpsSatellite::used_in_fix(self : GpsSatellite) -> Bool {
  let value = m_gps_satellite__used_in_fix.invoke_bool_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] GpsSatellite::cast(obj : T) -> GpsSatellite? {
  @JniRuntime.cast(obj.as_jobject())
}
