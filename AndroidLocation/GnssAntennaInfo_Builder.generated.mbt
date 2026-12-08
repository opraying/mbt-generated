///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssAntennaInfo.Builder>
/// java: android.location.GnssAntennaInfo$Builder
pub struct GnssAntennaInfo_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for GnssAntennaInfo_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for GnssAntennaInfo_Builder with fn from_jobject(
  obj,
) {
  GnssAntennaInfo_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for GnssAntennaInfo_Builder with fn static_class_name() {
  Some(b"android/location/GnssAntennaInfo$Builder")
}

///|
pub impl Eq for GnssAntennaInfo_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for GnssAntennaInfo_Builder with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for GnssAntennaInfo_Builder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend GnssAntennaInfo_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend GnssAntennaInfo_Builder with Eq::{equal, not_equal}

///|
pub extend GnssAntennaInfo_Builder with Hash::{hash_combine, hash}

///|
pub extend GnssAntennaInfo_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for GnssAntennaInfo_Builder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "GnssAntennaInfo_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend GnssAntennaInfo_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsGnssAntennaInfo_Builder {
  fn as_gnss_antenna_info_builder(Self) -> GnssAntennaInfo_Builder
}

///|
pub impl IsGnssAntennaInfo_Builder for GnssAntennaInfo_Builder with fn as_gnss_antenna_info_builder(
  self,
) {
  self
}

///|
pub extend GnssAntennaInfo_Builder with IsGnssAntennaInfo_Builder::{
  as_gnss_antenna_info_builder,
}

///|
pub impl @JavaLang.IsObject for GnssAntennaInfo_Builder with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend GnssAntennaInfo_Builder with @JavaLang.IsObject::{as_object}

///|
let m_gnss_antenna_info_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssAntennaInfo$Builder", b"build", b"()Landroid/location/GnssAntennaInfo;",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssAntennaInfo.Builder#build()>
pub fn GnssAntennaInfo_Builder::build(
  self : GnssAntennaInfo_Builder,
) -> GnssAntennaInfo raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_gnss_antenna_info_builder__build.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      GnssAntennaInfo::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => GnssAntennaInfo::from_jobject(obj)
  }
}

///|
pub fn GnssAntennaInfo_Builder::build_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_gnss_antenna_info_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssAntennaInfo$Builder", b"<init>", b"()V", false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssAntennaInfo.Builder#Builder()>
pub fn GnssAntennaInfo_Builder::new() -> GnssAntennaInfo_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let made = m_gnss_antenna_info_builder__new.invoke_new_0()
  match made {
    Some(obj) => GnssAntennaInfo_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      GnssAntennaInfo_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn GnssAntennaInfo_Builder::new_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_gnss_antenna_info_builder__new_double_phase_center_offset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssAntennaInfo$Builder", b"<init>", b"(DLandroid/location/GnssAntennaInfo$PhaseCenterOffset;)V",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssAntennaInfo.Builder#Builder(double,%20android.location.GnssAntennaInfo.PhaseCenterOffset)>
pub fn[T : IsGnssAntennaInfo_PhaseCenterOffset] GnssAntennaInfo_Builder::new_double_phase_center_offset(
  carrier_frequency_m_hz : Double,
  phase_center_offset : T,
) -> GnssAntennaInfo_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_gnss_antenna_info_builder__new_double_phase_center_offset.borrow_args(
    2,
  )
  args.set_f64(0, carrier_frequency_m_hz)
  let held1 = phase_center_offset
    .as_gnss_antenna_info_phase_center_offset()
    .as_jobject()
  args.set_obj(1, held1)
  let made = m_gnss_antenna_info_builder__new_double_phase_center_offset.invoke_new(
    args,
  )
  m_gnss_antenna_info_builder__new_double_phase_center_offset.release_args()
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => GnssAntennaInfo_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      GnssAntennaInfo_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn GnssAntennaInfo_Builder::new_double_phase_center_offset_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_gnss_antenna_info_builder__new_gnss_antenna_info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssAntennaInfo$Builder", b"<init>", b"(Landroid/location/GnssAntennaInfo;)V",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssAntennaInfo.Builder#Builder(android.location.GnssAntennaInfo)>
pub fn[T : IsGnssAntennaInfo] GnssAntennaInfo_Builder::new_gnss_antenna_info(
  antenna_info : T,
) -> GnssAntennaInfo_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let made = m_gnss_antenna_info_builder__new_gnss_antenna_info.invoke_new_obj(
    antenna_info.as_gnss_antenna_info().as_jobject(),
  )
  match made {
    Some(obj) => GnssAntennaInfo_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      GnssAntennaInfo_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn GnssAntennaInfo_Builder::new_gnss_antenna_info_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_gnss_antenna_info_builder__set_carrier_frequency_m_hz : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssAntennaInfo$Builder", b"setCarrierFrequencyMHz", b"(D)Landroid/location/GnssAntennaInfo$Builder;",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssAntennaInfo.Builder#setCarrierFrequencyMHz(double)>
pub fn GnssAntennaInfo_Builder::set_carrier_frequency_m_hz(
  self : GnssAntennaInfo_Builder,
  carrier_frequency_m_hz : Double,
) -> GnssAntennaInfo_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_gnss_antenna_info_builder__set_carrier_frequency_m_hz.borrow_args(
    1,
  )
  args.set_f64(0, carrier_frequency_m_hz)
  let value = m_gnss_antenna_info_builder__set_carrier_frequency_m_hz.invoke_obj(
    self.0,
    args,
  )
  m_gnss_antenna_info_builder__set_carrier_frequency_m_hz.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      GnssAntennaInfo_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => GnssAntennaInfo_Builder::from_jobject(obj)
  }
}

///|
pub fn GnssAntennaInfo_Builder::set_carrier_frequency_m_hz_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_gnss_antenna_info_builder__set_phase_center_offset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssAntennaInfo$Builder", b"setPhaseCenterOffset", b"(Landroid/location/GnssAntennaInfo$PhaseCenterOffset;)Landroid/location/GnssAntennaInfo$Builder;",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssAntennaInfo.Builder#setPhaseCenterOffset(android.location.GnssAntennaInfo.PhaseCenterOffset)>
pub fn[T : IsGnssAntennaInfo_PhaseCenterOffset] GnssAntennaInfo_Builder::set_phase_center_offset(
  self : GnssAntennaInfo_Builder,
  phase_center_offset : T,
) -> GnssAntennaInfo_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_gnss_antenna_info_builder__set_phase_center_offset.invoke_obj_obj(
    self.0,
    phase_center_offset.as_gnss_antenna_info_phase_center_offset().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      GnssAntennaInfo_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => GnssAntennaInfo_Builder::from_jobject(obj)
  }
}

///|
pub fn GnssAntennaInfo_Builder::set_phase_center_offset_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_gnss_antenna_info_builder__set_phase_center_variation_corrections : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssAntennaInfo$Builder", b"setPhaseCenterVariationCorrections",
  b"(Landroid/location/GnssAntennaInfo$SphericalCorrections;)Landroid/location/GnssAntennaInfo$Builder;",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssAntennaInfo.Builder#setPhaseCenterVariationCorrections(android.location.GnssAntennaInfo.SphericalCorrections)>
pub fn[T : IsGnssAntennaInfo_SphericalCorrections] GnssAntennaInfo_Builder::set_phase_center_variation_corrections(
  self : GnssAntennaInfo_Builder,
  phase_center_variation_corrections : T?,
) -> GnssAntennaInfo_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let held0 = match phase_center_variation_corrections {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_gnss_antenna_info_spherical_corrections().as_jobject()
  }
  let value = m_gnss_antenna_info_builder__set_phase_center_variation_corrections.invoke_obj_obj(
    self.0,
    held0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      GnssAntennaInfo_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => GnssAntennaInfo_Builder::from_jobject(obj)
  }
}

///|
pub fn GnssAntennaInfo_Builder::set_phase_center_variation_corrections_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_gnss_antenna_info_builder__set_signal_gain_corrections : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssAntennaInfo$Builder", b"setSignalGainCorrections", b"(Landroid/location/GnssAntennaInfo$SphericalCorrections;)Landroid/location/GnssAntennaInfo$Builder;",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssAntennaInfo.Builder#setSignalGainCorrections(android.location.GnssAntennaInfo.SphericalCorrections)>
pub fn[T : IsGnssAntennaInfo_SphericalCorrections] GnssAntennaInfo_Builder::set_signal_gain_corrections(
  self : GnssAntennaInfo_Builder,
  signal_gain_corrections : T?,
) -> GnssAntennaInfo_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let held0 = match signal_gain_corrections {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_gnss_antenna_info_spherical_corrections().as_jobject()
  }
  let value = m_gnss_antenna_info_builder__set_signal_gain_corrections.invoke_obj_obj(
    self.0,
    held0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      GnssAntennaInfo_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => GnssAntennaInfo_Builder::from_jobject(obj)
  }
}

///|
pub fn GnssAntennaInfo_Builder::set_signal_gain_corrections_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
pub fn[T : @JniRuntime.JavaObject] GnssAntennaInfo_Builder::cast(
  obj : T,
) -> GnssAntennaInfo_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
