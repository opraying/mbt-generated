///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssCapabilities.Builder>
/// java: android.location.GnssCapabilities$Builder
pub struct GnssCapabilities_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for GnssCapabilities_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for GnssCapabilities_Builder with fn from_jobject(
  obj,
) {
  GnssCapabilities_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for GnssCapabilities_Builder with fn static_class_name() {
  Some(b"android/location/GnssCapabilities$Builder")
}

///|
pub impl Eq for GnssCapabilities_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for GnssCapabilities_Builder with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for GnssCapabilities_Builder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend GnssCapabilities_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend GnssCapabilities_Builder with Eq::{equal, not_equal}

///|
pub extend GnssCapabilities_Builder with Hash::{hash_combine, hash}

///|
pub extend GnssCapabilities_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for GnssCapabilities_Builder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "GnssCapabilities_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend GnssCapabilities_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsGnssCapabilities_Builder {
  fn as_gnss_capabilities_builder(Self) -> GnssCapabilities_Builder
}

///|
pub impl IsGnssCapabilities_Builder for GnssCapabilities_Builder with fn as_gnss_capabilities_builder(
  self,
) {
  self
}

///|
pub extend GnssCapabilities_Builder with IsGnssCapabilities_Builder::{
  as_gnss_capabilities_builder,
}

///|
pub impl @JavaLang.IsObject for GnssCapabilities_Builder with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend GnssCapabilities_Builder with @JavaLang.IsObject::{as_object}

///|
let m_gnss_capabilities_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssCapabilities$Builder", b"build", b"()Landroid/location/GnssCapabilities;",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssCapabilities.Builder#build()>
pub fn GnssCapabilities_Builder::build(
  self : GnssCapabilities_Builder,
) -> GnssCapabilities raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_gnss_capabilities_builder__build.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      GnssCapabilities::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => GnssCapabilities::from_jobject(obj)
  }
}

///|
pub fn GnssCapabilities_Builder::build_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_gnss_capabilities_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssCapabilities$Builder", b"<init>", b"()V", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssCapabilities.Builder#Builder()>
pub fn GnssCapabilities_Builder::new() -> GnssCapabilities_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let made = m_gnss_capabilities_builder__new.invoke_new_0()
  match made {
    Some(obj) => GnssCapabilities_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      GnssCapabilities_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn GnssCapabilities_Builder::new_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_gnss_capabilities_builder__new_gnss_capabilities : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssCapabilities$Builder", b"<init>", b"(Landroid/location/GnssCapabilities;)V",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssCapabilities.Builder#Builder(android.location.GnssCapabilities)>
pub fn[T : IsGnssCapabilities] GnssCapabilities_Builder::new_gnss_capabilities(
  capabilities : T,
) -> GnssCapabilities_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let made = m_gnss_capabilities_builder__new_gnss_capabilities.invoke_new_obj(
    capabilities.as_gnss_capabilities().as_jobject(),
  )
  match made {
    Some(obj) => GnssCapabilities_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      GnssCapabilities_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn GnssCapabilities_Builder::new_gnss_capabilities_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_gnss_capabilities_builder__set_gnss_signal_types : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssCapabilities$Builder", b"setGnssSignalTypes", b"(Ljava/util/List;)Landroid/location/GnssCapabilities$Builder;",
  false,
)

///|
/// signature: (Ljava/util/List<Landroid/location/GnssSignalType;>;)Landroid/location/GnssCapabilities$Builder;
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssCapabilities.Builder#setGnssSignalTypes(java.util.List)>
pub fn[T : @JavaUtil.IsList] GnssCapabilities_Builder::set_gnss_signal_types(
  self : GnssCapabilities_Builder,
  gnss_signal_types : T,
) -> GnssCapabilities_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_gnss_capabilities_builder__set_gnss_signal_types.invoke_obj_obj(
    self.0,
    gnss_signal_types.as_list().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      GnssCapabilities_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => GnssCapabilities_Builder::from_jobject(obj)
  }
}

///|
pub fn GnssCapabilities_Builder::set_gnss_signal_types_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_gnss_capabilities_builder__set_has_accumulated_delta_range : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssCapabilities$Builder", b"setHasAccumulatedDeltaRange", b"(I)Landroid/location/GnssCapabilities$Builder;",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssCapabilities.Builder#setHasAccumulatedDeltaRange(int)>
pub fn GnssCapabilities_Builder::set_has_accumulated_delta_range(
  self : GnssCapabilities_Builder,
  capable : Int32,
) -> GnssCapabilities_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_gnss_capabilities_builder__set_has_accumulated_delta_range.invoke_obj_i32(
    self.0,
    capable,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      GnssCapabilities_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => GnssCapabilities_Builder::from_jobject(obj)
  }
}

///|
pub fn GnssCapabilities_Builder::set_has_accumulated_delta_range_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_gnss_capabilities_builder__set_has_antenna_info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssCapabilities$Builder", b"setHasAntennaInfo", b"(Z)Landroid/location/GnssCapabilities$Builder;",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssCapabilities.Builder#setHasAntennaInfo(boolean)>
pub fn GnssCapabilities_Builder::set_has_antenna_info(
  self : GnssCapabilities_Builder,
  capable : Bool,
) -> GnssCapabilities_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_gnss_capabilities_builder__set_has_antenna_info.borrow_args(1)
  args.set_bool(0, capable)
  let value = m_gnss_capabilities_builder__set_has_antenna_info.invoke_obj(
    self.0,
    args,
  )
  m_gnss_capabilities_builder__set_has_antenna_info.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      GnssCapabilities_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => GnssCapabilities_Builder::from_jobject(obj)
  }
}

///|
pub fn GnssCapabilities_Builder::set_has_antenna_info_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_gnss_capabilities_builder__set_has_geofencing : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssCapabilities$Builder", b"setHasGeofencing", b"(Z)Landroid/location/GnssCapabilities$Builder;",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssCapabilities.Builder#setHasGeofencing(boolean)>
pub fn GnssCapabilities_Builder::set_has_geofencing(
  self : GnssCapabilities_Builder,
  capable : Bool,
) -> GnssCapabilities_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_gnss_capabilities_builder__set_has_geofencing.borrow_args(1)
  args.set_bool(0, capable)
  let value = m_gnss_capabilities_builder__set_has_geofencing.invoke_obj(
    self.0,
    args,
  )
  m_gnss_capabilities_builder__set_has_geofencing.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      GnssCapabilities_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => GnssCapabilities_Builder::from_jobject(obj)
  }
}

///|
pub fn GnssCapabilities_Builder::set_has_geofencing_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_gnss_capabilities_builder__set_has_low_power_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssCapabilities$Builder", b"setHasLowPowerMode", b"(Z)Landroid/location/GnssCapabilities$Builder;",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssCapabilities.Builder#setHasLowPowerMode(boolean)>
pub fn GnssCapabilities_Builder::set_has_low_power_mode(
  self : GnssCapabilities_Builder,
  capable : Bool,
) -> GnssCapabilities_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_gnss_capabilities_builder__set_has_low_power_mode.borrow_args(1)
  args.set_bool(0, capable)
  let value = m_gnss_capabilities_builder__set_has_low_power_mode.invoke_obj(
    self.0,
    args,
  )
  m_gnss_capabilities_builder__set_has_low_power_mode.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      GnssCapabilities_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => GnssCapabilities_Builder::from_jobject(obj)
  }
}

///|
pub fn GnssCapabilities_Builder::set_has_low_power_mode_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_gnss_capabilities_builder__set_has_measurement_corrections : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssCapabilities$Builder", b"setHasMeasurementCorrections",
  b"(Z)Landroid/location/GnssCapabilities$Builder;", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssCapabilities.Builder#setHasMeasurementCorrections(boolean)>
pub fn GnssCapabilities_Builder::set_has_measurement_corrections(
  self : GnssCapabilities_Builder,
  capable : Bool,
) -> GnssCapabilities_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_gnss_capabilities_builder__set_has_measurement_corrections.borrow_args(
    1,
  )
  args.set_bool(0, capable)
  let value = m_gnss_capabilities_builder__set_has_measurement_corrections.invoke_obj(
    self.0,
    args,
  )
  m_gnss_capabilities_builder__set_has_measurement_corrections.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      GnssCapabilities_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => GnssCapabilities_Builder::from_jobject(obj)
  }
}

///|
pub fn GnssCapabilities_Builder::set_has_measurement_corrections_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_gnss_capabilities_builder__set_has_measurement_corrections_excess_path_length : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssCapabilities$Builder", b"setHasMeasurementCorrectionsExcessPathLength",
  b"(Z)Landroid/location/GnssCapabilities$Builder;", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssCapabilities.Builder#setHasMeasurementCorrectionsExcessPathLength(boolean)>
pub fn GnssCapabilities_Builder::set_has_measurement_corrections_excess_path_length(
  self : GnssCapabilities_Builder,
  capable : Bool,
) -> GnssCapabilities_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_gnss_capabilities_builder__set_has_measurement_corrections_excess_path_length.borrow_args(
    1,
  )
  args.set_bool(0, capable)
  let value = m_gnss_capabilities_builder__set_has_measurement_corrections_excess_path_length.invoke_obj(
    self.0,
    args,
  )
  m_gnss_capabilities_builder__set_has_measurement_corrections_excess_path_length.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      GnssCapabilities_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => GnssCapabilities_Builder::from_jobject(obj)
  }
}

///|
pub fn GnssCapabilities_Builder::set_has_measurement_corrections_excess_path_length_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_gnss_capabilities_builder__set_has_measurement_corrections_for_driving : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssCapabilities$Builder", b"setHasMeasurementCorrectionsForDriving",
  b"(Z)Landroid/location/GnssCapabilities$Builder;", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssCapabilities.Builder#setHasMeasurementCorrectionsForDriving(boolean)>
pub fn GnssCapabilities_Builder::set_has_measurement_corrections_for_driving(
  self : GnssCapabilities_Builder,
  capable : Bool,
) -> GnssCapabilities_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_gnss_capabilities_builder__set_has_measurement_corrections_for_driving.borrow_args(
    1,
  )
  args.set_bool(0, capable)
  let value = m_gnss_capabilities_builder__set_has_measurement_corrections_for_driving.invoke_obj(
    self.0,
    args,
  )
  m_gnss_capabilities_builder__set_has_measurement_corrections_for_driving.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      GnssCapabilities_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => GnssCapabilities_Builder::from_jobject(obj)
  }
}

///|
pub fn GnssCapabilities_Builder::set_has_measurement_corrections_for_driving_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_gnss_capabilities_builder__set_has_measurement_corrections_los_sats : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssCapabilities$Builder", b"setHasMeasurementCorrectionsLosSats",
  b"(Z)Landroid/location/GnssCapabilities$Builder;", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssCapabilities.Builder#setHasMeasurementCorrectionsLosSats(boolean)>
pub fn GnssCapabilities_Builder::set_has_measurement_corrections_los_sats(
  self : GnssCapabilities_Builder,
  capable : Bool,
) -> GnssCapabilities_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_gnss_capabilities_builder__set_has_measurement_corrections_los_sats.borrow_args(
    1,
  )
  args.set_bool(0, capable)
  let value = m_gnss_capabilities_builder__set_has_measurement_corrections_los_sats.invoke_obj(
    self.0,
    args,
  )
  m_gnss_capabilities_builder__set_has_measurement_corrections_los_sats.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      GnssCapabilities_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => GnssCapabilities_Builder::from_jobject(obj)
  }
}

///|
pub fn GnssCapabilities_Builder::set_has_measurement_corrections_los_sats_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_gnss_capabilities_builder__set_has_measurement_corrections_reflecting_plane : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssCapabilities$Builder", b"setHasMeasurementCorrectionsReflectingPlane",
  b"(Z)Landroid/location/GnssCapabilities$Builder;", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssCapabilities.Builder#setHasMeasurementCorrectionsReflectingPlane(boolean)>
pub fn GnssCapabilities_Builder::set_has_measurement_corrections_reflecting_plane(
  self : GnssCapabilities_Builder,
  capable : Bool,
) -> GnssCapabilities_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_gnss_capabilities_builder__set_has_measurement_corrections_reflecting_plane.borrow_args(
    1,
  )
  args.set_bool(0, capable)
  let value = m_gnss_capabilities_builder__set_has_measurement_corrections_reflecting_plane.invoke_obj(
    self.0,
    args,
  )
  m_gnss_capabilities_builder__set_has_measurement_corrections_reflecting_plane.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      GnssCapabilities_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => GnssCapabilities_Builder::from_jobject(obj)
  }
}

///|
pub fn GnssCapabilities_Builder::set_has_measurement_corrections_reflecting_plane_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_gnss_capabilities_builder__set_has_measurement_correlation_vectors : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssCapabilities$Builder", b"setHasMeasurementCorrelationVectors",
  b"(Z)Landroid/location/GnssCapabilities$Builder;", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssCapabilities.Builder#setHasMeasurementCorrelationVectors(boolean)>
pub fn GnssCapabilities_Builder::set_has_measurement_correlation_vectors(
  self : GnssCapabilities_Builder,
  capable : Bool,
) -> GnssCapabilities_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_gnss_capabilities_builder__set_has_measurement_correlation_vectors.borrow_args(
    1,
  )
  args.set_bool(0, capable)
  let value = m_gnss_capabilities_builder__set_has_measurement_correlation_vectors.invoke_obj(
    self.0,
    args,
  )
  m_gnss_capabilities_builder__set_has_measurement_correlation_vectors.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      GnssCapabilities_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => GnssCapabilities_Builder::from_jobject(obj)
  }
}

///|
pub fn GnssCapabilities_Builder::set_has_measurement_correlation_vectors_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_gnss_capabilities_builder__set_has_measurements : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssCapabilities$Builder", b"setHasMeasurements", b"(Z)Landroid/location/GnssCapabilities$Builder;",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssCapabilities.Builder#setHasMeasurements(boolean)>
pub fn GnssCapabilities_Builder::set_has_measurements(
  self : GnssCapabilities_Builder,
  capable : Bool,
) -> GnssCapabilities_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_gnss_capabilities_builder__set_has_measurements.borrow_args(1)
  args.set_bool(0, capable)
  let value = m_gnss_capabilities_builder__set_has_measurements.invoke_obj(
    self.0,
    args,
  )
  m_gnss_capabilities_builder__set_has_measurements.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      GnssCapabilities_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => GnssCapabilities_Builder::from_jobject(obj)
  }
}

///|
pub fn GnssCapabilities_Builder::set_has_measurements_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_gnss_capabilities_builder__set_has_msa : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssCapabilities$Builder", b"setHasMsa", b"(Z)Landroid/location/GnssCapabilities$Builder;",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssCapabilities.Builder#setHasMsa(boolean)>
pub fn GnssCapabilities_Builder::set_has_msa(
  self : GnssCapabilities_Builder,
  capable : Bool,
) -> GnssCapabilities_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_gnss_capabilities_builder__set_has_msa.borrow_args(1)
  args.set_bool(0, capable)
  let value = m_gnss_capabilities_builder__set_has_msa.invoke_obj(self.0, args)
  m_gnss_capabilities_builder__set_has_msa.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      GnssCapabilities_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => GnssCapabilities_Builder::from_jobject(obj)
  }
}

///|
pub fn GnssCapabilities_Builder::set_has_msa_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_gnss_capabilities_builder__set_has_msb : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssCapabilities$Builder", b"setHasMsb", b"(Z)Landroid/location/GnssCapabilities$Builder;",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssCapabilities.Builder#setHasMsb(boolean)>
pub fn GnssCapabilities_Builder::set_has_msb(
  self : GnssCapabilities_Builder,
  capable : Bool,
) -> GnssCapabilities_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_gnss_capabilities_builder__set_has_msb.borrow_args(1)
  args.set_bool(0, capable)
  let value = m_gnss_capabilities_builder__set_has_msb.invoke_obj(self.0, args)
  m_gnss_capabilities_builder__set_has_msb.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      GnssCapabilities_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => GnssCapabilities_Builder::from_jobject(obj)
  }
}

///|
pub fn GnssCapabilities_Builder::set_has_msb_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_gnss_capabilities_builder__set_has_navigation_messages : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssCapabilities$Builder", b"setHasNavigationMessages", b"(Z)Landroid/location/GnssCapabilities$Builder;",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssCapabilities.Builder#setHasNavigationMessages(boolean)>
pub fn GnssCapabilities_Builder::set_has_navigation_messages(
  self : GnssCapabilities_Builder,
  capable : Bool,
) -> GnssCapabilities_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_gnss_capabilities_builder__set_has_navigation_messages.borrow_args(
    1,
  )
  args.set_bool(0, capable)
  let value = m_gnss_capabilities_builder__set_has_navigation_messages.invoke_obj(
    self.0,
    args,
  )
  m_gnss_capabilities_builder__set_has_navigation_messages.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      GnssCapabilities_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => GnssCapabilities_Builder::from_jobject(obj)
  }
}

///|
pub fn GnssCapabilities_Builder::set_has_navigation_messages_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_gnss_capabilities_builder__set_has_on_demand_time : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssCapabilities$Builder", b"setHasOnDemandTime", b"(Z)Landroid/location/GnssCapabilities$Builder;",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssCapabilities.Builder#setHasOnDemandTime(boolean)>
pub fn GnssCapabilities_Builder::set_has_on_demand_time(
  self : GnssCapabilities_Builder,
  capable : Bool,
) -> GnssCapabilities_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_gnss_capabilities_builder__set_has_on_demand_time.borrow_args(1)
  args.set_bool(0, capable)
  let value = m_gnss_capabilities_builder__set_has_on_demand_time.invoke_obj(
    self.0,
    args,
  )
  m_gnss_capabilities_builder__set_has_on_demand_time.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      GnssCapabilities_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => GnssCapabilities_Builder::from_jobject(obj)
  }
}

///|
pub fn GnssCapabilities_Builder::set_has_on_demand_time_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_gnss_capabilities_builder__set_has_power_multiband_acquisition : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssCapabilities$Builder", b"setHasPowerMultibandAcquisition",
  b"(Z)Landroid/location/GnssCapabilities$Builder;", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssCapabilities.Builder#setHasPowerMultibandAcquisition(boolean)>
pub fn GnssCapabilities_Builder::set_has_power_multiband_acquisition(
  self : GnssCapabilities_Builder,
  capable : Bool,
) -> GnssCapabilities_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_gnss_capabilities_builder__set_has_power_multiband_acquisition.borrow_args(
    1,
  )
  args.set_bool(0, capable)
  let value = m_gnss_capabilities_builder__set_has_power_multiband_acquisition.invoke_obj(
    self.0,
    args,
  )
  m_gnss_capabilities_builder__set_has_power_multiband_acquisition.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      GnssCapabilities_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => GnssCapabilities_Builder::from_jobject(obj)
  }
}

///|
pub fn GnssCapabilities_Builder::set_has_power_multiband_acquisition_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_gnss_capabilities_builder__set_has_power_multiband_tracking : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssCapabilities$Builder", b"setHasPowerMultibandTracking",
  b"(Z)Landroid/location/GnssCapabilities$Builder;", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssCapabilities.Builder#setHasPowerMultibandTracking(boolean)>
pub fn GnssCapabilities_Builder::set_has_power_multiband_tracking(
  self : GnssCapabilities_Builder,
  capable : Bool,
) -> GnssCapabilities_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_gnss_capabilities_builder__set_has_power_multiband_tracking.borrow_args(
    1,
  )
  args.set_bool(0, capable)
  let value = m_gnss_capabilities_builder__set_has_power_multiband_tracking.invoke_obj(
    self.0,
    args,
  )
  m_gnss_capabilities_builder__set_has_power_multiband_tracking.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      GnssCapabilities_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => GnssCapabilities_Builder::from_jobject(obj)
  }
}

///|
pub fn GnssCapabilities_Builder::set_has_power_multiband_tracking_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_gnss_capabilities_builder__set_has_power_other_modes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssCapabilities$Builder", b"setHasPowerOtherModes", b"(Z)Landroid/location/GnssCapabilities$Builder;",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssCapabilities.Builder#setHasPowerOtherModes(boolean)>
pub fn GnssCapabilities_Builder::set_has_power_other_modes(
  self : GnssCapabilities_Builder,
  capable : Bool,
) -> GnssCapabilities_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_gnss_capabilities_builder__set_has_power_other_modes.borrow_args(
    1,
  )
  args.set_bool(0, capable)
  let value = m_gnss_capabilities_builder__set_has_power_other_modes.invoke_obj(
    self.0,
    args,
  )
  m_gnss_capabilities_builder__set_has_power_other_modes.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      GnssCapabilities_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => GnssCapabilities_Builder::from_jobject(obj)
  }
}

///|
pub fn GnssCapabilities_Builder::set_has_power_other_modes_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_gnss_capabilities_builder__set_has_power_singleband_acquisition : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssCapabilities$Builder", b"setHasPowerSinglebandAcquisition",
  b"(Z)Landroid/location/GnssCapabilities$Builder;", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssCapabilities.Builder#setHasPowerSinglebandAcquisition(boolean)>
pub fn GnssCapabilities_Builder::set_has_power_singleband_acquisition(
  self : GnssCapabilities_Builder,
  capable : Bool,
) -> GnssCapabilities_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_gnss_capabilities_builder__set_has_power_singleband_acquisition.borrow_args(
    1,
  )
  args.set_bool(0, capable)
  let value = m_gnss_capabilities_builder__set_has_power_singleband_acquisition.invoke_obj(
    self.0,
    args,
  )
  m_gnss_capabilities_builder__set_has_power_singleband_acquisition.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      GnssCapabilities_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => GnssCapabilities_Builder::from_jobject(obj)
  }
}

///|
pub fn GnssCapabilities_Builder::set_has_power_singleband_acquisition_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_gnss_capabilities_builder__set_has_power_singleband_tracking : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssCapabilities$Builder", b"setHasPowerSinglebandTracking",
  b"(Z)Landroid/location/GnssCapabilities$Builder;", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssCapabilities.Builder#setHasPowerSinglebandTracking(boolean)>
pub fn GnssCapabilities_Builder::set_has_power_singleband_tracking(
  self : GnssCapabilities_Builder,
  capable : Bool,
) -> GnssCapabilities_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_gnss_capabilities_builder__set_has_power_singleband_tracking.borrow_args(
    1,
  )
  args.set_bool(0, capable)
  let value = m_gnss_capabilities_builder__set_has_power_singleband_tracking.invoke_obj(
    self.0,
    args,
  )
  m_gnss_capabilities_builder__set_has_power_singleband_tracking.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      GnssCapabilities_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => GnssCapabilities_Builder::from_jobject(obj)
  }
}

///|
pub fn GnssCapabilities_Builder::set_has_power_singleband_tracking_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_gnss_capabilities_builder__set_has_power_total : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssCapabilities$Builder", b"setHasPowerTotal", b"(Z)Landroid/location/GnssCapabilities$Builder;",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssCapabilities.Builder#setHasPowerTotal(boolean)>
pub fn GnssCapabilities_Builder::set_has_power_total(
  self : GnssCapabilities_Builder,
  capable : Bool,
) -> GnssCapabilities_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_gnss_capabilities_builder__set_has_power_total.borrow_args(1)
  args.set_bool(0, capable)
  let value = m_gnss_capabilities_builder__set_has_power_total.invoke_obj(
    self.0,
    args,
  )
  m_gnss_capabilities_builder__set_has_power_total.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      GnssCapabilities_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => GnssCapabilities_Builder::from_jobject(obj)
  }
}

///|
pub fn GnssCapabilities_Builder::set_has_power_total_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_gnss_capabilities_builder__set_has_satellite_blocklist : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssCapabilities$Builder", b"setHasSatelliteBlocklist", b"(Z)Landroid/location/GnssCapabilities$Builder;",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssCapabilities.Builder#setHasSatelliteBlocklist(boolean)>
pub fn GnssCapabilities_Builder::set_has_satellite_blocklist(
  self : GnssCapabilities_Builder,
  capable : Bool,
) -> GnssCapabilities_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_gnss_capabilities_builder__set_has_satellite_blocklist.borrow_args(
    1,
  )
  args.set_bool(0, capable)
  let value = m_gnss_capabilities_builder__set_has_satellite_blocklist.invoke_obj(
    self.0,
    args,
  )
  m_gnss_capabilities_builder__set_has_satellite_blocklist.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      GnssCapabilities_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => GnssCapabilities_Builder::from_jobject(obj)
  }
}

///|
pub fn GnssCapabilities_Builder::set_has_satellite_blocklist_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_gnss_capabilities_builder__set_has_satellite_pvt : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssCapabilities$Builder", b"setHasSatellitePvt", b"(Z)Landroid/location/GnssCapabilities$Builder;",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssCapabilities.Builder#setHasSatellitePvt(boolean)>
pub fn GnssCapabilities_Builder::set_has_satellite_pvt(
  self : GnssCapabilities_Builder,
  capable : Bool,
) -> GnssCapabilities_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_gnss_capabilities_builder__set_has_satellite_pvt.borrow_args(1)
  args.set_bool(0, capable)
  let value = m_gnss_capabilities_builder__set_has_satellite_pvt.invoke_obj(
    self.0,
    args,
  )
  m_gnss_capabilities_builder__set_has_satellite_pvt.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      GnssCapabilities_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => GnssCapabilities_Builder::from_jobject(obj)
  }
}

///|
pub fn GnssCapabilities_Builder::set_has_satellite_pvt_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_gnss_capabilities_builder__set_has_scheduling : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssCapabilities$Builder", b"setHasScheduling", b"(Z)Landroid/location/GnssCapabilities$Builder;",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssCapabilities.Builder#setHasScheduling(boolean)>
pub fn GnssCapabilities_Builder::set_has_scheduling(
  self : GnssCapabilities_Builder,
  capable : Bool,
) -> GnssCapabilities_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_gnss_capabilities_builder__set_has_scheduling.borrow_args(1)
  args.set_bool(0, capable)
  let value = m_gnss_capabilities_builder__set_has_scheduling.invoke_obj(
    self.0,
    args,
  )
  m_gnss_capabilities_builder__set_has_scheduling.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      GnssCapabilities_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => GnssCapabilities_Builder::from_jobject(obj)
  }
}

///|
pub fn GnssCapabilities_Builder::set_has_scheduling_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_gnss_capabilities_builder__set_has_single_shot_fix : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssCapabilities$Builder", b"setHasSingleShotFix", b"(Z)Landroid/location/GnssCapabilities$Builder;",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssCapabilities.Builder#setHasSingleShotFix(boolean)>
pub fn GnssCapabilities_Builder::set_has_single_shot_fix(
  self : GnssCapabilities_Builder,
  capable : Bool,
) -> GnssCapabilities_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_gnss_capabilities_builder__set_has_single_shot_fix.borrow_args(1)
  args.set_bool(0, capable)
  let value = m_gnss_capabilities_builder__set_has_single_shot_fix.invoke_obj(
    self.0,
    args,
  )
  m_gnss_capabilities_builder__set_has_single_shot_fix.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      GnssCapabilities_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => GnssCapabilities_Builder::from_jobject(obj)
  }
}

///|
pub fn GnssCapabilities_Builder::set_has_single_shot_fix_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
pub fn[T : @JniRuntime.JavaObject] GnssCapabilities_Builder::cast(
  obj : T,
) -> GnssCapabilities_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
