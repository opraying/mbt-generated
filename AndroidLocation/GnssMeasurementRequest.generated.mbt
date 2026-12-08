///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssMeasurementRequest>
/// java: android.location.GnssMeasurementRequest
pub struct GnssMeasurementRequest(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for GnssMeasurementRequest with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for GnssMeasurementRequest with fn from_jobject(
  obj,
) {
  GnssMeasurementRequest(obj)
}

///|
pub impl @JniRuntime.JavaObject for GnssMeasurementRequest with fn static_class_name() {
  Some(b"android/location/GnssMeasurementRequest")
}

///|
pub impl Eq for GnssMeasurementRequest with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for GnssMeasurementRequest with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for GnssMeasurementRequest with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend GnssMeasurementRequest with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend GnssMeasurementRequest with Eq::{equal, not_equal}

///|
pub extend GnssMeasurementRequest with Hash::{hash_combine, hash}

///|
pub extend GnssMeasurementRequest with Show::{output, to_string}

///|
pub impl @debug.Debug for GnssMeasurementRequest with fn to_repr(self) {
  @debug.Repr::opaque_(
    "GnssMeasurementRequest",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend GnssMeasurementRequest with @debug.Debug::{to_repr}

///|
pub(open) trait IsGnssMeasurementRequest {
  fn as_gnss_measurement_request(Self) -> GnssMeasurementRequest
}

///|
pub impl IsGnssMeasurementRequest for GnssMeasurementRequest with fn as_gnss_measurement_request(
  self,
) {
  self
}

///|
pub extend GnssMeasurementRequest with IsGnssMeasurementRequest::{
  as_gnss_measurement_request,
}

///|
pub impl @AndroidOs.IsParcelable for GnssMeasurementRequest with fn as_parcelable(
  self,
) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend GnssMeasurementRequest with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for GnssMeasurementRequest with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend GnssMeasurementRequest with @JavaLang.IsObject::{as_object}

///|
let f_gnss_measurement_request__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/location/GnssMeasurementRequest", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/location/GnssMeasurementRequest;>;
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssMeasurementRequest#CREATOR>
pub fn GnssMeasurementRequest::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  match f_gnss_measurement_request__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
pub fn GnssMeasurementRequest::creator_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
/// Docs: <https://developer.android.com/reference/android/location/GnssMeasurementRequest#PASSIVE_INTERVAL>
pub const GnssMeasurementRequest_PASSIVE_INTERVAL : Int32 = 2147483647

///|
let m_gnss_measurement_request__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssMeasurementRequest", b"describeContents", b"()I", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssMeasurementRequest#describeContents()>
pub fn GnssMeasurementRequest::describe_contents(
  self : GnssMeasurementRequest,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_gnss_measurement_request__describe_contents.invoke_i32_0(self.0)
  value
}

///|
pub fn GnssMeasurementRequest::describe_contents_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_gnss_measurement_request__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssMeasurementRequest", b"equals", b"(Ljava/lang/Object;)Z",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssMeasurementRequest#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] GnssMeasurementRequest::equals(
  self : GnssMeasurementRequest,
  obj : T,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_gnss_measurement_request__equals.invoke_bool_obj(
    self.0,
    obj.as_object().as_jobject(),
  )
  value
}

///|
pub fn GnssMeasurementRequest::equals_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_gnss_measurement_request__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssMeasurementRequest", b"hashCode", b"()I", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssMeasurementRequest#hashCode()>
pub fn GnssMeasurementRequest::hash_code(
  self : GnssMeasurementRequest,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_gnss_measurement_request__hash_code.invoke_i32_0(self.0)
  value
}

///|
pub fn GnssMeasurementRequest::hash_code_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_gnss_measurement_request__interval_millis : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssMeasurementRequest", b"getIntervalMillis", b"()I", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssMeasurementRequest#getIntervalMillis()>
pub fn GnssMeasurementRequest::interval_millis(
  self : GnssMeasurementRequest,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_gnss_measurement_request__interval_millis.invoke_i32_0(self.0)
  value
}

///|
pub fn GnssMeasurementRequest::interval_millis_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_gnss_measurement_request__is_full_tracking : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssMeasurementRequest", b"isFullTracking", b"()Z", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssMeasurementRequest#isFullTracking()>
pub fn GnssMeasurementRequest::is_full_tracking(
  self : GnssMeasurementRequest,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_gnss_measurement_request__is_full_tracking.invoke_bool_0(self.0)
  value
}

///|
pub fn GnssMeasurementRequest::is_full_tracking_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_gnss_measurement_request__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssMeasurementRequest", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssMeasurementRequest#toString()>
pub fn GnssMeasurementRequest::to_string_(
  self : GnssMeasurementRequest,
) -> String raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_gnss_measurement_request__to_string_.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
pub fn GnssMeasurementRequest::to_string__available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_gnss_measurement_request__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssMeasurementRequest", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssMeasurementRequest#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] GnssMeasurementRequest::write_to_parcel(
  self : GnssMeasurementRequest,
  parcel : T,
  flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  m_gnss_measurement_request__write_to_parcel.invoke_void_obj_i32(
    self.0,
    parcel.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn GnssMeasurementRequest::write_to_parcel_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
pub fn[T : @JniRuntime.JavaObject] GnssMeasurementRequest::cast(
  obj : T,
) -> GnssMeasurementRequest? {
  @JniRuntime.cast(obj.as_jobject())
}
