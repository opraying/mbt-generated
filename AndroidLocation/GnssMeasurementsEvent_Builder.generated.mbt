///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssMeasurementsEvent.Builder>
/// java: android.location.GnssMeasurementsEvent$Builder
pub struct GnssMeasurementsEvent_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for GnssMeasurementsEvent_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for GnssMeasurementsEvent_Builder with fn from_jobject(
  obj,
) {
  GnssMeasurementsEvent_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for GnssMeasurementsEvent_Builder with fn static_class_name() {
  Some(b"android/location/GnssMeasurementsEvent$Builder")
}

///|
pub impl Eq for GnssMeasurementsEvent_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for GnssMeasurementsEvent_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for GnssMeasurementsEvent_Builder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend GnssMeasurementsEvent_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend GnssMeasurementsEvent_Builder with Eq::{equal, not_equal}

///|
pub extend GnssMeasurementsEvent_Builder with Hash::{hash_combine, hash}

///|
pub extend GnssMeasurementsEvent_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for GnssMeasurementsEvent_Builder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "GnssMeasurementsEvent_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend GnssMeasurementsEvent_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsGnssMeasurementsEvent_Builder {
  fn as_gnss_measurements_event_builder(Self) -> GnssMeasurementsEvent_Builder
}

///|
pub impl IsGnssMeasurementsEvent_Builder for GnssMeasurementsEvent_Builder with fn as_gnss_measurements_event_builder(
  self,
) {
  self
}

///|
pub extend GnssMeasurementsEvent_Builder with IsGnssMeasurementsEvent_Builder::{
  as_gnss_measurements_event_builder,
}

///|
pub impl @JavaLang.IsObject for GnssMeasurementsEvent_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend GnssMeasurementsEvent_Builder with @JavaLang.IsObject::{as_object}

///|
let m_gnss_measurements_event_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssMeasurementsEvent$Builder", b"build", b"()Landroid/location/GnssMeasurementsEvent;",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssMeasurementsEvent.Builder#build()>
pub fn GnssMeasurementsEvent_Builder::build(
  self : GnssMeasurementsEvent_Builder,
) -> GnssMeasurementsEvent raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_gnss_measurements_event_builder__build.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      GnssMeasurementsEvent::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => GnssMeasurementsEvent::from_jobject(obj)
  }
}

///|
pub fn GnssMeasurementsEvent_Builder::build_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_gnss_measurements_event_builder__clear_is_full_tracking : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssMeasurementsEvent$Builder", b"clearIsFullTracking", b"()Landroid/location/GnssMeasurementsEvent$Builder;",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssMeasurementsEvent.Builder#clearIsFullTracking()>
pub fn GnssMeasurementsEvent_Builder::clear_is_full_tracking(
  self : GnssMeasurementsEvent_Builder,
) -> GnssMeasurementsEvent_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_gnss_measurements_event_builder__clear_is_full_tracking.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      GnssMeasurementsEvent_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => GnssMeasurementsEvent_Builder::from_jobject(obj)
  }
}

///|
pub fn GnssMeasurementsEvent_Builder::clear_is_full_tracking_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_gnss_measurements_event_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssMeasurementsEvent$Builder", b"<init>", b"()V", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssMeasurementsEvent.Builder#Builder()>
pub fn GnssMeasurementsEvent_Builder::new() -> GnssMeasurementsEvent_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let made = m_gnss_measurements_event_builder__new.invoke_new_0()
  match made {
    Some(obj) => GnssMeasurementsEvent_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      GnssMeasurementsEvent_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn GnssMeasurementsEvent_Builder::new_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_gnss_measurements_event_builder__new_gnss_measurements_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssMeasurementsEvent$Builder", b"<init>", b"(Landroid/location/GnssMeasurementsEvent;)V",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssMeasurementsEvent.Builder#Builder(android.location.GnssMeasurementsEvent)>
pub fn[T : IsGnssMeasurementsEvent] GnssMeasurementsEvent_Builder::new_gnss_measurements_event(
  event : T,
) -> GnssMeasurementsEvent_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let made = m_gnss_measurements_event_builder__new_gnss_measurements_event.invoke_new_obj(
    event.as_gnss_measurements_event().as_jobject(),
  )
  match made {
    Some(obj) => GnssMeasurementsEvent_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      GnssMeasurementsEvent_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn GnssMeasurementsEvent_Builder::new_gnss_measurements_event_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_gnss_measurements_event_builder__set_clock : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssMeasurementsEvent$Builder", b"setClock", b"(Landroid/location/GnssClock;)Landroid/location/GnssMeasurementsEvent$Builder;",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssMeasurementsEvent.Builder#setClock(android.location.GnssClock)>
pub fn[T : IsGnssClock] GnssMeasurementsEvent_Builder::set_clock(
  self : GnssMeasurementsEvent_Builder,
  clock : T,
) -> GnssMeasurementsEvent_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_gnss_measurements_event_builder__set_clock.invoke_obj_obj(
    self.0,
    clock.as_gnss_clock().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      GnssMeasurementsEvent_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => GnssMeasurementsEvent_Builder::from_jobject(obj)
  }
}

///|
pub fn GnssMeasurementsEvent_Builder::set_clock_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_gnss_measurements_event_builder__set_gnss_automatic_gain_controls : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssMeasurementsEvent$Builder", b"setGnssAutomaticGainControls",
  b"(Ljava/util/Collection;)Landroid/location/GnssMeasurementsEvent$Builder;", false,
)

///|
/// signature: (Ljava/util/Collection<Landroid/location/GnssAutomaticGainControl;>;)Landroid/location/GnssMeasurementsEvent$Builder;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssMeasurementsEvent.Builder#setGnssAutomaticGainControls(java.util.Collection)>
pub fn[T : @JavaUtil.IsCollection] GnssMeasurementsEvent_Builder::set_gnss_automatic_gain_controls(
  self : GnssMeasurementsEvent_Builder,
  agcs : T,
) -> GnssMeasurementsEvent_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_gnss_measurements_event_builder__set_gnss_automatic_gain_controls.invoke_obj_obj(
    self.0,
    agcs.as_collection().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      GnssMeasurementsEvent_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => GnssMeasurementsEvent_Builder::from_jobject(obj)
  }
}

///|
pub fn GnssMeasurementsEvent_Builder::set_gnss_automatic_gain_controls_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_gnss_measurements_event_builder__set_is_full_tracking : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssMeasurementsEvent$Builder", b"setIsFullTracking", b"(Z)Landroid/location/GnssMeasurementsEvent$Builder;",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssMeasurementsEvent.Builder#setIsFullTracking(boolean)>
pub fn GnssMeasurementsEvent_Builder::set_is_full_tracking(
  self : GnssMeasurementsEvent_Builder,
  is_full_tracking : Bool,
) -> GnssMeasurementsEvent_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_gnss_measurements_event_builder__set_is_full_tracking.borrow_args(
    1,
  )
  args.set_bool(0, is_full_tracking)
  let value = m_gnss_measurements_event_builder__set_is_full_tracking.invoke_obj(
    self.0,
    args,
  )
  m_gnss_measurements_event_builder__set_is_full_tracking.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      GnssMeasurementsEvent_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => GnssMeasurementsEvent_Builder::from_jobject(obj)
  }
}

///|
pub fn GnssMeasurementsEvent_Builder::set_is_full_tracking_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_gnss_measurements_event_builder__set_measurements : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssMeasurementsEvent$Builder", b"setMeasurements", b"(Ljava/util/Collection;)Landroid/location/GnssMeasurementsEvent$Builder;",
  false,
)

///|
/// signature: (Ljava/util/Collection<Landroid/location/GnssMeasurement;>;)Landroid/location/GnssMeasurementsEvent$Builder;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssMeasurementsEvent.Builder#setMeasurements(java.util.Collection)>
pub fn[T : @JavaUtil.IsCollection] GnssMeasurementsEvent_Builder::set_measurements(
  self : GnssMeasurementsEvent_Builder,
  measurements : T,
) -> GnssMeasurementsEvent_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_gnss_measurements_event_builder__set_measurements.invoke_obj_obj(
    self.0,
    measurements.as_collection().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      GnssMeasurementsEvent_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => GnssMeasurementsEvent_Builder::from_jobject(obj)
  }
}

///|
pub fn GnssMeasurementsEvent_Builder::set_measurements_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
pub fn[T : @JniRuntime.JavaObject] GnssMeasurementsEvent_Builder::cast(
  obj : T,
) -> GnssMeasurementsEvent_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
