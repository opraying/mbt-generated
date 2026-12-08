///|
/// Docs: <https://developer.android.com/reference/android/location/GnssClock>
/// java: android.location.GnssClock
pub struct GnssClock(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for GnssClock with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for GnssClock with fn from_jobject(obj) {
  GnssClock(obj)
}

///|
pub impl @JniRuntime.JavaObject for GnssClock with fn static_class_name() {
  Some(b"android/location/GnssClock")
}

///|
pub impl Eq for GnssClock with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for GnssClock with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for GnssClock with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend GnssClock with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend GnssClock with Eq::{equal, not_equal}

///|
pub extend GnssClock with Hash::{hash_combine, hash}

///|
pub extend GnssClock with Show::{output, to_string}

///|
pub impl @debug.Debug for GnssClock with fn to_repr(self) {
  @debug.Repr::opaque_("GnssClock", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend GnssClock with @debug.Debug::{to_repr}

///|
pub(open) trait IsGnssClock {
  fn as_gnss_clock(Self) -> GnssClock
}

///|
pub impl IsGnssClock for GnssClock with fn as_gnss_clock(self) {
  self
}

///|
pub extend GnssClock with IsGnssClock::{as_gnss_clock}

///|
pub impl @AndroidOs.IsParcelable for GnssClock with fn as_parcelable(self) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend GnssClock with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for GnssClock with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend GnssClock with @JavaLang.IsObject::{as_object}

///|
let f_gnss_clock__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/location/GnssClock", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/location/GnssClock;>;
/// Docs: <https://developer.android.com/reference/android/location/GnssClock#CREATOR>
pub fn GnssClock::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] {
  match f_gnss_clock__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
let m_gnss_clock__bias_nanos : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssClock", b"getBiasNanos", b"()D", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/GnssClock#getBiasNanos()>
pub fn GnssClock::bias_nanos(self : GnssClock) -> Double {
  let value = m_gnss_clock__bias_nanos.invoke_f64_0(self.0)
  value
}

///|
let m_gnss_clock__bias_uncertainty_nanos : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssClock", b"getBiasUncertaintyNanos", b"()D", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/GnssClock#getBiasUncertaintyNanos()>
pub fn GnssClock::bias_uncertainty_nanos(self : GnssClock) -> Double {
  let value = m_gnss_clock__bias_uncertainty_nanos.invoke_f64_0(self.0)
  value
}

///|
let m_gnss_clock__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssClock", b"describeContents", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/GnssClock#describeContents()>
pub fn GnssClock::describe_contents(self : GnssClock) -> Int32 {
  let value = m_gnss_clock__describe_contents.invoke_i32_0(self.0)
  value
}

///|
let m_gnss_clock__drift_nanos_per_second : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssClock", b"getDriftNanosPerSecond", b"()D", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/GnssClock#getDriftNanosPerSecond()>
pub fn GnssClock::drift_nanos_per_second(self : GnssClock) -> Double {
  let value = m_gnss_clock__drift_nanos_per_second.invoke_f64_0(self.0)
  value
}

///|
let m_gnss_clock__drift_uncertainty_nanos_per_second : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssClock", b"getDriftUncertaintyNanosPerSecond", b"()D", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/GnssClock#getDriftUncertaintyNanosPerSecond()>
pub fn GnssClock::drift_uncertainty_nanos_per_second(
  self : GnssClock,
) -> Double {
  let value = m_gnss_clock__drift_uncertainty_nanos_per_second.invoke_f64_0(
    self.0,
  )
  value
}

///|
let m_gnss_clock__elapsed_realtime_nanos : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssClock", b"getElapsedRealtimeNanos", b"()J", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssClock#getElapsedRealtimeNanos()>
pub fn GnssClock::elapsed_realtime_nanos(
  self : GnssClock,
) -> Int64 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_gnss_clock__elapsed_realtime_nanos.invoke_i64_0(self.0)
  value
}

///|
pub fn GnssClock::elapsed_realtime_nanos_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_gnss_clock__elapsed_realtime_uncertainty_nanos : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssClock", b"getElapsedRealtimeUncertaintyNanos", b"()D", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssClock#getElapsedRealtimeUncertaintyNanos()>
pub fn GnssClock::elapsed_realtime_uncertainty_nanos(
  self : GnssClock,
) -> Double raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_gnss_clock__elapsed_realtime_uncertainty_nanos.invoke_f64_0(
    self.0,
  )
  value
}

///|
pub fn GnssClock::elapsed_realtime_uncertainty_nanos_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_gnss_clock__full_bias_nanos : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssClock", b"getFullBiasNanos", b"()J", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/GnssClock#getFullBiasNanos()>
pub fn GnssClock::full_bias_nanos(self : GnssClock) -> Int64 {
  let value = m_gnss_clock__full_bias_nanos.invoke_i64_0(self.0)
  value
}

///|
let m_gnss_clock__hardware_clock_discontinuity_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssClock", b"getHardwareClockDiscontinuityCount", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/GnssClock#getHardwareClockDiscontinuityCount()>
pub fn GnssClock::hardware_clock_discontinuity_count(self : GnssClock) -> Int32 {
  let value = m_gnss_clock__hardware_clock_discontinuity_count.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_gnss_clock__has_bias_nanos : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssClock", b"hasBiasNanos", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/GnssClock#hasBiasNanos()>
pub fn GnssClock::has_bias_nanos(self : GnssClock) -> Bool {
  let value = m_gnss_clock__has_bias_nanos.invoke_bool_0(self.0)
  value
}

///|
let m_gnss_clock__has_bias_uncertainty_nanos : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssClock", b"hasBiasUncertaintyNanos", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/GnssClock#hasBiasUncertaintyNanos()>
pub fn GnssClock::has_bias_uncertainty_nanos(self : GnssClock) -> Bool {
  let value = m_gnss_clock__has_bias_uncertainty_nanos.invoke_bool_0(self.0)
  value
}

///|
let m_gnss_clock__has_drift_nanos_per_second : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssClock", b"hasDriftNanosPerSecond", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/GnssClock#hasDriftNanosPerSecond()>
pub fn GnssClock::has_drift_nanos_per_second(self : GnssClock) -> Bool {
  let value = m_gnss_clock__has_drift_nanos_per_second.invoke_bool_0(self.0)
  value
}

///|
let m_gnss_clock__has_drift_uncertainty_nanos_per_second : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssClock", b"hasDriftUncertaintyNanosPerSecond", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/GnssClock#hasDriftUncertaintyNanosPerSecond()>
pub fn GnssClock::has_drift_uncertainty_nanos_per_second(
  self : GnssClock,
) -> Bool {
  let value = m_gnss_clock__has_drift_uncertainty_nanos_per_second.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_gnss_clock__has_elapsed_realtime_nanos : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssClock", b"hasElapsedRealtimeNanos", b"()Z", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssClock#hasElapsedRealtimeNanos()>
pub fn GnssClock::has_elapsed_realtime_nanos(
  self : GnssClock,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_gnss_clock__has_elapsed_realtime_nanos.invoke_bool_0(self.0)
  value
}

///|
pub fn GnssClock::has_elapsed_realtime_nanos_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_gnss_clock__has_elapsed_realtime_uncertainty_nanos : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssClock", b"hasElapsedRealtimeUncertaintyNanos", b"()Z", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssClock#hasElapsedRealtimeUncertaintyNanos()>
pub fn GnssClock::has_elapsed_realtime_uncertainty_nanos(
  self : GnssClock,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_gnss_clock__has_elapsed_realtime_uncertainty_nanos.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn GnssClock::has_elapsed_realtime_uncertainty_nanos_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_gnss_clock__has_full_bias_nanos : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssClock", b"hasFullBiasNanos", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/GnssClock#hasFullBiasNanos()>
pub fn GnssClock::has_full_bias_nanos(self : GnssClock) -> Bool {
  let value = m_gnss_clock__has_full_bias_nanos.invoke_bool_0(self.0)
  value
}

///|
let m_gnss_clock__has_leap_second : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssClock", b"hasLeapSecond", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/GnssClock#hasLeapSecond()>
pub fn GnssClock::has_leap_second(self : GnssClock) -> Bool {
  let value = m_gnss_clock__has_leap_second.invoke_bool_0(self.0)
  value
}

///|
let m_gnss_clock__has_reference_carrier_frequency_hz_for_isb : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssClock", b"hasReferenceCarrierFrequencyHzForIsb", b"()Z",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssClock#hasReferenceCarrierFrequencyHzForIsb()>
pub fn GnssClock::has_reference_carrier_frequency_hz_for_isb(
  self : GnssClock,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_gnss_clock__has_reference_carrier_frequency_hz_for_isb.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn GnssClock::has_reference_carrier_frequency_hz_for_isb_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_gnss_clock__has_reference_code_type_for_isb : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssClock", b"hasReferenceCodeTypeForIsb", b"()Z", false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssClock#hasReferenceCodeTypeForIsb()>
pub fn GnssClock::has_reference_code_type_for_isb(
  self : GnssClock,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_gnss_clock__has_reference_code_type_for_isb.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn GnssClock::has_reference_code_type_for_isb_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_gnss_clock__has_reference_constellation_type_for_isb : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssClock", b"hasReferenceConstellationTypeForIsb", b"()Z",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssClock#hasReferenceConstellationTypeForIsb()>
pub fn GnssClock::has_reference_constellation_type_for_isb(
  self : GnssClock,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_gnss_clock__has_reference_constellation_type_for_isb.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn GnssClock::has_reference_constellation_type_for_isb_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_gnss_clock__has_time_uncertainty_nanos : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssClock", b"hasTimeUncertaintyNanos", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/GnssClock#hasTimeUncertaintyNanos()>
pub fn GnssClock::has_time_uncertainty_nanos(self : GnssClock) -> Bool {
  let value = m_gnss_clock__has_time_uncertainty_nanos.invoke_bool_0(self.0)
  value
}

///|
let m_gnss_clock__leap_second : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssClock", b"getLeapSecond", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/GnssClock#getLeapSecond()>
pub fn GnssClock::leap_second(self : GnssClock) -> Int32 {
  let value = m_gnss_clock__leap_second.invoke_i32_0(self.0)
  value
}

///|
let m_gnss_clock__reference_carrier_frequency_hz_for_isb : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssClock", b"getReferenceCarrierFrequencyHzForIsb", b"()D",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssClock#getReferenceCarrierFrequencyHzForIsb()>
pub fn GnssClock::reference_carrier_frequency_hz_for_isb(
  self : GnssClock,
) -> Double raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_gnss_clock__reference_carrier_frequency_hz_for_isb.invoke_f64_0(
    self.0,
  )
  value
}

///|
pub fn GnssClock::reference_carrier_frequency_hz_for_isb_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_gnss_clock__reference_code_type_for_isb : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssClock", b"getReferenceCodeTypeForIsb", b"()Ljava/lang/String;",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssClock#getReferenceCodeTypeForIsb()>
pub fn GnssClock::reference_code_type_for_isb(
  self : GnssClock,
) -> String raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_gnss_clock__reference_code_type_for_isb.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
pub fn GnssClock::reference_code_type_for_isb_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_gnss_clock__reference_constellation_type_for_isb : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssClock", b"getReferenceConstellationTypeForIsb", b"()I",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssClock#getReferenceConstellationTypeForIsb()>
pub fn GnssClock::reference_constellation_type_for_isb(
  self : GnssClock,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_gnss_clock__reference_constellation_type_for_isb.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn GnssClock::reference_constellation_type_for_isb_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_gnss_clock__time_nanos : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssClock", b"getTimeNanos", b"()J", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/GnssClock#getTimeNanos()>
pub fn GnssClock::time_nanos(self : GnssClock) -> Int64 {
  let value = m_gnss_clock__time_nanos.invoke_i64_0(self.0)
  value
}

///|
let m_gnss_clock__time_uncertainty_nanos : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssClock", b"getTimeUncertaintyNanos", b"()D", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/GnssClock#getTimeUncertaintyNanos()>
pub fn GnssClock::time_uncertainty_nanos(self : GnssClock) -> Double {
  let value = m_gnss_clock__time_uncertainty_nanos.invoke_f64_0(self.0)
  value
}

///|
let m_gnss_clock__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssClock", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/GnssClock#toString()>
pub fn GnssClock::to_string_(self : GnssClock) -> String? {
  let value = m_gnss_clock__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_gnss_clock__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssClock", b"writeToParcel", b"(Landroid/os/Parcel;I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/GnssClock#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] GnssClock::write_to_parcel(
  self : GnssClock,
  parcel : T,
  flags : Int32,
) -> Unit {
  m_gnss_clock__write_to_parcel.invoke_void_obj_i32(
    self.0,
    parcel.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] GnssClock::cast(obj : T) -> GnssClock? {
  @JniRuntime.cast(obj.as_jobject())
}
