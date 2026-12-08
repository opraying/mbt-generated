///|
/// Docs: <https://developer.android.com/reference/android/location/GnssMeasurementsEvent>
/// java: android.location.GnssMeasurementsEvent
pub struct GnssMeasurementsEvent(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for GnssMeasurementsEvent with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for GnssMeasurementsEvent with fn from_jobject(
  obj,
) {
  GnssMeasurementsEvent(obj)
}

///|
pub impl @JniRuntime.JavaObject for GnssMeasurementsEvent with fn static_class_name() {
  Some(b"android/location/GnssMeasurementsEvent")
}

///|
pub impl Eq for GnssMeasurementsEvent with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for GnssMeasurementsEvent with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for GnssMeasurementsEvent with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend GnssMeasurementsEvent with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend GnssMeasurementsEvent with Eq::{equal, not_equal}

///|
pub extend GnssMeasurementsEvent with Hash::{hash_combine, hash}

///|
pub extend GnssMeasurementsEvent with Show::{output, to_string}

///|
pub impl @debug.Debug for GnssMeasurementsEvent with fn to_repr(self) {
  @debug.Repr::opaque_(
    "GnssMeasurementsEvent",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend GnssMeasurementsEvent with @debug.Debug::{to_repr}

///|
pub(open) trait IsGnssMeasurementsEvent {
  fn as_gnss_measurements_event(Self) -> GnssMeasurementsEvent
}

///|
pub impl IsGnssMeasurementsEvent for GnssMeasurementsEvent with fn as_gnss_measurements_event(
  self,
) {
  self
}

///|
pub extend GnssMeasurementsEvent with IsGnssMeasurementsEvent::{
  as_gnss_measurements_event,
}

///|
pub impl @AndroidOs.IsParcelable for GnssMeasurementsEvent with fn as_parcelable(
  self,
) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend GnssMeasurementsEvent with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for GnssMeasurementsEvent with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend GnssMeasurementsEvent with @JavaLang.IsObject::{as_object}

///|
let f_gnss_measurements_event__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/location/GnssMeasurementsEvent", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/location/GnssMeasurementsEvent;>;
/// Docs: <https://developer.android.com/reference/android/location/GnssMeasurementsEvent#CREATOR>
pub fn GnssMeasurementsEvent::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] {
  match f_gnss_measurements_event__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
let m_gnss_measurements_event__clock : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssMeasurementsEvent", b"getClock", b"()Landroid/location/GnssClock;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/GnssMeasurementsEvent#getClock()>
pub fn GnssMeasurementsEvent::clock(self : GnssMeasurementsEvent) -> GnssClock {
  let value = m_gnss_measurements_event__clock.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      GnssClock::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => GnssClock::from_jobject(obj)
  }
}

///|
let m_gnss_measurements_event__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssMeasurementsEvent", b"describeContents", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/GnssMeasurementsEvent#describeContents()>
pub fn GnssMeasurementsEvent::describe_contents(
  self : GnssMeasurementsEvent,
) -> Int32 {
  let value = m_gnss_measurements_event__describe_contents.invoke_i32_0(self.0)
  value
}

///|
let m_gnss_measurements_event__gnss_automatic_gain_controls : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssMeasurementsEvent", b"getGnssAutomaticGainControls", b"()Ljava/util/Collection;",
  false,
)

///|
/// signature: ()Ljava/util/Collection<Landroid/location/GnssAutomaticGainControl;>;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssMeasurementsEvent#getGnssAutomaticGainControls()>
pub fn GnssMeasurementsEvent::gnss_automatic_gain_controls(
  self : GnssMeasurementsEvent,
) -> @JavaUtil.Collection[GnssAutomaticGainControl] raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_gnss_measurements_event__gnss_automatic_gain_controls.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.Collection::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.Collection::from_jobject(obj)
  }
}

///|
pub fn GnssMeasurementsEvent::gnss_automatic_gain_controls_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_gnss_measurements_event__has_is_full_tracking : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssMeasurementsEvent", b"hasIsFullTracking", b"()Z", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssMeasurementsEvent#hasIsFullTracking()>
pub fn GnssMeasurementsEvent::has_is_full_tracking(
  self : GnssMeasurementsEvent,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_gnss_measurements_event__has_is_full_tracking.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn GnssMeasurementsEvent::has_is_full_tracking_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_gnss_measurements_event__is_full_tracking : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssMeasurementsEvent", b"isFullTracking", b"()Z", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssMeasurementsEvent#isFullTracking()>
pub fn GnssMeasurementsEvent::is_full_tracking(
  self : GnssMeasurementsEvent,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_gnss_measurements_event__is_full_tracking.invoke_bool_0(self.0)
  value
}

///|
pub fn GnssMeasurementsEvent::is_full_tracking_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_gnss_measurements_event__measurements : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssMeasurementsEvent", b"getMeasurements", b"()Ljava/util/Collection;",
  false,
)

///|
/// signature: ()Ljava/util/Collection<Landroid/location/GnssMeasurement;>;
/// Docs: <https://developer.android.com/reference/android/location/GnssMeasurementsEvent#getMeasurements()>
pub fn GnssMeasurementsEvent::measurements(
  self : GnssMeasurementsEvent,
) -> @JavaUtil.Collection[GnssMeasurement] {
  let value = m_gnss_measurements_event__measurements.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.Collection::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.Collection::from_jobject(obj)
  }
}

///|
let m_gnss_measurements_event__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssMeasurementsEvent", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/GnssMeasurementsEvent#toString()>
pub fn GnssMeasurementsEvent::to_string_(
  self : GnssMeasurementsEvent,
) -> String? {
  let value = m_gnss_measurements_event__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_gnss_measurements_event__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssMeasurementsEvent", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/GnssMeasurementsEvent#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] GnssMeasurementsEvent::write_to_parcel(
  self : GnssMeasurementsEvent,
  parcel : T,
  flags : Int32,
) -> Unit {
  m_gnss_measurements_event__write_to_parcel.invoke_void_obj_i32(
    self.0,
    parcel.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] GnssMeasurementsEvent::cast(
  obj : T,
) -> GnssMeasurementsEvent? {
  @JniRuntime.cast(obj.as_jobject())
}
