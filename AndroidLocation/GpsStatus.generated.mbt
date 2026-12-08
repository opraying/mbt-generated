///|
/// Docs: <https://developer.android.com/reference/android/location/GpsStatus>
/// java: android.location.GpsStatus
pub struct GpsStatus(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for GpsStatus with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for GpsStatus with fn from_jobject(obj) {
  GpsStatus(obj)
}

///|
pub impl @JniRuntime.JavaObject for GpsStatus with fn static_class_name() {
  Some(b"android/location/GpsStatus")
}

///|
pub impl Eq for GpsStatus with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for GpsStatus with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for GpsStatus with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend GpsStatus with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend GpsStatus with Eq::{equal, not_equal}

///|
pub extend GpsStatus with Hash::{hash_combine, hash}

///|
pub extend GpsStatus with Show::{output, to_string}

///|
pub impl @debug.Debug for GpsStatus with fn to_repr(self) {
  @debug.Repr::opaque_("GpsStatus", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend GpsStatus with @debug.Debug::{to_repr}

///|
pub(open) trait IsGpsStatus {
  fn as_gps_status(Self) -> GpsStatus
}

///|
pub impl IsGpsStatus for GpsStatus with fn as_gps_status(self) {
  self
}

///|
pub extend GpsStatus with IsGpsStatus::{as_gps_status}

///|
pub impl @JavaLang.IsObject for GpsStatus with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend GpsStatus with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/location/GpsStatus#GPS_EVENT_FIRST_FIX>
pub const GpsStatus_GPS_EVENT_FIRST_FIX : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/location/GpsStatus#GPS_EVENT_SATELLITE_STATUS>
pub const GpsStatus_GPS_EVENT_SATELLITE_STATUS : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/location/GpsStatus#GPS_EVENT_STARTED>
pub const GpsStatus_GPS_EVENT_STARTED : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/location/GpsStatus#GPS_EVENT_STOPPED>
pub const GpsStatus_GPS_EVENT_STOPPED : Int32 = 2

///|
let m_gps_status__create : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GpsStatus", b"create", b"(Landroid/location/GnssStatus;I)Landroid/location/GpsStatus;",
  true,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GpsStatus#create(android.location.GnssStatus,%20int)>
pub fn[T : IsGnssStatus] GpsStatus::create(
  gnss_status : T,
  time_to_first_fix : Int32,
) -> GpsStatus raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_gps_status__create.borrow_args(2)
  let held0 = gnss_status.as_gnss_status().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, time_to_first_fix)
  let value = m_gps_status__create.invoke_static_obj(args)
  m_gps_status__create.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      GpsStatus::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => GpsStatus::from_jobject(obj)
  }
}

///|
pub fn GpsStatus::create_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_gps_status__max_satellites : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GpsStatus", b"getMaxSatellites", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/GpsStatus#getMaxSatellites()>
pub fn GpsStatus::max_satellites(self : GpsStatus) -> Int32 {
  let value = m_gps_status__max_satellites.invoke_i32_0(self.0)
  value
}

///|
let m_gps_status__satellites : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GpsStatus", b"getSatellites", b"()Ljava/lang/Iterable;", false,
)

///|
/// signature: ()Ljava/lang/Iterable<Landroid/location/GpsSatellite;>;
/// Docs: <https://developer.android.com/reference/android/location/GpsStatus#getSatellites()>
pub fn GpsStatus::satellites(
  self : GpsStatus,
) -> @JavaLang.Iterable[GpsSatellite]? {
  let value = m_gps_status__satellites.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Iterable::from_jobject(obj))
  }
}

///|
let m_gps_status__time_to_first_fix : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GpsStatus", b"getTimeToFirstFix", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/GpsStatus#getTimeToFirstFix()>
pub fn GpsStatus::time_to_first_fix(self : GpsStatus) -> Int32 {
  let value = m_gps_status__time_to_first_fix.invoke_i32_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] GpsStatus::cast(obj : T) -> GpsStatus? {
  @JniRuntime.cast(obj.as_jobject())
}
