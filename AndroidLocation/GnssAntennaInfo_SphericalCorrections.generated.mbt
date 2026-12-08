///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssAntennaInfo.SphericalCorrections>
/// java: android.location.GnssAntennaInfo$SphericalCorrections
pub struct GnssAntennaInfo_SphericalCorrections(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for GnssAntennaInfo_SphericalCorrections with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for GnssAntennaInfo_SphericalCorrections with fn from_jobject(
  obj,
) {
  GnssAntennaInfo_SphericalCorrections(obj)
}

///|
pub impl @JniRuntime.JavaObject for GnssAntennaInfo_SphericalCorrections with fn static_class_name() {
  Some(b"android/location/GnssAntennaInfo$SphericalCorrections")
}

///|
pub impl Eq for GnssAntennaInfo_SphericalCorrections with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for GnssAntennaInfo_SphericalCorrections with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for GnssAntennaInfo_SphericalCorrections with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend GnssAntennaInfo_SphericalCorrections with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend GnssAntennaInfo_SphericalCorrections with Eq::{equal, not_equal}

///|
pub extend GnssAntennaInfo_SphericalCorrections with Hash::{hash_combine, hash}

///|
pub extend GnssAntennaInfo_SphericalCorrections with Show::{output, to_string}

///|
pub impl @debug.Debug for GnssAntennaInfo_SphericalCorrections with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "GnssAntennaInfo_SphericalCorrections",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend GnssAntennaInfo_SphericalCorrections with @debug.Debug::{to_repr}

///|
pub(open) trait IsGnssAntennaInfo_SphericalCorrections {
  fn as_gnss_antenna_info_spherical_corrections(Self) -> GnssAntennaInfo_SphericalCorrections
}

///|
pub impl IsGnssAntennaInfo_SphericalCorrections for GnssAntennaInfo_SphericalCorrections with fn as_gnss_antenna_info_spherical_corrections(
  self,
) {
  self
}

///|
pub extend GnssAntennaInfo_SphericalCorrections with IsGnssAntennaInfo_SphericalCorrections::{
  as_gnss_antenna_info_spherical_corrections,
}

///|
pub impl @AndroidOs.IsParcelable for GnssAntennaInfo_SphericalCorrections with fn as_parcelable(
  self,
) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend GnssAntennaInfo_SphericalCorrections with @AndroidOs.IsParcelable::{
  as_parcelable,
}

///|
pub impl @JavaLang.IsObject for GnssAntennaInfo_SphericalCorrections with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend GnssAntennaInfo_SphericalCorrections with @JavaLang.IsObject::{
  as_object,
}

///|
let f_gnss_antenna_info_spherical_corrections__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/location/GnssAntennaInfo$SphericalCorrections", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/location/GnssAntennaInfo$SphericalCorrections;>;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssAntennaInfo.SphericalCorrections#CREATOR>
pub fn GnssAntennaInfo_SphericalCorrections::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  match f_gnss_antenna_info_spherical_corrections__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
pub fn GnssAntennaInfo_SphericalCorrections::creator_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_gnss_antenna_info_spherical_corrections__correction_uncertainties_array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssAntennaInfo$SphericalCorrections", b"getCorrectionUncertaintiesArray",
  b"()[[D", false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssAntennaInfo.SphericalCorrections#getCorrectionUncertaintiesArray()>
pub fn GnssAntennaInfo_SphericalCorrections::correction_uncertainties_array(
  self : GnssAntennaInfo_SphericalCorrections,
) -> @JniRuntime.JObjectArray[@JniRuntime.JDoubleArray] raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_gnss_antenna_info_spherical_corrections__correction_uncertainties_array.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JObjectArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JObjectArray::from_jobject(obj)
  }
}

///|
pub fn GnssAntennaInfo_SphericalCorrections::correction_uncertainties_array_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_gnss_antenna_info_spherical_corrections__corrections_array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssAntennaInfo$SphericalCorrections", b"getCorrectionsArray",
  b"()[[D", false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssAntennaInfo.SphericalCorrections#getCorrectionsArray()>
pub fn GnssAntennaInfo_SphericalCorrections::corrections_array(
  self : GnssAntennaInfo_SphericalCorrections,
) -> @JniRuntime.JObjectArray[@JniRuntime.JDoubleArray] raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_gnss_antenna_info_spherical_corrections__corrections_array.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JObjectArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JObjectArray::from_jobject(obj)
  }
}

///|
pub fn GnssAntennaInfo_SphericalCorrections::corrections_array_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_gnss_antenna_info_spherical_corrections__delta_phi : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssAntennaInfo$SphericalCorrections", b"getDeltaPhi", b"()D",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssAntennaInfo.SphericalCorrections#getDeltaPhi()>
pub fn GnssAntennaInfo_SphericalCorrections::delta_phi(
  self : GnssAntennaInfo_SphericalCorrections,
) -> Double raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_gnss_antenna_info_spherical_corrections__delta_phi.invoke_f64_0(
    self.0,
  )
  value
}

///|
pub fn GnssAntennaInfo_SphericalCorrections::delta_phi_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_gnss_antenna_info_spherical_corrections__delta_theta : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssAntennaInfo$SphericalCorrections", b"getDeltaTheta", b"()D",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssAntennaInfo.SphericalCorrections#getDeltaTheta()>
pub fn GnssAntennaInfo_SphericalCorrections::delta_theta(
  self : GnssAntennaInfo_SphericalCorrections,
) -> Double raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_gnss_antenna_info_spherical_corrections__delta_theta.invoke_f64_0(
    self.0,
  )
  value
}

///|
pub fn GnssAntennaInfo_SphericalCorrections::delta_theta_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_gnss_antenna_info_spherical_corrections__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssAntennaInfo$SphericalCorrections", b"describeContents",
  b"()I", false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssAntennaInfo.SphericalCorrections#describeContents()>
pub fn GnssAntennaInfo_SphericalCorrections::describe_contents(
  self : GnssAntennaInfo_SphericalCorrections,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_gnss_antenna_info_spherical_corrections__describe_contents.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn GnssAntennaInfo_SphericalCorrections::describe_contents_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_gnss_antenna_info_spherical_corrections__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssAntennaInfo$SphericalCorrections", b"equals", b"(Ljava/lang/Object;)Z",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssAntennaInfo.SphericalCorrections#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] GnssAntennaInfo_SphericalCorrections::equals(
  self : GnssAntennaInfo_SphericalCorrections,
  o : T,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_gnss_antenna_info_spherical_corrections__equals.invoke_bool_obj(
    self.0,
    o.as_object().as_jobject(),
  )
  value
}

///|
pub fn GnssAntennaInfo_SphericalCorrections::equals_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_gnss_antenna_info_spherical_corrections__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssAntennaInfo$SphericalCorrections", b"hashCode", b"()I",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssAntennaInfo.SphericalCorrections#hashCode()>
pub fn GnssAntennaInfo_SphericalCorrections::hash_code(
  self : GnssAntennaInfo_SphericalCorrections,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_gnss_antenna_info_spherical_corrections__hash_code.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn GnssAntennaInfo_SphericalCorrections::hash_code_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_gnss_antenna_info_spherical_corrections__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssAntennaInfo$SphericalCorrections", b"<init>", b"([[D[[D)V",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssAntennaInfo.SphericalCorrections#SphericalCorrections(double[][],%20double[][])>
pub fn GnssAntennaInfo_SphericalCorrections::new(
  corrections : @JniRuntime.JObjectArray[@JniRuntime.JDoubleArray],
  correction_uncertainties : @JniRuntime.JObjectArray[@JniRuntime.JDoubleArray],
) -> GnssAntennaInfo_SphericalCorrections raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_gnss_antenna_info_spherical_corrections__new.borrow_args(2)
  let held0 = corrections.as_jobject()
  args.set_obj(0, held0)
  let held1 = correction_uncertainties.as_jobject()
  args.set_obj(1, held1)
  let made = m_gnss_antenna_info_spherical_corrections__new.invoke_new(args)
  m_gnss_antenna_info_spherical_corrections__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => GnssAntennaInfo_SphericalCorrections::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      GnssAntennaInfo_SphericalCorrections::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
pub fn GnssAntennaInfo_SphericalCorrections::new_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_gnss_antenna_info_spherical_corrections__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssAntennaInfo$SphericalCorrections", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssAntennaInfo.SphericalCorrections#toString()>
pub fn GnssAntennaInfo_SphericalCorrections::to_string_(
  self : GnssAntennaInfo_SphericalCorrections,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_gnss_antenna_info_spherical_corrections__to_string_.invoke_string_0(
    self.0,
  )
  value
}

///|
pub fn GnssAntennaInfo_SphericalCorrections::to_string__available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_gnss_antenna_info_spherical_corrections__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssAntennaInfo$SphericalCorrections", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssAntennaInfo.SphericalCorrections#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] GnssAntennaInfo_SphericalCorrections::write_to_parcel(
  self : GnssAntennaInfo_SphericalCorrections,
  dest : T,
  flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  m_gnss_antenna_info_spherical_corrections__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn GnssAntennaInfo_SphericalCorrections::write_to_parcel_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
pub fn[T : @JniRuntime.JavaObject] GnssAntennaInfo_SphericalCorrections::cast(
  obj : T,
) -> GnssAntennaInfo_SphericalCorrections? {
  @JniRuntime.cast(obj.as_jobject())
}
