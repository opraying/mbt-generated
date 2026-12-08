///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssAntennaInfo.PhaseCenterOffset>
/// java: android.location.GnssAntennaInfo$PhaseCenterOffset
pub struct GnssAntennaInfo_PhaseCenterOffset(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for GnssAntennaInfo_PhaseCenterOffset with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for GnssAntennaInfo_PhaseCenterOffset with fn from_jobject(
  obj,
) {
  GnssAntennaInfo_PhaseCenterOffset(obj)
}

///|
pub impl @JniRuntime.JavaObject for GnssAntennaInfo_PhaseCenterOffset with fn static_class_name() {
  Some(b"android/location/GnssAntennaInfo$PhaseCenterOffset")
}

///|
pub impl Eq for GnssAntennaInfo_PhaseCenterOffset with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for GnssAntennaInfo_PhaseCenterOffset with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for GnssAntennaInfo_PhaseCenterOffset with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend GnssAntennaInfo_PhaseCenterOffset with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend GnssAntennaInfo_PhaseCenterOffset with Eq::{equal, not_equal}

///|
pub extend GnssAntennaInfo_PhaseCenterOffset with Hash::{hash_combine, hash}

///|
pub extend GnssAntennaInfo_PhaseCenterOffset with Show::{output, to_string}

///|
pub impl @debug.Debug for GnssAntennaInfo_PhaseCenterOffset with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "GnssAntennaInfo_PhaseCenterOffset",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend GnssAntennaInfo_PhaseCenterOffset with @debug.Debug::{to_repr}

///|
pub(open) trait IsGnssAntennaInfo_PhaseCenterOffset {
  fn as_gnss_antenna_info_phase_center_offset(Self) -> GnssAntennaInfo_PhaseCenterOffset
}

///|
pub impl IsGnssAntennaInfo_PhaseCenterOffset for GnssAntennaInfo_PhaseCenterOffset with fn as_gnss_antenna_info_phase_center_offset(
  self,
) {
  self
}

///|
pub extend GnssAntennaInfo_PhaseCenterOffset with IsGnssAntennaInfo_PhaseCenterOffset::{
  as_gnss_antenna_info_phase_center_offset,
}

///|
pub impl @AndroidOs.IsParcelable for GnssAntennaInfo_PhaseCenterOffset with fn as_parcelable(
  self,
) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend GnssAntennaInfo_PhaseCenterOffset with @AndroidOs.IsParcelable::{
  as_parcelable,
}

///|
pub impl @JavaLang.IsObject for GnssAntennaInfo_PhaseCenterOffset with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend GnssAntennaInfo_PhaseCenterOffset with @JavaLang.IsObject::{
  as_object,
}

///|
let f_gnss_antenna_info_phase_center_offset__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/location/GnssAntennaInfo$PhaseCenterOffset", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/location/GnssAntennaInfo$PhaseCenterOffset;>;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssAntennaInfo.PhaseCenterOffset#CREATOR>
pub fn GnssAntennaInfo_PhaseCenterOffset::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  match f_gnss_antenna_info_phase_center_offset__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
pub fn GnssAntennaInfo_PhaseCenterOffset::creator_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_gnss_antenna_info_phase_center_offset__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssAntennaInfo$PhaseCenterOffset", b"describeContents", b"()I",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssAntennaInfo.PhaseCenterOffset#describeContents()>
pub fn GnssAntennaInfo_PhaseCenterOffset::describe_contents(
  self : GnssAntennaInfo_PhaseCenterOffset,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_gnss_antenna_info_phase_center_offset__describe_contents.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn GnssAntennaInfo_PhaseCenterOffset::describe_contents_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_gnss_antenna_info_phase_center_offset__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssAntennaInfo$PhaseCenterOffset", b"equals", b"(Ljava/lang/Object;)Z",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssAntennaInfo.PhaseCenterOffset#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] GnssAntennaInfo_PhaseCenterOffset::equals(
  self : GnssAntennaInfo_PhaseCenterOffset,
  o : T,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_gnss_antenna_info_phase_center_offset__equals.invoke_bool_obj(
    self.0,
    o.as_object().as_jobject(),
  )
  value
}

///|
pub fn GnssAntennaInfo_PhaseCenterOffset::equals_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_gnss_antenna_info_phase_center_offset__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssAntennaInfo$PhaseCenterOffset", b"hashCode", b"()I", false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssAntennaInfo.PhaseCenterOffset#hashCode()>
pub fn GnssAntennaInfo_PhaseCenterOffset::hash_code(
  self : GnssAntennaInfo_PhaseCenterOffset,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_gnss_antenna_info_phase_center_offset__hash_code.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn GnssAntennaInfo_PhaseCenterOffset::hash_code_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_gnss_antenna_info_phase_center_offset__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssAntennaInfo$PhaseCenterOffset", b"<init>", b"(DDDDDD)V",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssAntennaInfo.PhaseCenterOffset#PhaseCenterOffset(double,%20double,%20double,%20double,%20double,%20double)>
pub fn GnssAntennaInfo_PhaseCenterOffset::new(
  offset_x_mm : Double,
  offset_x_uncertainty_mm : Double,
  offset_y_mm : Double,
  offset_y_uncertainty_mm : Double,
  offset_z_mm : Double,
  offset_z_uncertainty_mm : Double,
) -> GnssAntennaInfo_PhaseCenterOffset raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_gnss_antenna_info_phase_center_offset__new.borrow_args(6)
  args.set_f64(0, offset_x_mm)
  args.set_f64(1, offset_x_uncertainty_mm)
  args.set_f64(2, offset_y_mm)
  args.set_f64(3, offset_y_uncertainty_mm)
  args.set_f64(4, offset_z_mm)
  args.set_f64(5, offset_z_uncertainty_mm)
  let made = m_gnss_antenna_info_phase_center_offset__new.invoke_new(args)
  m_gnss_antenna_info_phase_center_offset__new.release_args()
  match made {
    Some(obj) => GnssAntennaInfo_PhaseCenterOffset::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      GnssAntennaInfo_PhaseCenterOffset::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn GnssAntennaInfo_PhaseCenterOffset::new_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_gnss_antenna_info_phase_center_offset__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssAntennaInfo$PhaseCenterOffset", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssAntennaInfo.PhaseCenterOffset#toString()>
pub fn GnssAntennaInfo_PhaseCenterOffset::to_string_(
  self : GnssAntennaInfo_PhaseCenterOffset,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_gnss_antenna_info_phase_center_offset__to_string_.invoke_string_0(
    self.0,
  )
  value
}

///|
pub fn GnssAntennaInfo_PhaseCenterOffset::to_string__available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_gnss_antenna_info_phase_center_offset__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssAntennaInfo$PhaseCenterOffset", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssAntennaInfo.PhaseCenterOffset#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] GnssAntennaInfo_PhaseCenterOffset::write_to_parcel(
  self : GnssAntennaInfo_PhaseCenterOffset,
  dest : T,
  flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  m_gnss_antenna_info_phase_center_offset__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn GnssAntennaInfo_PhaseCenterOffset::write_to_parcel_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_gnss_antenna_info_phase_center_offset__x_offset_mm : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssAntennaInfo$PhaseCenterOffset", b"getXOffsetMm", b"()D",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssAntennaInfo.PhaseCenterOffset#getXOffsetMm()>
pub fn GnssAntennaInfo_PhaseCenterOffset::x_offset_mm(
  self : GnssAntennaInfo_PhaseCenterOffset,
) -> Double raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_gnss_antenna_info_phase_center_offset__x_offset_mm.invoke_f64_0(
    self.0,
  )
  value
}

///|
pub fn GnssAntennaInfo_PhaseCenterOffset::x_offset_mm_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_gnss_antenna_info_phase_center_offset__x_offset_uncertainty_mm : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssAntennaInfo$PhaseCenterOffset", b"getXOffsetUncertaintyMm",
  b"()D", false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssAntennaInfo.PhaseCenterOffset#getXOffsetUncertaintyMm()>
pub fn GnssAntennaInfo_PhaseCenterOffset::x_offset_uncertainty_mm(
  self : GnssAntennaInfo_PhaseCenterOffset,
) -> Double raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_gnss_antenna_info_phase_center_offset__x_offset_uncertainty_mm.invoke_f64_0(
    self.0,
  )
  value
}

///|
pub fn GnssAntennaInfo_PhaseCenterOffset::x_offset_uncertainty_mm_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_gnss_antenna_info_phase_center_offset__y_offset_mm : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssAntennaInfo$PhaseCenterOffset", b"getYOffsetMm", b"()D",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssAntennaInfo.PhaseCenterOffset#getYOffsetMm()>
pub fn GnssAntennaInfo_PhaseCenterOffset::y_offset_mm(
  self : GnssAntennaInfo_PhaseCenterOffset,
) -> Double raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_gnss_antenna_info_phase_center_offset__y_offset_mm.invoke_f64_0(
    self.0,
  )
  value
}

///|
pub fn GnssAntennaInfo_PhaseCenterOffset::y_offset_mm_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_gnss_antenna_info_phase_center_offset__y_offset_uncertainty_mm : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssAntennaInfo$PhaseCenterOffset", b"getYOffsetUncertaintyMm",
  b"()D", false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssAntennaInfo.PhaseCenterOffset#getYOffsetUncertaintyMm()>
pub fn GnssAntennaInfo_PhaseCenterOffset::y_offset_uncertainty_mm(
  self : GnssAntennaInfo_PhaseCenterOffset,
) -> Double raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_gnss_antenna_info_phase_center_offset__y_offset_uncertainty_mm.invoke_f64_0(
    self.0,
  )
  value
}

///|
pub fn GnssAntennaInfo_PhaseCenterOffset::y_offset_uncertainty_mm_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_gnss_antenna_info_phase_center_offset__z_offset_mm : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssAntennaInfo$PhaseCenterOffset", b"getZOffsetMm", b"()D",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssAntennaInfo.PhaseCenterOffset#getZOffsetMm()>
pub fn GnssAntennaInfo_PhaseCenterOffset::z_offset_mm(
  self : GnssAntennaInfo_PhaseCenterOffset,
) -> Double raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_gnss_antenna_info_phase_center_offset__z_offset_mm.invoke_f64_0(
    self.0,
  )
  value
}

///|
pub fn GnssAntennaInfo_PhaseCenterOffset::z_offset_mm_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_gnss_antenna_info_phase_center_offset__z_offset_uncertainty_mm : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssAntennaInfo$PhaseCenterOffset", b"getZOffsetUncertaintyMm",
  b"()D", false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssAntennaInfo.PhaseCenterOffset#getZOffsetUncertaintyMm()>
pub fn GnssAntennaInfo_PhaseCenterOffset::z_offset_uncertainty_mm(
  self : GnssAntennaInfo_PhaseCenterOffset,
) -> Double raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_gnss_antenna_info_phase_center_offset__z_offset_uncertainty_mm.invoke_f64_0(
    self.0,
  )
  value
}

///|
pub fn GnssAntennaInfo_PhaseCenterOffset::z_offset_uncertainty_mm_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
pub fn[T : @JniRuntime.JavaObject] GnssAntennaInfo_PhaseCenterOffset::cast(
  obj : T,
) -> GnssAntennaInfo_PhaseCenterOffset? {
  @JniRuntime.cast(obj.as_jobject())
}
