///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/LocationRequest>
/// java: android.location.LocationRequest
pub struct LocationRequest(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LocationRequest with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LocationRequest with fn from_jobject(obj) {
  LocationRequest(obj)
}

///|
pub impl @JniRuntime.JavaObject for LocationRequest with fn static_class_name() {
  Some(b"android/location/LocationRequest")
}

///|
pub impl Eq for LocationRequest with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LocationRequest with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LocationRequest with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LocationRequest with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LocationRequest with Eq::{equal, not_equal}

///|
pub extend LocationRequest with Hash::{hash_combine, hash}

///|
pub extend LocationRequest with Show::{output, to_string}

///|
pub impl @debug.Debug for LocationRequest with fn to_repr(self) {
  @debug.Repr::opaque_(
    "LocationRequest",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LocationRequest with @debug.Debug::{to_repr}

///|
pub(open) trait IsLocationRequest {
  fn as_location_request(Self) -> LocationRequest
}

///|
pub impl IsLocationRequest for LocationRequest with fn as_location_request(self) {
  self
}

///|
pub extend LocationRequest with IsLocationRequest::{as_location_request}

///|
pub impl @AndroidOs.IsParcelable for LocationRequest with fn as_parcelable(self) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend LocationRequest with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for LocationRequest with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LocationRequest with @JavaLang.IsObject::{as_object}

///|
let f_location_request__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/location/LocationRequest", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/location/LocationRequest;>;
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/LocationRequest#CREATOR>
pub fn LocationRequest::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  match f_location_request__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
pub fn LocationRequest::creator_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
/// Docs: <https://developer.android.com/reference/android/location/LocationRequest#PASSIVE_INTERVAL>
pub const LocationRequest_PASSIVE_INTERVAL : Int64 = 9223372036854775807L

///|
/// Docs: <https://developer.android.com/reference/android/location/LocationRequest#QUALITY_BALANCED_POWER_ACCURACY>
pub const LocationRequest_QUALITY_BALANCED_POWER_ACCURACY : Int32 = 102

///|
/// Docs: <https://developer.android.com/reference/android/location/LocationRequest#QUALITY_HIGH_ACCURACY>
pub const LocationRequest_QUALITY_HIGH_ACCURACY : Int32 = 100

///|
/// Docs: <https://developer.android.com/reference/android/location/LocationRequest#QUALITY_LOW_POWER>
pub const LocationRequest_QUALITY_LOW_POWER : Int32 = 104

///|
let m_location_request__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/LocationRequest", b"describeContents", b"()I", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/LocationRequest#describeContents()>
pub fn LocationRequest::describe_contents(
  self : LocationRequest,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_location_request__describe_contents.invoke_i32_0(self.0)
  value
}

///|
pub fn LocationRequest::describe_contents_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_location_request__duration_millis : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/LocationRequest", b"getDurationMillis", b"()J", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/LocationRequest#getDurationMillis()>
pub fn LocationRequest::duration_millis(
  self : LocationRequest,
) -> Int64 raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_location_request__duration_millis.invoke_i64_0(self.0)
  value
}

///|
pub fn LocationRequest::duration_millis_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_location_request__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/LocationRequest", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/LocationRequest#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] LocationRequest::equals(
  self : LocationRequest,
  o : T,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_location_request__equals.invoke_bool_obj(
    self.0,
    o.as_object().as_jobject(),
  )
  value
}

///|
pub fn LocationRequest::equals_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_location_request__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/LocationRequest", b"hashCode", b"()I", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/LocationRequest#hashCode()>
pub fn LocationRequest::hash_code(
  self : LocationRequest,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_location_request__hash_code.invoke_i32_0(self.0)
  value
}

///|
pub fn LocationRequest::hash_code_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_location_request__interval_millis : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/LocationRequest", b"getIntervalMillis", b"()J", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/LocationRequest#getIntervalMillis()>
pub fn LocationRequest::interval_millis(
  self : LocationRequest,
) -> Int64 raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_location_request__interval_millis.invoke_i64_0(self.0)
  value
}

///|
pub fn LocationRequest::interval_millis_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_location_request__max_update_delay_millis : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/LocationRequest", b"getMaxUpdateDelayMillis", b"()J", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/LocationRequest#getMaxUpdateDelayMillis()>
pub fn LocationRequest::max_update_delay_millis(
  self : LocationRequest,
) -> Int64 raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_location_request__max_update_delay_millis.invoke_i64_0(self.0)
  value
}

///|
pub fn LocationRequest::max_update_delay_millis_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_location_request__max_updates : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/LocationRequest", b"getMaxUpdates", b"()I", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/LocationRequest#getMaxUpdates()>
pub fn LocationRequest::max_updates(
  self : LocationRequest,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_location_request__max_updates.invoke_i32_0(self.0)
  value
}

///|
pub fn LocationRequest::max_updates_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_location_request__min_update_distance_meters : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/LocationRequest", b"getMinUpdateDistanceMeters", b"()F", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/LocationRequest#getMinUpdateDistanceMeters()>
pub fn LocationRequest::min_update_distance_meters(
  self : LocationRequest,
) -> Float raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_location_request__min_update_distance_meters.invoke_f32_0(
    self.0,
  )
  value
}

///|
pub fn LocationRequest::min_update_distance_meters_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_location_request__min_update_interval_millis : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/LocationRequest", b"getMinUpdateIntervalMillis", b"()J", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/LocationRequest#getMinUpdateIntervalMillis()>
pub fn LocationRequest::min_update_interval_millis(
  self : LocationRequest,
) -> Int64 raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_location_request__min_update_interval_millis.invoke_i64_0(
    self.0,
  )
  value
}

///|
pub fn LocationRequest::min_update_interval_millis_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_location_request__quality : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/LocationRequest", b"getQuality", b"()I", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/LocationRequest#getQuality()>
pub fn LocationRequest::quality(
  self : LocationRequest,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_location_request__quality.invoke_i32_0(self.0)
  value
}

///|
pub fn LocationRequest::quality_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_location_request__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/LocationRequest", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/LocationRequest#toString()>
pub fn LocationRequest::to_string_(
  self : LocationRequest,
) -> String raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_location_request__to_string_.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
pub fn LocationRequest::to_string__available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_location_request__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/LocationRequest", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/LocationRequest#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] LocationRequest::write_to_parcel(
  self : LocationRequest,
  parcel : T,
  flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  m_location_request__write_to_parcel.invoke_void_obj_i32(
    self.0,
    parcel.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn LocationRequest::write_to_parcel_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
pub fn[T : @JniRuntime.JavaObject] LocationRequest::cast(
  obj : T,
) -> LocationRequest? {
  @JniRuntime.cast(obj.as_jobject())
}
