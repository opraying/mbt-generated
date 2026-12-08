///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssStatus.Builder>
/// java: android.location.GnssStatus$Builder
pub struct GnssStatus_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for GnssStatus_Builder with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for GnssStatus_Builder with fn from_jobject(obj) {
  GnssStatus_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for GnssStatus_Builder with fn static_class_name() {
  Some(b"android/location/GnssStatus$Builder")
}

///|
pub impl Eq for GnssStatus_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for GnssStatus_Builder with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for GnssStatus_Builder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend GnssStatus_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend GnssStatus_Builder with Eq::{equal, not_equal}

///|
pub extend GnssStatus_Builder with Hash::{hash_combine, hash}

///|
pub extend GnssStatus_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for GnssStatus_Builder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "GnssStatus_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend GnssStatus_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsGnssStatus_Builder {
  fn as_gnss_status_builder(Self) -> GnssStatus_Builder
}

///|
pub impl IsGnssStatus_Builder for GnssStatus_Builder with fn as_gnss_status_builder(
  self,
) {
  self
}

///|
pub extend GnssStatus_Builder with IsGnssStatus_Builder::{
  as_gnss_status_builder,
}

///|
pub impl @JavaLang.IsObject for GnssStatus_Builder with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend GnssStatus_Builder with @JavaLang.IsObject::{as_object}

///|
let m_gnss_status_builder__add_satellite : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssStatus$Builder", b"addSatellite", b"(IIFFFZZZZFZF)Landroid/location/GnssStatus$Builder;",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssStatus.Builder#addSatellite(int,%20int,%20float,%20float,%20float,%20boolean,%20boolean,%20boolean,%20boolean,%20float,%20boolean,%20float)>
pub fn GnssStatus_Builder::add_satellite(
  self : GnssStatus_Builder,
  constellation_type : Int32,
  svid : Int32,
  cn0db_hz : Float,
  elevation : Float,
  azimuth : Float,
  has_ephemeris : Bool,
  has_almanac : Bool,
  used_in_fix : Bool,
  has_carrier_frequency : Bool,
  carrier_frequency : Float,
  has_baseband_cn0db_hz : Bool,
  baseband_cn0db_hz : Float,
) -> GnssStatus_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_gnss_status_builder__add_satellite.borrow_args(12)
  args.set_i32(0, constellation_type)
  args.set_i32(1, svid)
  args.set_f32(2, cn0db_hz)
  args.set_f32(3, elevation)
  args.set_f32(4, azimuth)
  args.set_bool(5, has_ephemeris)
  args.set_bool(6, has_almanac)
  args.set_bool(7, used_in_fix)
  args.set_bool(8, has_carrier_frequency)
  args.set_f32(9, carrier_frequency)
  args.set_bool(10, has_baseband_cn0db_hz)
  args.set_f32(11, baseband_cn0db_hz)
  let value = m_gnss_status_builder__add_satellite.invoke_obj(self.0, args)
  m_gnss_status_builder__add_satellite.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      GnssStatus_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => GnssStatus_Builder::from_jobject(obj)
  }
}

///|
pub fn GnssStatus_Builder::add_satellite_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_gnss_status_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssStatus$Builder", b"build", b"()Landroid/location/GnssStatus;",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssStatus.Builder#build()>
pub fn GnssStatus_Builder::build(
  self : GnssStatus_Builder,
) -> GnssStatus raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_gnss_status_builder__build.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      GnssStatus::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => GnssStatus::from_jobject(obj)
  }
}

///|
pub fn GnssStatus_Builder::build_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_gnss_status_builder__clear_satellites : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssStatus$Builder", b"clearSatellites", b"()Landroid/location/GnssStatus$Builder;",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssStatus.Builder#clearSatellites()>
pub fn GnssStatus_Builder::clear_satellites(
  self : GnssStatus_Builder,
) -> GnssStatus_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_gnss_status_builder__clear_satellites.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      GnssStatus_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => GnssStatus_Builder::from_jobject(obj)
  }
}

///|
pub fn GnssStatus_Builder::clear_satellites_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_gnss_status_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssStatus$Builder", b"<init>", b"()V", false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssStatus.Builder#Builder()>
pub fn GnssStatus_Builder::new() -> GnssStatus_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let made = m_gnss_status_builder__new.invoke_new_0()
  match made {
    Some(obj) => GnssStatus_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      GnssStatus_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn GnssStatus_Builder::new_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
pub fn[T : @JniRuntime.JavaObject] GnssStatus_Builder::cast(
  obj : T,
) -> GnssStatus_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
