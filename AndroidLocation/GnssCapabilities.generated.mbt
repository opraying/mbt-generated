///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssCapabilities>
/// java: android.location.GnssCapabilities
pub struct GnssCapabilities(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for GnssCapabilities with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for GnssCapabilities with fn from_jobject(obj) {
  GnssCapabilities(obj)
}

///|
pub impl @JniRuntime.JavaObject for GnssCapabilities with fn static_class_name() {
  Some(b"android/location/GnssCapabilities")
}

///|
pub impl Eq for GnssCapabilities with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for GnssCapabilities with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for GnssCapabilities with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend GnssCapabilities with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend GnssCapabilities with Eq::{equal, not_equal}

///|
pub extend GnssCapabilities with Hash::{hash_combine, hash}

///|
pub extend GnssCapabilities with Show::{output, to_string}

///|
pub impl @debug.Debug for GnssCapabilities with fn to_repr(self) {
  @debug.Repr::opaque_(
    "GnssCapabilities",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend GnssCapabilities with @debug.Debug::{to_repr}

///|
pub(open) trait IsGnssCapabilities {
  fn as_gnss_capabilities(Self) -> GnssCapabilities
}

///|
pub impl IsGnssCapabilities for GnssCapabilities with fn as_gnss_capabilities(
  self,
) {
  self
}

///|
pub extend GnssCapabilities with IsGnssCapabilities::{as_gnss_capabilities}

///|
pub impl @AndroidOs.IsParcelable for GnssCapabilities with fn as_parcelable(
  self,
) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend GnssCapabilities with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for GnssCapabilities with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend GnssCapabilities with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/location/GnssCapabilities#CAPABILITY_SUPPORTED>
pub const GnssCapabilities_CAPABILITY_SUPPORTED : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/location/GnssCapabilities#CAPABILITY_UNKNOWN>
pub const GnssCapabilities_CAPABILITY_UNKNOWN : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/location/GnssCapabilities#CAPABILITY_UNSUPPORTED>
pub const GnssCapabilities_CAPABILITY_UNSUPPORTED : Int32 = 2

///|
let f_gnss_capabilities__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/location/GnssCapabilities", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/location/GnssCapabilities;>;
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssCapabilities#CREATOR>
pub fn GnssCapabilities::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  match f_gnss_capabilities__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
pub fn GnssCapabilities::creator_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_gnss_capabilities__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssCapabilities", b"describeContents", b"()I", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssCapabilities#describeContents()>
pub fn GnssCapabilities::describe_contents(
  self : GnssCapabilities,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_gnss_capabilities__describe_contents.invoke_i32_0(self.0)
  value
}

///|
pub fn GnssCapabilities::describe_contents_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_gnss_capabilities__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssCapabilities", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssCapabilities#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] GnssCapabilities::equals(
  self : GnssCapabilities,
  o : T,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_gnss_capabilities__equals.invoke_bool_obj(
    self.0,
    o.as_object().as_jobject(),
  )
  value
}

///|
pub fn GnssCapabilities::equals_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_gnss_capabilities__gnss_signal_types : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssCapabilities", b"getGnssSignalTypes", b"()Ljava/util/List;",
  false,
)

///|
/// signature: ()Ljava/util/List<Landroid/location/GnssSignalType;>;
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssCapabilities#getGnssSignalTypes()>
pub fn GnssCapabilities::gnss_signal_types(
  self : GnssCapabilities,
) -> @JavaUtil.List[GnssSignalType] raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_gnss_capabilities__gnss_signal_types.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
pub fn GnssCapabilities::gnss_signal_types_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_gnss_capabilities__has_accumulated_delta_range : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssCapabilities", b"hasAccumulatedDeltaRange", b"()I", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssCapabilities#hasAccumulatedDeltaRange()>
pub fn GnssCapabilities::has_accumulated_delta_range(
  self : GnssCapabilities,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_gnss_capabilities__has_accumulated_delta_range.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn GnssCapabilities::has_accumulated_delta_range_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_gnss_capabilities__has_antenna_info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssCapabilities", b"hasAntennaInfo", b"()Z", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssCapabilities#hasAntennaInfo()>
pub fn GnssCapabilities::has_antenna_info(
  self : GnssCapabilities,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_gnss_capabilities__has_antenna_info.invoke_bool_0(self.0)
  value
}

///|
pub fn GnssCapabilities::has_antenna_info_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_gnss_capabilities__has_geofencing : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssCapabilities", b"hasGeofencing", b"()Z", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssCapabilities#hasGeofencing()>
pub fn GnssCapabilities::has_geofencing(
  self : GnssCapabilities,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_gnss_capabilities__has_geofencing.invoke_bool_0(self.0)
  value
}

///|
pub fn GnssCapabilities::has_geofencing_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_gnss_capabilities__has_gnss_antenna_info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssCapabilities", b"hasGnssAntennaInfo", b"()Z", false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssCapabilities#hasGnssAntennaInfo()>
pub fn GnssCapabilities::has_gnss_antenna_info(
  self : GnssCapabilities,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_gnss_capabilities__has_gnss_antenna_info.invoke_bool_0(self.0)
  value
}

///|
pub fn GnssCapabilities::has_gnss_antenna_info_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_gnss_capabilities__has_low_power_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssCapabilities", b"hasLowPowerMode", b"()Z", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssCapabilities#hasLowPowerMode()>
pub fn GnssCapabilities::has_low_power_mode(
  self : GnssCapabilities,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_gnss_capabilities__has_low_power_mode.invoke_bool_0(self.0)
  value
}

///|
pub fn GnssCapabilities::has_low_power_mode_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_gnss_capabilities__has_measurement_corrections : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssCapabilities", b"hasMeasurementCorrections", b"()Z", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssCapabilities#hasMeasurementCorrections()>
pub fn GnssCapabilities::has_measurement_corrections(
  self : GnssCapabilities,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_gnss_capabilities__has_measurement_corrections.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn GnssCapabilities::has_measurement_corrections_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_gnss_capabilities__has_measurement_corrections_excess_path_length : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssCapabilities", b"hasMeasurementCorrectionsExcessPathLength",
  b"()Z", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssCapabilities#hasMeasurementCorrectionsExcessPathLength()>
pub fn GnssCapabilities::has_measurement_corrections_excess_path_length(
  self : GnssCapabilities,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_gnss_capabilities__has_measurement_corrections_excess_path_length.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn GnssCapabilities::has_measurement_corrections_excess_path_length_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_gnss_capabilities__has_measurement_corrections_for_driving : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssCapabilities", b"hasMeasurementCorrectionsForDriving", b"()Z",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssCapabilities#hasMeasurementCorrectionsForDriving()>
pub fn GnssCapabilities::has_measurement_corrections_for_driving(
  self : GnssCapabilities,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_gnss_capabilities__has_measurement_corrections_for_driving.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn GnssCapabilities::has_measurement_corrections_for_driving_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_gnss_capabilities__has_measurement_corrections_los_sats : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssCapabilities", b"hasMeasurementCorrectionsLosSats", b"()Z",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssCapabilities#hasMeasurementCorrectionsLosSats()>
pub fn GnssCapabilities::has_measurement_corrections_los_sats(
  self : GnssCapabilities,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_gnss_capabilities__has_measurement_corrections_los_sats.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn GnssCapabilities::has_measurement_corrections_los_sats_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_gnss_capabilities__has_measurement_corrections_reflecting_plane : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssCapabilities", b"hasMeasurementCorrectionsReflectingPlane",
  b"()Z", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssCapabilities#hasMeasurementCorrectionsReflectingPlane()>
pub fn GnssCapabilities::has_measurement_corrections_reflecting_plane(
  self : GnssCapabilities,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_gnss_capabilities__has_measurement_corrections_reflecting_plane.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn GnssCapabilities::has_measurement_corrections_reflecting_plane_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_gnss_capabilities__has_measurement_correlation_vectors : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssCapabilities", b"hasMeasurementCorrelationVectors", b"()Z",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssCapabilities#hasMeasurementCorrelationVectors()>
pub fn GnssCapabilities::has_measurement_correlation_vectors(
  self : GnssCapabilities,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_gnss_capabilities__has_measurement_correlation_vectors.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn GnssCapabilities::has_measurement_correlation_vectors_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_gnss_capabilities__has_measurements : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssCapabilities", b"hasMeasurements", b"()Z", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssCapabilities#hasMeasurements()>
pub fn GnssCapabilities::has_measurements(
  self : GnssCapabilities,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_gnss_capabilities__has_measurements.invoke_bool_0(self.0)
  value
}

///|
pub fn GnssCapabilities::has_measurements_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_gnss_capabilities__has_msa : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssCapabilities", b"hasMsa", b"()Z", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssCapabilities#hasMsa()>
pub fn GnssCapabilities::has_msa(
  self : GnssCapabilities,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_gnss_capabilities__has_msa.invoke_bool_0(self.0)
  value
}

///|
pub fn GnssCapabilities::has_msa_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_gnss_capabilities__has_msb : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssCapabilities", b"hasMsb", b"()Z", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssCapabilities#hasMsb()>
pub fn GnssCapabilities::has_msb(
  self : GnssCapabilities,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_gnss_capabilities__has_msb.invoke_bool_0(self.0)
  value
}

///|
pub fn GnssCapabilities::has_msb_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_gnss_capabilities__has_navigation_messages : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssCapabilities", b"hasNavigationMessages", b"()Z", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssCapabilities#hasNavigationMessages()>
pub fn GnssCapabilities::has_navigation_messages(
  self : GnssCapabilities,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_gnss_capabilities__has_navigation_messages.invoke_bool_0(self.0)
  value
}

///|
pub fn GnssCapabilities::has_navigation_messages_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_gnss_capabilities__has_on_demand_time : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssCapabilities", b"hasOnDemandTime", b"()Z", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssCapabilities#hasOnDemandTime()>
pub fn GnssCapabilities::has_on_demand_time(
  self : GnssCapabilities,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_gnss_capabilities__has_on_demand_time.invoke_bool_0(self.0)
  value
}

///|
pub fn GnssCapabilities::has_on_demand_time_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_gnss_capabilities__has_power_multiband_acquisition : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssCapabilities", b"hasPowerMultibandAcquisition", b"()Z",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssCapabilities#hasPowerMultibandAcquisition()>
pub fn GnssCapabilities::has_power_multiband_acquisition(
  self : GnssCapabilities,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_gnss_capabilities__has_power_multiband_acquisition.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn GnssCapabilities::has_power_multiband_acquisition_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_gnss_capabilities__has_power_multiband_tracking : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssCapabilities", b"hasPowerMultibandTracking", b"()Z", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssCapabilities#hasPowerMultibandTracking()>
pub fn GnssCapabilities::has_power_multiband_tracking(
  self : GnssCapabilities,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_gnss_capabilities__has_power_multiband_tracking.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn GnssCapabilities::has_power_multiband_tracking_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_gnss_capabilities__has_power_other_modes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssCapabilities", b"hasPowerOtherModes", b"()Z", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssCapabilities#hasPowerOtherModes()>
pub fn GnssCapabilities::has_power_other_modes(
  self : GnssCapabilities,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_gnss_capabilities__has_power_other_modes.invoke_bool_0(self.0)
  value
}

///|
pub fn GnssCapabilities::has_power_other_modes_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_gnss_capabilities__has_power_singleband_acquisition : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssCapabilities", b"hasPowerSinglebandAcquisition", b"()Z",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssCapabilities#hasPowerSinglebandAcquisition()>
pub fn GnssCapabilities::has_power_singleband_acquisition(
  self : GnssCapabilities,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_gnss_capabilities__has_power_singleband_acquisition.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn GnssCapabilities::has_power_singleband_acquisition_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_gnss_capabilities__has_power_singleband_tracking : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssCapabilities", b"hasPowerSinglebandTracking", b"()Z", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssCapabilities#hasPowerSinglebandTracking()>
pub fn GnssCapabilities::has_power_singleband_tracking(
  self : GnssCapabilities,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_gnss_capabilities__has_power_singleband_tracking.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn GnssCapabilities::has_power_singleband_tracking_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_gnss_capabilities__has_power_total : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssCapabilities", b"hasPowerTotal", b"()Z", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssCapabilities#hasPowerTotal()>
pub fn GnssCapabilities::has_power_total(
  self : GnssCapabilities,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_gnss_capabilities__has_power_total.invoke_bool_0(self.0)
  value
}

///|
pub fn GnssCapabilities::has_power_total_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_gnss_capabilities__has_satellite_blocklist : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssCapabilities", b"hasSatelliteBlocklist", b"()Z", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssCapabilities#hasSatelliteBlocklist()>
pub fn GnssCapabilities::has_satellite_blocklist(
  self : GnssCapabilities,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_gnss_capabilities__has_satellite_blocklist.invoke_bool_0(self.0)
  value
}

///|
pub fn GnssCapabilities::has_satellite_blocklist_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_gnss_capabilities__has_satellite_pvt : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssCapabilities", b"hasSatellitePvt", b"()Z", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssCapabilities#hasSatellitePvt()>
pub fn GnssCapabilities::has_satellite_pvt(
  self : GnssCapabilities,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_gnss_capabilities__has_satellite_pvt.invoke_bool_0(self.0)
  value
}

///|
pub fn GnssCapabilities::has_satellite_pvt_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_gnss_capabilities__has_scheduling : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssCapabilities", b"hasScheduling", b"()Z", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssCapabilities#hasScheduling()>
pub fn GnssCapabilities::has_scheduling(
  self : GnssCapabilities,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_gnss_capabilities__has_scheduling.invoke_bool_0(self.0)
  value
}

///|
pub fn GnssCapabilities::has_scheduling_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_gnss_capabilities__has_single_shot_fix : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssCapabilities", b"hasSingleShotFix", b"()Z", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssCapabilities#hasSingleShotFix()>
pub fn GnssCapabilities::has_single_shot_fix(
  self : GnssCapabilities,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_gnss_capabilities__has_single_shot_fix.invoke_bool_0(self.0)
  value
}

///|
pub fn GnssCapabilities::has_single_shot_fix_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_gnss_capabilities__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssCapabilities", b"hashCode", b"()I", false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssCapabilities#hashCode()>
pub fn GnssCapabilities::hash_code(
  self : GnssCapabilities,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_gnss_capabilities__hash_code.invoke_i32_0(self.0)
  value
}

///|
pub fn GnssCapabilities::hash_code_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_gnss_capabilities__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssCapabilities", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssCapabilities#toString()>
pub fn GnssCapabilities::to_string_(
  self : GnssCapabilities,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_gnss_capabilities__to_string_.invoke_string_0(self.0)
  value
}

///|
pub fn GnssCapabilities::to_string__available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_gnss_capabilities__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssCapabilities", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssCapabilities#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] GnssCapabilities::write_to_parcel(
  self : GnssCapabilities,
  parcel : T,
  flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  m_gnss_capabilities__write_to_parcel.invoke_void_obj_i32(
    self.0,
    parcel.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn GnssCapabilities::write_to_parcel_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
pub fn[T : @JniRuntime.JavaObject] GnssCapabilities::cast(
  obj : T,
) -> GnssCapabilities? {
  @JniRuntime.cast(obj.as_jobject())
}
