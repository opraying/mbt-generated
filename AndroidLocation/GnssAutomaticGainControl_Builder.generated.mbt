///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssAutomaticGainControl.Builder>
/// java: android.location.GnssAutomaticGainControl$Builder
pub struct GnssAutomaticGainControl_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for GnssAutomaticGainControl_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for GnssAutomaticGainControl_Builder with fn from_jobject(
  obj,
) {
  GnssAutomaticGainControl_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for GnssAutomaticGainControl_Builder with fn static_class_name() {
  Some(b"android/location/GnssAutomaticGainControl$Builder")
}

///|
pub impl Eq for GnssAutomaticGainControl_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for GnssAutomaticGainControl_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for GnssAutomaticGainControl_Builder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend GnssAutomaticGainControl_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend GnssAutomaticGainControl_Builder with Eq::{equal, not_equal}

///|
pub extend GnssAutomaticGainControl_Builder with Hash::{hash_combine, hash}

///|
pub extend GnssAutomaticGainControl_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for GnssAutomaticGainControl_Builder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "GnssAutomaticGainControl_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend GnssAutomaticGainControl_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsGnssAutomaticGainControl_Builder {
  fn as_gnss_automatic_gain_control_builder(Self) -> GnssAutomaticGainControl_Builder
}

///|
pub impl IsGnssAutomaticGainControl_Builder for GnssAutomaticGainControl_Builder with fn as_gnss_automatic_gain_control_builder(
  self,
) {
  self
}

///|
pub extend GnssAutomaticGainControl_Builder with IsGnssAutomaticGainControl_Builder::{
  as_gnss_automatic_gain_control_builder,
}

///|
pub impl @JavaLang.IsObject for GnssAutomaticGainControl_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend GnssAutomaticGainControl_Builder with @JavaLang.IsObject::{as_object}

///|
let m_gnss_automatic_gain_control_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssAutomaticGainControl$Builder", b"build", b"()Landroid/location/GnssAutomaticGainControl;",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssAutomaticGainControl.Builder#build()>
pub fn GnssAutomaticGainControl_Builder::build(
  self : GnssAutomaticGainControl_Builder,
) -> GnssAutomaticGainControl raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_gnss_automatic_gain_control_builder__build.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      GnssAutomaticGainControl::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => GnssAutomaticGainControl::from_jobject(obj)
  }
}

///|
pub fn GnssAutomaticGainControl_Builder::build_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_gnss_automatic_gain_control_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssAutomaticGainControl$Builder", b"<init>", b"()V", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssAutomaticGainControl.Builder#Builder()>
pub fn GnssAutomaticGainControl_Builder::new() -> GnssAutomaticGainControl_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let made = m_gnss_automatic_gain_control_builder__new.invoke_new_0()
  match made {
    Some(obj) => GnssAutomaticGainControl_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      GnssAutomaticGainControl_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn GnssAutomaticGainControl_Builder::new_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_gnss_automatic_gain_control_builder__new_gnss_automatic_gain_control : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssAutomaticGainControl$Builder", b"<init>", b"(Landroid/location/GnssAutomaticGainControl;)V",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssAutomaticGainControl.Builder#Builder(android.location.GnssAutomaticGainControl)>
pub fn[T : IsGnssAutomaticGainControl] GnssAutomaticGainControl_Builder::new_gnss_automatic_gain_control(
  agc : T,
) -> GnssAutomaticGainControl_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let made = m_gnss_automatic_gain_control_builder__new_gnss_automatic_gain_control.invoke_new_obj(
    agc.as_gnss_automatic_gain_control().as_jobject(),
  )
  match made {
    Some(obj) => GnssAutomaticGainControl_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      GnssAutomaticGainControl_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn GnssAutomaticGainControl_Builder::new_gnss_automatic_gain_control_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_gnss_automatic_gain_control_builder__set_carrier_frequency_hz : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssAutomaticGainControl$Builder", b"setCarrierFrequencyHz",
  b"(J)Landroid/location/GnssAutomaticGainControl$Builder;", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssAutomaticGainControl.Builder#setCarrierFrequencyHz(long)>
pub fn GnssAutomaticGainControl_Builder::set_carrier_frequency_hz(
  self : GnssAutomaticGainControl_Builder,
  carrier_frequency_hz : Int64,
) -> GnssAutomaticGainControl_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_gnss_automatic_gain_control_builder__set_carrier_frequency_hz.invoke_obj_i64(
    self.0,
    carrier_frequency_hz,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      GnssAutomaticGainControl_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => GnssAutomaticGainControl_Builder::from_jobject(obj)
  }
}

///|
pub fn GnssAutomaticGainControl_Builder::set_carrier_frequency_hz_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_gnss_automatic_gain_control_builder__set_constellation_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssAutomaticGainControl$Builder", b"setConstellationType",
  b"(I)Landroid/location/GnssAutomaticGainControl$Builder;", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssAutomaticGainControl.Builder#setConstellationType(int)>
pub fn GnssAutomaticGainControl_Builder::set_constellation_type(
  self : GnssAutomaticGainControl_Builder,
  constellation_type : Int32,
) -> GnssAutomaticGainControl_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_gnss_automatic_gain_control_builder__set_constellation_type.invoke_obj_i32(
    self.0,
    constellation_type,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      GnssAutomaticGainControl_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => GnssAutomaticGainControl_Builder::from_jobject(obj)
  }
}

///|
pub fn GnssAutomaticGainControl_Builder::set_constellation_type_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_gnss_automatic_gain_control_builder__set_level_db : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssAutomaticGainControl$Builder", b"setLevelDb", b"(D)Landroid/location/GnssAutomaticGainControl$Builder;",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssAutomaticGainControl.Builder#setLevelDb(double)>
pub fn GnssAutomaticGainControl_Builder::set_level_db(
  self : GnssAutomaticGainControl_Builder,
  level_db : Double,
) -> GnssAutomaticGainControl_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_gnss_automatic_gain_control_builder__set_level_db.borrow_args(1)
  args.set_f64(0, level_db)
  let value = m_gnss_automatic_gain_control_builder__set_level_db.invoke_obj(
    self.0,
    args,
  )
  m_gnss_automatic_gain_control_builder__set_level_db.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      GnssAutomaticGainControl_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => GnssAutomaticGainControl_Builder::from_jobject(obj)
  }
}

///|
pub fn GnssAutomaticGainControl_Builder::set_level_db_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
pub fn[T : @JniRuntime.JavaObject] GnssAutomaticGainControl_Builder::cast(
  obj : T,
) -> GnssAutomaticGainControl_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
