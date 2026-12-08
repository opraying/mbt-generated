///|
/// Docs: <https://developer.android.com/reference/android/location/GnssMeasurement>
/// java: android.location.GnssMeasurement
pub struct GnssMeasurement(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for GnssMeasurement with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for GnssMeasurement with fn from_jobject(obj) {
  GnssMeasurement(obj)
}

///|
pub impl @JniRuntime.JavaObject for GnssMeasurement with fn static_class_name() {
  Some(b"android/location/GnssMeasurement")
}

///|
pub impl Eq for GnssMeasurement with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for GnssMeasurement with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for GnssMeasurement with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend GnssMeasurement with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend GnssMeasurement with Eq::{equal, not_equal}

///|
pub extend GnssMeasurement with Hash::{hash_combine, hash}

///|
pub extend GnssMeasurement with Show::{output, to_string}

///|
pub impl @debug.Debug for GnssMeasurement with fn to_repr(self) {
  @debug.Repr::opaque_(
    "GnssMeasurement",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend GnssMeasurement with @debug.Debug::{to_repr}

///|
pub(open) trait IsGnssMeasurement {
  fn as_gnss_measurement(Self) -> GnssMeasurement
}

///|
pub impl IsGnssMeasurement for GnssMeasurement with fn as_gnss_measurement(self) {
  self
}

///|
pub extend GnssMeasurement with IsGnssMeasurement::{as_gnss_measurement}

///|
pub impl @AndroidOs.IsParcelable for GnssMeasurement with fn as_parcelable(self) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend GnssMeasurement with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for GnssMeasurement with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend GnssMeasurement with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/location/GnssMeasurement#ADR_STATE_CYCLE_SLIP>
pub const GnssMeasurement_ADR_STATE_CYCLE_SLIP : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/location/GnssMeasurement#ADR_STATE_HALF_CYCLE_REPORTED>
pub const GnssMeasurement_ADR_STATE_HALF_CYCLE_REPORTED : Int32 = 16

///|
/// Docs: <https://developer.android.com/reference/android/location/GnssMeasurement#ADR_STATE_HALF_CYCLE_RESOLVED>
pub const GnssMeasurement_ADR_STATE_HALF_CYCLE_RESOLVED : Int32 = 8

///|
/// Docs: <https://developer.android.com/reference/android/location/GnssMeasurement#ADR_STATE_RESET>
pub const GnssMeasurement_ADR_STATE_RESET : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/location/GnssMeasurement#ADR_STATE_UNKNOWN>
pub const GnssMeasurement_ADR_STATE_UNKNOWN : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/location/GnssMeasurement#ADR_STATE_VALID>
pub const GnssMeasurement_ADR_STATE_VALID : Int32 = 1

///|
let f_gnss_measurement__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/location/GnssMeasurement", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/location/GnssMeasurement;>;
/// Docs: <https://developer.android.com/reference/android/location/GnssMeasurement#CREATOR>
pub fn GnssMeasurement::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] {
  match f_gnss_measurement__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
/// Docs: <https://developer.android.com/reference/android/location/GnssMeasurement#MULTIPATH_INDICATOR_DETECTED>
pub const GnssMeasurement_MULTIPATH_INDICATOR_DETECTED : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/location/GnssMeasurement#MULTIPATH_INDICATOR_NOT_DETECTED>
pub const GnssMeasurement_MULTIPATH_INDICATOR_NOT_DETECTED : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/location/GnssMeasurement#MULTIPATH_INDICATOR_UNKNOWN>
pub const GnssMeasurement_MULTIPATH_INDICATOR_UNKNOWN : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/location/GnssMeasurement#STATE_2ND_CODE_LOCK>
pub const GnssMeasurement_STATE_2ND_CODE_LOCK : Int32 = 65536

///|
/// Docs: <https://developer.android.com/reference/android/location/GnssMeasurement#STATE_BDS_D2_BIT_SYNC>
pub const GnssMeasurement_STATE_BDS_D2_BIT_SYNC : Int32 = 256

///|
/// Docs: <https://developer.android.com/reference/android/location/GnssMeasurement#STATE_BDS_D2_SUBFRAME_SYNC>
pub const GnssMeasurement_STATE_BDS_D2_SUBFRAME_SYNC : Int32 = 512

///|
/// Docs: <https://developer.android.com/reference/android/location/GnssMeasurement#STATE_BIT_SYNC>
pub const GnssMeasurement_STATE_BIT_SYNC : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/location/GnssMeasurement#STATE_CODE_LOCK>
pub const GnssMeasurement_STATE_CODE_LOCK : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/location/GnssMeasurement#STATE_GAL_E1BC_CODE_LOCK>
pub const GnssMeasurement_STATE_GAL_E1BC_CODE_LOCK : Int32 = 1024

///|
/// Docs: <https://developer.android.com/reference/android/location/GnssMeasurement#STATE_GAL_E1B_PAGE_SYNC>
pub const GnssMeasurement_STATE_GAL_E1B_PAGE_SYNC : Int32 = 4096

///|
/// Docs: <https://developer.android.com/reference/android/location/GnssMeasurement#STATE_GAL_E1C_2ND_CODE_LOCK>
pub const GnssMeasurement_STATE_GAL_E1C_2ND_CODE_LOCK : Int32 = 2048

///|
/// Docs: <https://developer.android.com/reference/android/location/GnssMeasurement#STATE_GLO_STRING_SYNC>
pub const GnssMeasurement_STATE_GLO_STRING_SYNC : Int32 = 64

///|
/// Docs: <https://developer.android.com/reference/android/location/GnssMeasurement#STATE_GLO_TOD_DECODED>
pub const GnssMeasurement_STATE_GLO_TOD_DECODED : Int32 = 128

///|
/// Docs: <https://developer.android.com/reference/android/location/GnssMeasurement#STATE_GLO_TOD_KNOWN>
pub const GnssMeasurement_STATE_GLO_TOD_KNOWN : Int32 = 32768

///|
/// Docs: <https://developer.android.com/reference/android/location/GnssMeasurement#STATE_MSEC_AMBIGUOUS>
pub const GnssMeasurement_STATE_MSEC_AMBIGUOUS : Int32 = 16

///|
/// Docs: <https://developer.android.com/reference/android/location/GnssMeasurement#STATE_SBAS_SYNC>
pub const GnssMeasurement_STATE_SBAS_SYNC : Int32 = 8192

///|
/// Docs: <https://developer.android.com/reference/android/location/GnssMeasurement#STATE_SUBFRAME_SYNC>
pub const GnssMeasurement_STATE_SUBFRAME_SYNC : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/location/GnssMeasurement#STATE_SYMBOL_SYNC>
pub const GnssMeasurement_STATE_SYMBOL_SYNC : Int32 = 32

///|
/// Docs: <https://developer.android.com/reference/android/location/GnssMeasurement#STATE_TOW_DECODED>
pub const GnssMeasurement_STATE_TOW_DECODED : Int32 = 8

///|
/// Docs: <https://developer.android.com/reference/android/location/GnssMeasurement#STATE_TOW_KNOWN>
pub const GnssMeasurement_STATE_TOW_KNOWN : Int32 = 16384

///|
/// Docs: <https://developer.android.com/reference/android/location/GnssMeasurement#STATE_UNKNOWN>
pub const GnssMeasurement_STATE_UNKNOWN : Int32 = 0

///|
let m_gnss_measurement__accumulated_delta_range_meters : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssMeasurement", b"getAccumulatedDeltaRangeMeters", b"()D",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/GnssMeasurement#getAccumulatedDeltaRangeMeters()>
pub fn GnssMeasurement::accumulated_delta_range_meters(
  self : GnssMeasurement,
) -> Double {
  let value = m_gnss_measurement__accumulated_delta_range_meters.invoke_f64_0(
    self.0,
  )
  value
}

///|
let m_gnss_measurement__accumulated_delta_range_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssMeasurement", b"getAccumulatedDeltaRangeState", b"()I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/GnssMeasurement#getAccumulatedDeltaRangeState()>
pub fn GnssMeasurement::accumulated_delta_range_state(
  self : GnssMeasurement,
) -> Int32 {
  let value = m_gnss_measurement__accumulated_delta_range_state.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_gnss_measurement__accumulated_delta_range_uncertainty_meters : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssMeasurement", b"getAccumulatedDeltaRangeUncertaintyMeters",
  b"()D", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/GnssMeasurement#getAccumulatedDeltaRangeUncertaintyMeters()>
pub fn GnssMeasurement::accumulated_delta_range_uncertainty_meters(
  self : GnssMeasurement,
) -> Double {
  let value = m_gnss_measurement__accumulated_delta_range_uncertainty_meters.invoke_f64_0(
    self.0,
  )
  value
}

///|
let m_gnss_measurement__automatic_gain_control_level_db : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssMeasurement", b"getAutomaticGainControlLevelDb", b"()D",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/GnssMeasurement#getAutomaticGainControlLevelDb()>
pub fn GnssMeasurement::automatic_gain_control_level_db(
  self : GnssMeasurement,
) -> Double {
  let value = m_gnss_measurement__automatic_gain_control_level_db.invoke_f64_0(
    self.0,
  )
  value
}

///|
let m_gnss_measurement__baseband_cn0db_hz : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssMeasurement", b"getBasebandCn0DbHz", b"()D", false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssMeasurement#getBasebandCn0DbHz()>
pub fn GnssMeasurement::baseband_cn0db_hz(
  self : GnssMeasurement,
) -> Double raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_gnss_measurement__baseband_cn0db_hz.invoke_f64_0(self.0)
  value
}

///|
pub fn GnssMeasurement::baseband_cn0db_hz_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_gnss_measurement__carrier_cycles : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssMeasurement", b"getCarrierCycles", b"()J", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/GnssMeasurement#getCarrierCycles()>
pub fn GnssMeasurement::carrier_cycles(self : GnssMeasurement) -> Int64 {
  let value = m_gnss_measurement__carrier_cycles.invoke_i64_0(self.0)
  value
}

///|
let m_gnss_measurement__carrier_frequency_hz : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssMeasurement", b"getCarrierFrequencyHz", b"()F", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/GnssMeasurement#getCarrierFrequencyHz()>
pub fn GnssMeasurement::carrier_frequency_hz(self : GnssMeasurement) -> Float {
  let value = m_gnss_measurement__carrier_frequency_hz.invoke_f32_0(self.0)
  value
}

///|
let m_gnss_measurement__carrier_phase : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssMeasurement", b"getCarrierPhase", b"()D", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/GnssMeasurement#getCarrierPhase()>
pub fn GnssMeasurement::carrier_phase(self : GnssMeasurement) -> Double {
  let value = m_gnss_measurement__carrier_phase.invoke_f64_0(self.0)
  value
}

///|
let m_gnss_measurement__carrier_phase_uncertainty : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssMeasurement", b"getCarrierPhaseUncertainty", b"()D", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/GnssMeasurement#getCarrierPhaseUncertainty()>
pub fn GnssMeasurement::carrier_phase_uncertainty(
  self : GnssMeasurement,
) -> Double {
  let value = m_gnss_measurement__carrier_phase_uncertainty.invoke_f64_0(self.0)
  value
}

///|
let m_gnss_measurement__cn0db_hz : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssMeasurement", b"getCn0DbHz", b"()D", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/GnssMeasurement#getCn0DbHz()>
pub fn GnssMeasurement::cn0db_hz(self : GnssMeasurement) -> Double {
  let value = m_gnss_measurement__cn0db_hz.invoke_f64_0(self.0)
  value
}

///|
let m_gnss_measurement__code_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssMeasurement", b"getCodeType", b"()Ljava/lang/String;", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssMeasurement#getCodeType()>
pub fn GnssMeasurement::code_type(
  self : GnssMeasurement,
) -> String raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_gnss_measurement__code_type.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
pub fn GnssMeasurement::code_type_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_gnss_measurement__constellation_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssMeasurement", b"getConstellationType", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/GnssMeasurement#getConstellationType()>
pub fn GnssMeasurement::constellation_type(self : GnssMeasurement) -> Int32 {
  let value = m_gnss_measurement__constellation_type.invoke_i32_0(self.0)
  value
}

///|
let m_gnss_measurement__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssMeasurement", b"describeContents", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/GnssMeasurement#describeContents()>
pub fn GnssMeasurement::describe_contents(self : GnssMeasurement) -> Int32 {
  let value = m_gnss_measurement__describe_contents.invoke_i32_0(self.0)
  value
}

///|
let m_gnss_measurement__full_inter_signal_bias_nanos : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssMeasurement", b"getFullInterSignalBiasNanos", b"()D", false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssMeasurement#getFullInterSignalBiasNanos()>
pub fn GnssMeasurement::full_inter_signal_bias_nanos(
  self : GnssMeasurement,
) -> Double raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_gnss_measurement__full_inter_signal_bias_nanos.invoke_f64_0(
    self.0,
  )
  value
}

///|
pub fn GnssMeasurement::full_inter_signal_bias_nanos_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_gnss_measurement__full_inter_signal_bias_uncertainty_nanos : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssMeasurement", b"getFullInterSignalBiasUncertaintyNanos",
  b"()D", false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssMeasurement#getFullInterSignalBiasUncertaintyNanos()>
pub fn GnssMeasurement::full_inter_signal_bias_uncertainty_nanos(
  self : GnssMeasurement,
) -> Double raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_gnss_measurement__full_inter_signal_bias_uncertainty_nanos.invoke_f64_0(
    self.0,
  )
  value
}

///|
pub fn GnssMeasurement::full_inter_signal_bias_uncertainty_nanos_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_gnss_measurement__has_automatic_gain_control_level_db : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssMeasurement", b"hasAutomaticGainControlLevelDb", b"()Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/GnssMeasurement#hasAutomaticGainControlLevelDb()>
pub fn GnssMeasurement::has_automatic_gain_control_level_db(
  self : GnssMeasurement,
) -> Bool {
  let value = m_gnss_measurement__has_automatic_gain_control_level_db.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_gnss_measurement__has_baseband_cn0db_hz : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssMeasurement", b"hasBasebandCn0DbHz", b"()Z", false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssMeasurement#hasBasebandCn0DbHz()>
pub fn GnssMeasurement::has_baseband_cn0db_hz(
  self : GnssMeasurement,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_gnss_measurement__has_baseband_cn0db_hz.invoke_bool_0(self.0)
  value
}

///|
pub fn GnssMeasurement::has_baseband_cn0db_hz_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_gnss_measurement__has_carrier_cycles : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssMeasurement", b"hasCarrierCycles", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/GnssMeasurement#hasCarrierCycles()>
pub fn GnssMeasurement::has_carrier_cycles(self : GnssMeasurement) -> Bool {
  let value = m_gnss_measurement__has_carrier_cycles.invoke_bool_0(self.0)
  value
}

///|
let m_gnss_measurement__has_carrier_frequency_hz : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssMeasurement", b"hasCarrierFrequencyHz", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/GnssMeasurement#hasCarrierFrequencyHz()>
pub fn GnssMeasurement::has_carrier_frequency_hz(
  self : GnssMeasurement,
) -> Bool {
  let value = m_gnss_measurement__has_carrier_frequency_hz.invoke_bool_0(self.0)
  value
}

///|
let m_gnss_measurement__has_carrier_phase : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssMeasurement", b"hasCarrierPhase", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/GnssMeasurement#hasCarrierPhase()>
pub fn GnssMeasurement::has_carrier_phase(self : GnssMeasurement) -> Bool {
  let value = m_gnss_measurement__has_carrier_phase.invoke_bool_0(self.0)
  value
}

///|
let m_gnss_measurement__has_carrier_phase_uncertainty : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssMeasurement", b"hasCarrierPhaseUncertainty", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/GnssMeasurement#hasCarrierPhaseUncertainty()>
pub fn GnssMeasurement::has_carrier_phase_uncertainty(
  self : GnssMeasurement,
) -> Bool {
  let value = m_gnss_measurement__has_carrier_phase_uncertainty.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_gnss_measurement__has_code_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssMeasurement", b"hasCodeType", b"()Z", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssMeasurement#hasCodeType()>
pub fn GnssMeasurement::has_code_type(
  self : GnssMeasurement,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_gnss_measurement__has_code_type.invoke_bool_0(self.0)
  value
}

///|
pub fn GnssMeasurement::has_code_type_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_gnss_measurement__has_full_inter_signal_bias_nanos : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssMeasurement", b"hasFullInterSignalBiasNanos", b"()Z", false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssMeasurement#hasFullInterSignalBiasNanos()>
pub fn GnssMeasurement::has_full_inter_signal_bias_nanos(
  self : GnssMeasurement,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_gnss_measurement__has_full_inter_signal_bias_nanos.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn GnssMeasurement::has_full_inter_signal_bias_nanos_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_gnss_measurement__has_full_inter_signal_bias_uncertainty_nanos : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssMeasurement", b"hasFullInterSignalBiasUncertaintyNanos",
  b"()Z", false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssMeasurement#hasFullInterSignalBiasUncertaintyNanos()>
pub fn GnssMeasurement::has_full_inter_signal_bias_uncertainty_nanos(
  self : GnssMeasurement,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_gnss_measurement__has_full_inter_signal_bias_uncertainty_nanos.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn GnssMeasurement::has_full_inter_signal_bias_uncertainty_nanos_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_gnss_measurement__has_satellite_inter_signal_bias_nanos : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssMeasurement", b"hasSatelliteInterSignalBiasNanos", b"()Z",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssMeasurement#hasSatelliteInterSignalBiasNanos()>
pub fn GnssMeasurement::has_satellite_inter_signal_bias_nanos(
  self : GnssMeasurement,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_gnss_measurement__has_satellite_inter_signal_bias_nanos.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn GnssMeasurement::has_satellite_inter_signal_bias_nanos_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_gnss_measurement__has_satellite_inter_signal_bias_uncertainty_nanos : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssMeasurement", b"hasSatelliteInterSignalBiasUncertaintyNanos",
  b"()Z", false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssMeasurement#hasSatelliteInterSignalBiasUncertaintyNanos()>
pub fn GnssMeasurement::has_satellite_inter_signal_bias_uncertainty_nanos(
  self : GnssMeasurement,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_gnss_measurement__has_satellite_inter_signal_bias_uncertainty_nanos.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn GnssMeasurement::has_satellite_inter_signal_bias_uncertainty_nanos_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_gnss_measurement__has_snr_in_db : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssMeasurement", b"hasSnrInDb", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/GnssMeasurement#hasSnrInDb()>
pub fn GnssMeasurement::has_snr_in_db(self : GnssMeasurement) -> Bool {
  let value = m_gnss_measurement__has_snr_in_db.invoke_bool_0(self.0)
  value
}

///|
let m_gnss_measurement__multipath_indicator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssMeasurement", b"getMultipathIndicator", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/GnssMeasurement#getMultipathIndicator()>
pub fn GnssMeasurement::multipath_indicator(self : GnssMeasurement) -> Int32 {
  let value = m_gnss_measurement__multipath_indicator.invoke_i32_0(self.0)
  value
}

///|
let m_gnss_measurement__pseudorange_rate_meters_per_second : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssMeasurement", b"getPseudorangeRateMetersPerSecond", b"()D",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/GnssMeasurement#getPseudorangeRateMetersPerSecond()>
pub fn GnssMeasurement::pseudorange_rate_meters_per_second(
  self : GnssMeasurement,
) -> Double {
  let value = m_gnss_measurement__pseudorange_rate_meters_per_second.invoke_f64_0(
    self.0,
  )
  value
}

///|
let m_gnss_measurement__pseudorange_rate_uncertainty_meters_per_second : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssMeasurement", b"getPseudorangeRateUncertaintyMetersPerSecond",
  b"()D", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/GnssMeasurement#getPseudorangeRateUncertaintyMetersPerSecond()>
pub fn GnssMeasurement::pseudorange_rate_uncertainty_meters_per_second(
  self : GnssMeasurement,
) -> Double {
  let value = m_gnss_measurement__pseudorange_rate_uncertainty_meters_per_second.invoke_f64_0(
    self.0,
  )
  value
}

///|
let m_gnss_measurement__received_sv_time_nanos : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssMeasurement", b"getReceivedSvTimeNanos", b"()J", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/GnssMeasurement#getReceivedSvTimeNanos()>
pub fn GnssMeasurement::received_sv_time_nanos(self : GnssMeasurement) -> Int64 {
  let value = m_gnss_measurement__received_sv_time_nanos.invoke_i64_0(self.0)
  value
}

///|
let m_gnss_measurement__received_sv_time_uncertainty_nanos : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssMeasurement", b"getReceivedSvTimeUncertaintyNanos", b"()J",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/GnssMeasurement#getReceivedSvTimeUncertaintyNanos()>
pub fn GnssMeasurement::received_sv_time_uncertainty_nanos(
  self : GnssMeasurement,
) -> Int64 {
  let value = m_gnss_measurement__received_sv_time_uncertainty_nanos.invoke_i64_0(
    self.0,
  )
  value
}

///|
let m_gnss_measurement__satellite_inter_signal_bias_nanos : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssMeasurement", b"getSatelliteInterSignalBiasNanos", b"()D",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssMeasurement#getSatelliteInterSignalBiasNanos()>
pub fn GnssMeasurement::satellite_inter_signal_bias_nanos(
  self : GnssMeasurement,
) -> Double raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_gnss_measurement__satellite_inter_signal_bias_nanos.invoke_f64_0(
    self.0,
  )
  value
}

///|
pub fn GnssMeasurement::satellite_inter_signal_bias_nanos_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_gnss_measurement__satellite_inter_signal_bias_uncertainty_nanos : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssMeasurement", b"getSatelliteInterSignalBiasUncertaintyNanos",
  b"()D", false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssMeasurement#getSatelliteInterSignalBiasUncertaintyNanos()>
pub fn GnssMeasurement::satellite_inter_signal_bias_uncertainty_nanos(
  self : GnssMeasurement,
) -> Double raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_gnss_measurement__satellite_inter_signal_bias_uncertainty_nanos.invoke_f64_0(
    self.0,
  )
  value
}

///|
pub fn GnssMeasurement::satellite_inter_signal_bias_uncertainty_nanos_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_gnss_measurement__snr_in_db : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssMeasurement", b"getSnrInDb", b"()D", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/GnssMeasurement#getSnrInDb()>
pub fn GnssMeasurement::snr_in_db(self : GnssMeasurement) -> Double {
  let value = m_gnss_measurement__snr_in_db.invoke_f64_0(self.0)
  value
}

///|
let m_gnss_measurement__state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssMeasurement", b"getState", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/GnssMeasurement#getState()>
pub fn GnssMeasurement::state(self : GnssMeasurement) -> Int32 {
  let value = m_gnss_measurement__state.invoke_i32_0(self.0)
  value
}

///|
let m_gnss_measurement__svid : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssMeasurement", b"getSvid", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/GnssMeasurement#getSvid()>
pub fn GnssMeasurement::svid(self : GnssMeasurement) -> Int32 {
  let value = m_gnss_measurement__svid.invoke_i32_0(self.0)
  value
}

///|
let m_gnss_measurement__time_offset_nanos : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssMeasurement", b"getTimeOffsetNanos", b"()D", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/GnssMeasurement#getTimeOffsetNanos()>
pub fn GnssMeasurement::time_offset_nanos(self : GnssMeasurement) -> Double {
  let value = m_gnss_measurement__time_offset_nanos.invoke_f64_0(self.0)
  value
}

///|
let m_gnss_measurement__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssMeasurement", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/GnssMeasurement#toString()>
pub fn GnssMeasurement::to_string_(self : GnssMeasurement) -> String? {
  let value = m_gnss_measurement__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_gnss_measurement__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssMeasurement", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/GnssMeasurement#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] GnssMeasurement::write_to_parcel(
  self : GnssMeasurement,
  parcel : T,
  flags : Int32,
) -> Unit {
  m_gnss_measurement__write_to_parcel.invoke_void_obj_i32(
    self.0,
    parcel.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] GnssMeasurement::cast(
  obj : T,
) -> GnssMeasurement? {
  @JniRuntime.cast(obj.as_jobject())
}
