///|
/// Docs: <https://developer.android.com/reference/android/location/Location>
/// java: android.location.Location
pub struct Location(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Location with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Location with fn from_jobject(obj) {
  Location(obj)
}

///|
pub impl @JniRuntime.JavaObject for Location with fn static_class_name() {
  Some(b"android/location/Location")
}

///|
pub impl Eq for Location with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Location with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Location with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Location with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Location with Eq::{equal, not_equal}

///|
pub extend Location with Hash::{hash_combine, hash}

///|
pub extend Location with Show::{output, to_string}

///|
pub impl @debug.Debug for Location with fn to_repr(self) {
  @debug.Repr::opaque_("Location", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Location with @debug.Debug::{to_repr}

///|
pub(open) trait IsLocation {
  fn as_location(Self) -> Location
}

///|
pub impl IsLocation for Location with fn as_location(self) {
  self
}

///|
pub extend Location with IsLocation::{as_location}

///|
pub impl @AndroidOs.IsParcelable for Location with fn as_parcelable(self) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend Location with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for Location with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Location with @JavaLang.IsObject::{as_object}

///|
let f_location__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/location/Location", b"CREATOR", b"Landroid/os/Parcelable$Creator;", true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/location/Location;>;
/// Docs: <https://developer.android.com/reference/android/location/Location#CREATOR>
pub fn Location::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] {
  match f_location__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
/// Docs: <https://developer.android.com/reference/android/location/Location#FORMAT_DEGREES>
pub const Location_FORMAT_DEGREES : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/location/Location#FORMAT_MINUTES>
pub const Location_FORMAT_MINUTES : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/location/Location#FORMAT_SECONDS>
pub const Location_FORMAT_SECONDS : Int32 = 2

///|
let m_location__accuracy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/Location", b"getAccuracy", b"()F", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/Location#getAccuracy()>
pub fn Location::accuracy(self : Location) -> Float {
  let value = m_location__accuracy.invoke_f32_0(self.0)
  value
}

///|
let m_location__altitude : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/Location", b"getAltitude", b"()D", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/Location#getAltitude()>
pub fn Location::altitude(self : Location) -> Double {
  let value = m_location__altitude.invoke_f64_0(self.0)
  value
}

///|
let m_location__bearing : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/Location", b"getBearing", b"()F", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/Location#getBearing()>
pub fn Location::bearing(self : Location) -> Float {
  let value = m_location__bearing.invoke_f32_0(self.0)
  value
}

///|
let m_location__bearing_accuracy_degrees : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/Location", b"getBearingAccuracyDegrees", b"()F", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/Location#getBearingAccuracyDegrees()>
pub fn Location::bearing_accuracy_degrees(self : Location) -> Float {
  let value = m_location__bearing_accuracy_degrees.invoke_f32_0(self.0)
  value
}

///|
let m_location__bearing_to : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/Location", b"bearingTo", b"(Landroid/location/Location;)F",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/Location#bearingTo(android.location.Location)>
pub fn[T : IsLocation] Location::bearing_to(self : Location, dest : T) -> Float {
  let args = m_location__bearing_to.borrow_args(1)
  let held0 = dest.as_location().as_jobject()
  args.set_obj(0, held0)
  let value = m_location__bearing_to.invoke_f32(self.0, args)
  m_location__bearing_to.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_location__convert : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/Location", b"convert", b"(Ljava/lang/String;)D", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/Location#convert(java.lang.String)>
pub fn Location::convert(coordinate : String) -> Double {
  let args = m_location__convert.borrow_args(1)
  args.set_string(0, coordinate)
  let value = m_location__convert.invoke_static_f64(args)
  args.drop_locals()
  m_location__convert.release_args()
  value
}

///|
let m_location__convert_double_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/Location", b"convert", b"(DI)Ljava/lang/String;", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/Location#convert(double,%20int)>
pub fn Location::convert_double_int(
  coordinate : Double,
  output_type : Int32,
) -> String {
  let args = m_location__convert_double_int.borrow_args(2)
  args.set_f64(0, coordinate)
  args.set_i32(1, output_type)
  let value = m_location__convert_double_int.invoke_static_string(args)
  m_location__convert_double_int.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_location__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/Location", b"describeContents", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/Location#describeContents()>
pub fn Location::describe_contents(self : Location) -> Int32 {
  let value = m_location__describe_contents.invoke_i32_0(self.0)
  value
}

///|
let m_location__distance_between : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/Location", b"distanceBetween", b"(DDDD[F)V", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/Location#distanceBetween(double,%20double,%20double,%20double,%20float[])>
pub fn Location::distance_between(
  start_latitude : Double,
  start_longitude : Double,
  end_latitude : Double,
  end_longitude : Double,
  results : @JniRuntime.JFloatArray,
) -> Unit {
  let args = m_location__distance_between.borrow_args(5)
  args.set_f64(0, start_latitude)
  args.set_f64(1, start_longitude)
  args.set_f64(2, end_latitude)
  args.set_f64(3, end_longitude)
  let held4 = results.as_jobject()
  args.set_obj(4, held4)
  m_location__distance_between.invoke_static_void(args)
  m_location__distance_between.release_args()
  @JniRuntime.keepalive(held4)
}

///|
let m_location__distance_to : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/Location", b"distanceTo", b"(Landroid/location/Location;)F",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/Location#distanceTo(android.location.Location)>
pub fn[T : IsLocation] Location::distance_to(
  self : Location,
  dest : T,
) -> Float {
  let args = m_location__distance_to.borrow_args(1)
  let held0 = dest.as_location().as_jobject()
  args.set_obj(0, held0)
  let value = m_location__distance_to.invoke_f32(self.0, args)
  m_location__distance_to.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_location__dump : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/Location", b"dump", b"(Landroid/util/Printer;Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/Location#dump(android.util.Printer,%20java.lang.String)>
pub fn[T : @AndroidUtil.IsPrinter] Location::dump(
  self : Location,
  pw : T,
  prefix : String?,
) -> Unit {
  let args = m_location__dump.borrow_args(2)
  let held0 = pw.as_printer().as_jobject()
  args.set_obj(0, held0)
  args.set_string_opt(1, prefix)
  m_location__dump.invoke_void(self.0, args)
  args.drop_locals()
  m_location__dump.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_location__elapsed_realtime_age_millis : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/Location", b"getElapsedRealtimeAgeMillis", b"()J", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/Location#getElapsedRealtimeAgeMillis()>
pub fn Location::elapsed_realtime_age_millis(
  self : Location,
) -> Int64 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_location__elapsed_realtime_age_millis.invoke_i64_0(self.0)
  value
}

///|
pub fn Location::elapsed_realtime_age_millis_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_location__elapsed_realtime_millis : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/Location", b"getElapsedRealtimeMillis", b"()J", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/Location#getElapsedRealtimeMillis()>
pub fn Location::elapsed_realtime_millis(
  self : Location,
) -> Int64 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_location__elapsed_realtime_millis.invoke_i64_0(self.0)
  value
}

///|
pub fn Location::elapsed_realtime_millis_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_location__elapsed_realtime_nanos : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/Location", b"getElapsedRealtimeNanos", b"()J", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/Location#getElapsedRealtimeNanos()>
pub fn Location::elapsed_realtime_nanos(self : Location) -> Int64 {
  let value = m_location__elapsed_realtime_nanos.invoke_i64_0(self.0)
  value
}

///|
let m_location__elapsed_realtime_uncertainty_nanos : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/Location", b"getElapsedRealtimeUncertaintyNanos", b"()D", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/Location#getElapsedRealtimeUncertaintyNanos()>
pub fn Location::elapsed_realtime_uncertainty_nanos(
  self : Location,
) -> Double raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_location__elapsed_realtime_uncertainty_nanos.invoke_f64_0(
    self.0,
  )
  value
}

///|
pub fn Location::elapsed_realtime_uncertainty_nanos_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_location__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/Location", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/Location#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] Location::equals(
  self : Location,
  o : T?,
) -> Bool {
  let held0 = match o {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_location__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
let m_location__extras : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/Location", b"getExtras", b"()Landroid/os/Bundle;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/Location#getExtras()>
pub fn Location::extras(self : Location) -> @AndroidOs.Bundle? {
  let value = m_location__extras.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidOs.Bundle::from_jobject(obj))
  }
}

///|
let m_location__get_elapsed_realtime_age_millis : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/Location", b"getElapsedRealtimeAgeMillis", b"(J)J", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/Location#getElapsedRealtimeAgeMillis(long)>
pub fn Location::get_elapsed_realtime_age_millis(
  self : Location,
  reference_realtime_ms : Int64,
) -> Int64 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_location__get_elapsed_realtime_age_millis.borrow_args(1)
  args.set_i64(0, reference_realtime_ms)
  let value = m_location__get_elapsed_realtime_age_millis.invoke_i64(
    self.0,
    args,
  )
  m_location__get_elapsed_realtime_age_millis.release_args()
  value
}

///|
pub fn Location::get_elapsed_realtime_age_millis_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_location__has_accuracy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/Location", b"hasAccuracy", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/Location#hasAccuracy()>
pub fn Location::has_accuracy(self : Location) -> Bool {
  let value = m_location__has_accuracy.invoke_bool_0(self.0)
  value
}

///|
let m_location__has_altitude : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/Location", b"hasAltitude", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/Location#hasAltitude()>
pub fn Location::has_altitude(self : Location) -> Bool {
  let value = m_location__has_altitude.invoke_bool_0(self.0)
  value
}

///|
let m_location__has_bearing : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/Location", b"hasBearing", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/Location#hasBearing()>
pub fn Location::has_bearing(self : Location) -> Bool {
  let value = m_location__has_bearing.invoke_bool_0(self.0)
  value
}

///|
let m_location__has_bearing_accuracy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/Location", b"hasBearingAccuracy", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/Location#hasBearingAccuracy()>
pub fn Location::has_bearing_accuracy(self : Location) -> Bool {
  let value = m_location__has_bearing_accuracy.invoke_bool_0(self.0)
  value
}

///|
let m_location__has_elapsed_realtime_uncertainty_nanos : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/Location", b"hasElapsedRealtimeUncertaintyNanos", b"()Z", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/Location#hasElapsedRealtimeUncertaintyNanos()>
pub fn Location::has_elapsed_realtime_uncertainty_nanos(
  self : Location,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_location__has_elapsed_realtime_uncertainty_nanos.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn Location::has_elapsed_realtime_uncertainty_nanos_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_location__has_msl_altitude : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/Location", b"hasMslAltitude", b"()Z", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/Location#hasMslAltitude()>
pub fn Location::has_msl_altitude(
  self : Location,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_location__has_msl_altitude.invoke_bool_0(self.0)
  value
}

///|
pub fn Location::has_msl_altitude_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_location__has_msl_altitude_accuracy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/Location", b"hasMslAltitudeAccuracy", b"()Z", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/Location#hasMslAltitudeAccuracy()>
pub fn Location::has_msl_altitude_accuracy(
  self : Location,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_location__has_msl_altitude_accuracy.invoke_bool_0(self.0)
  value
}

///|
pub fn Location::has_msl_altitude_accuracy_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_location__has_speed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/Location", b"hasSpeed", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/Location#hasSpeed()>
pub fn Location::has_speed(self : Location) -> Bool {
  let value = m_location__has_speed.invoke_bool_0(self.0)
  value
}

///|
let m_location__has_speed_accuracy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/Location", b"hasSpeedAccuracy", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/Location#hasSpeedAccuracy()>
pub fn Location::has_speed_accuracy(self : Location) -> Bool {
  let value = m_location__has_speed_accuracy.invoke_bool_0(self.0)
  value
}

///|
let m_location__has_vertical_accuracy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/Location", b"hasVerticalAccuracy", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/Location#hasVerticalAccuracy()>
pub fn Location::has_vertical_accuracy(self : Location) -> Bool {
  let value = m_location__has_vertical_accuracy.invoke_bool_0(self.0)
  value
}

///|
let m_location__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/Location", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/Location#hashCode()>
pub fn Location::hash_code(self : Location) -> Int32 {
  let value = m_location__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_location__is_complete : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/Location", b"isComplete", b"()Z", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/Location#isComplete()>
pub fn Location::is_complete(
  self : Location,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_location__is_complete.invoke_bool_0(self.0)
  value
}

///|
pub fn Location::is_complete_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_location__is_from_mock_provider : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/Location", b"isFromMockProvider", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/Location#isFromMockProvider()>
pub fn Location::is_from_mock_provider(self : Location) -> Bool {
  let value = m_location__is_from_mock_provider.invoke_bool_0(self.0)
  value
}

///|
let m_location__is_mock : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/Location", b"isMock", b"()Z", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/Location#isMock()>
pub fn Location::is_mock(self : Location) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_location__is_mock.invoke_bool_0(self.0)
  value
}

///|
pub fn Location::is_mock_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_location__latitude : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/Location", b"getLatitude", b"()D", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/Location#getLatitude()>
pub fn Location::latitude(self : Location) -> Double {
  let value = m_location__latitude.invoke_f64_0(self.0)
  value
}

///|
let m_location__longitude : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/Location", b"getLongitude", b"()D", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/Location#getLongitude()>
pub fn Location::longitude(self : Location) -> Double {
  let value = m_location__longitude.invoke_f64_0(self.0)
  value
}

///|
let m_location__msl_altitude_accuracy_meters : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/Location", b"getMslAltitudeAccuracyMeters", b"()F", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/Location#getMslAltitudeAccuracyMeters()>
pub fn Location::msl_altitude_accuracy_meters(
  self : Location,
) -> Float raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_location__msl_altitude_accuracy_meters.invoke_f32_0(self.0)
  value
}

///|
pub fn Location::msl_altitude_accuracy_meters_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_location__msl_altitude_meters : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/Location", b"getMslAltitudeMeters", b"()D", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/Location#getMslAltitudeMeters()>
pub fn Location::msl_altitude_meters(
  self : Location,
) -> Double raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_location__msl_altitude_meters.invoke_f64_0(self.0)
  value
}

///|
pub fn Location::msl_altitude_meters_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_location__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/Location", b"<init>", b"(Landroid/location/Location;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/Location#Location(android.location.Location)>
pub fn[T : IsLocation] Location::new(location : T) -> Location {
  let made = m_location__new.invoke_new_obj(location.as_location().as_jobject())
  match made {
    Some(obj) => Location::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Location::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_location__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/Location", b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/Location#Location(java.lang.String)>
pub fn Location::new_string(provider : String?) -> Location {
  let args = m_location__new_string.borrow_args(1)
  args.set_string_opt(0, provider)
  let made = m_location__new_string.invoke_new(args)
  args.drop_locals()
  m_location__new_string.release_args()
  match made {
    Some(obj) => Location::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Location::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_location__provider : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/Location", b"getProvider", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/Location#getProvider()>
pub fn Location::provider(self : Location) -> String? {
  let value = m_location__provider.invoke_string_0(self.0)
  value
}

///|
let m_location__remove_accuracy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/Location", b"removeAccuracy", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/Location#removeAccuracy()>
pub fn Location::remove_accuracy(self : Location) -> Unit {
  m_location__remove_accuracy.invoke_void_0(self.0)
}

///|
let m_location__remove_altitude : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/Location", b"removeAltitude", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/Location#removeAltitude()>
pub fn Location::remove_altitude(self : Location) -> Unit {
  m_location__remove_altitude.invoke_void_0(self.0)
}

///|
let m_location__remove_bearing : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/Location", b"removeBearing", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/Location#removeBearing()>
pub fn Location::remove_bearing(self : Location) -> Unit {
  m_location__remove_bearing.invoke_void_0(self.0)
}

///|
let m_location__remove_bearing_accuracy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/Location", b"removeBearingAccuracy", b"()V", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/Location#removeBearingAccuracy()>
pub fn Location::remove_bearing_accuracy(
  self : Location,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  m_location__remove_bearing_accuracy.invoke_void_0(self.0)
}

///|
pub fn Location::remove_bearing_accuracy_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_location__remove_elapsed_realtime_uncertainty_nanos : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/Location", b"removeElapsedRealtimeUncertaintyNanos", b"()V",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/Location#removeElapsedRealtimeUncertaintyNanos()>
pub fn Location::remove_elapsed_realtime_uncertainty_nanos(
  self : Location,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  m_location__remove_elapsed_realtime_uncertainty_nanos.invoke_void_0(self.0)
}

///|
pub fn Location::remove_elapsed_realtime_uncertainty_nanos_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_location__remove_msl_altitude : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/Location", b"removeMslAltitude", b"()V", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/Location#removeMslAltitude()>
pub fn Location::remove_msl_altitude(
  self : Location,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  m_location__remove_msl_altitude.invoke_void_0(self.0)
}

///|
pub fn Location::remove_msl_altitude_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_location__remove_msl_altitude_accuracy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/Location", b"removeMslAltitudeAccuracy", b"()V", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/Location#removeMslAltitudeAccuracy()>
pub fn Location::remove_msl_altitude_accuracy(
  self : Location,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  m_location__remove_msl_altitude_accuracy.invoke_void_0(self.0)
}

///|
pub fn Location::remove_msl_altitude_accuracy_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_location__remove_speed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/Location", b"removeSpeed", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/Location#removeSpeed()>
pub fn Location::remove_speed(self : Location) -> Unit {
  m_location__remove_speed.invoke_void_0(self.0)
}

///|
let m_location__remove_speed_accuracy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/Location", b"removeSpeedAccuracy", b"()V", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/Location#removeSpeedAccuracy()>
pub fn Location::remove_speed_accuracy(
  self : Location,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  m_location__remove_speed_accuracy.invoke_void_0(self.0)
}

///|
pub fn Location::remove_speed_accuracy_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_location__remove_vertical_accuracy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/Location", b"removeVerticalAccuracy", b"()V", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/Location#removeVerticalAccuracy()>
pub fn Location::remove_vertical_accuracy(
  self : Location,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  m_location__remove_vertical_accuracy.invoke_void_0(self.0)
}

///|
pub fn Location::remove_vertical_accuracy_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_location__reset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/Location", b"reset", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/Location#reset()>
pub fn Location::reset(self : Location) -> Unit {
  m_location__reset.invoke_void_0(self.0)
}

///|
let m_location__set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/Location", b"set", b"(Landroid/location/Location;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/Location#set(android.location.Location)>
pub fn[T : IsLocation] Location::set(self : Location, location : T) -> Unit {
  m_location__set.invoke_void_obj(self.0, location.as_location().as_jobject())
}

///|
let m_location__set_accuracy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/Location", b"setAccuracy", b"(F)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/Location#setAccuracy(float)>
pub fn Location::set_accuracy(
  self : Location,
  horizontal_accuracy_meters : Float,
) -> Unit {
  m_location__set_accuracy.invoke_void_f32(self.0, horizontal_accuracy_meters)
}

///|
let m_location__set_altitude : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/Location", b"setAltitude", b"(D)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/Location#setAltitude(double)>
pub fn Location::set_altitude(
  self : Location,
  altitude_meters : Double,
) -> Unit {
  m_location__set_altitude.invoke_void_f64(self.0, altitude_meters)
}

///|
let m_location__set_bearing : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/Location", b"setBearing", b"(F)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/Location#setBearing(float)>
pub fn Location::set_bearing(self : Location, bearing_degrees : Float) -> Unit {
  m_location__set_bearing.invoke_void_f32(self.0, bearing_degrees)
}

///|
let m_location__set_bearing_accuracy_degrees : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/Location", b"setBearingAccuracyDegrees", b"(F)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/Location#setBearingAccuracyDegrees(float)>
pub fn Location::set_bearing_accuracy_degrees(
  self : Location,
  bearing_accuracy_degrees : Float,
) -> Unit {
  m_location__set_bearing_accuracy_degrees.invoke_void_f32(
    self.0,
    bearing_accuracy_degrees,
  )
}

///|
let m_location__set_elapsed_realtime_nanos : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/Location", b"setElapsedRealtimeNanos", b"(J)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/Location#setElapsedRealtimeNanos(long)>
pub fn Location::set_elapsed_realtime_nanos(
  self : Location,
  elapsed_realtime_ns : Int64,
) -> Unit {
  m_location__set_elapsed_realtime_nanos.invoke_void_i64(
    self.0,
    elapsed_realtime_ns,
  )
}

///|
let m_location__set_elapsed_realtime_uncertainty_nanos : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/Location", b"setElapsedRealtimeUncertaintyNanos", b"(D)V", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/Location#setElapsedRealtimeUncertaintyNanos(double)>
pub fn Location::set_elapsed_realtime_uncertainty_nanos(
  self : Location,
  elapsed_realtime_uncertainty_ns : Double,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_location__set_elapsed_realtime_uncertainty_nanos.invoke_void_f64(
    self.0,
    elapsed_realtime_uncertainty_ns,
  )
}

///|
pub fn Location::set_elapsed_realtime_uncertainty_nanos_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_location__set_extras : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/Location", b"setExtras", b"(Landroid/os/Bundle;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/Location#setExtras(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] Location::set_extras(
  self : Location,
  extras : T?,
) -> Unit {
  let held0 = match extras {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  m_location__set_extras.invoke_void_obj(self.0, held0)
}

///|
let m_location__set_latitude : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/Location", b"setLatitude", b"(D)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/Location#setLatitude(double)>
pub fn Location::set_latitude(
  self : Location,
  latitude_degrees : Double,
) -> Unit {
  m_location__set_latitude.invoke_void_f64(self.0, latitude_degrees)
}

///|
let m_location__set_longitude : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/Location", b"setLongitude", b"(D)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/Location#setLongitude(double)>
pub fn Location::set_longitude(
  self : Location,
  longitude_degrees : Double,
) -> Unit {
  m_location__set_longitude.invoke_void_f64(self.0, longitude_degrees)
}

///|
let m_location__set_mock : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/Location", b"setMock", b"(Z)V", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/Location#setMock(boolean)>
pub fn Location::set_mock(
  self : Location,
  mock : Bool,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  m_location__set_mock.invoke_void_bool(self.0, mock)
}

///|
pub fn Location::set_mock_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_location__set_msl_altitude_accuracy_meters : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/Location", b"setMslAltitudeAccuracyMeters", b"(F)V", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/Location#setMslAltitudeAccuracyMeters(float)>
pub fn Location::set_msl_altitude_accuracy_meters(
  self : Location,
  msl_altitude_accuracy_meters : Float,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  m_location__set_msl_altitude_accuracy_meters.invoke_void_f32(
    self.0,
    msl_altitude_accuracy_meters,
  )
}

///|
pub fn Location::set_msl_altitude_accuracy_meters_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_location__set_msl_altitude_meters : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/Location", b"setMslAltitudeMeters", b"(D)V", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/Location#setMslAltitudeMeters(double)>
pub fn Location::set_msl_altitude_meters(
  self : Location,
  msl_altitude_meters : Double,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  m_location__set_msl_altitude_meters.invoke_void_f64(
    self.0,
    msl_altitude_meters,
  )
}

///|
pub fn Location::set_msl_altitude_meters_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_location__set_provider : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/Location", b"setProvider", b"(Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/Location#setProvider(java.lang.String)>
pub fn Location::set_provider(self : Location, provider : String?) -> Unit {
  let args = m_location__set_provider.borrow_args(1)
  args.set_string_opt(0, provider)
  m_location__set_provider.invoke_void(self.0, args)
  args.drop_locals()
  m_location__set_provider.release_args()
}

///|
let m_location__set_speed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/Location", b"setSpeed", b"(F)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/Location#setSpeed(float)>
pub fn Location::set_speed(
  self : Location,
  speed_meters_per_second : Float,
) -> Unit {
  m_location__set_speed.invoke_void_f32(self.0, speed_meters_per_second)
}

///|
let m_location__set_speed_accuracy_meters_per_second : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/Location", b"setSpeedAccuracyMetersPerSecond", b"(F)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/Location#setSpeedAccuracyMetersPerSecond(float)>
pub fn Location::set_speed_accuracy_meters_per_second(
  self : Location,
  speed_accuracy_meter_per_second : Float,
) -> Unit {
  m_location__set_speed_accuracy_meters_per_second.invoke_void_f32(
    self.0,
    speed_accuracy_meter_per_second,
  )
}

///|
let m_location__set_time : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/Location", b"setTime", b"(J)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/Location#setTime(long)>
pub fn Location::set_time(self : Location, time_ms : Int64) -> Unit {
  m_location__set_time.invoke_void_i64(self.0, time_ms)
}

///|
let m_location__set_vertical_accuracy_meters : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/Location", b"setVerticalAccuracyMeters", b"(F)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/Location#setVerticalAccuracyMeters(float)>
pub fn Location::set_vertical_accuracy_meters(
  self : Location,
  altitude_accuracy_meters : Float,
) -> Unit {
  m_location__set_vertical_accuracy_meters.invoke_void_f32(
    self.0,
    altitude_accuracy_meters,
  )
}

///|
let m_location__speed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/Location", b"getSpeed", b"()F", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/Location#getSpeed()>
pub fn Location::speed(self : Location) -> Float {
  let value = m_location__speed.invoke_f32_0(self.0)
  value
}

///|
let m_location__speed_accuracy_meters_per_second : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/Location", b"getSpeedAccuracyMetersPerSecond", b"()F", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/Location#getSpeedAccuracyMetersPerSecond()>
pub fn Location::speed_accuracy_meters_per_second(self : Location) -> Float {
  let value = m_location__speed_accuracy_meters_per_second.invoke_f32_0(self.0)
  value
}

///|
let m_location__time : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/Location", b"getTime", b"()J", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/Location#getTime()>
pub fn Location::time(self : Location) -> Int64 {
  let value = m_location__time.invoke_i64_0(self.0)
  value
}

///|
let m_location__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/Location", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/Location#toString()>
pub fn Location::to_string_(self : Location) -> String {
  let value = m_location__to_string_.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_location__vertical_accuracy_meters : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/Location", b"getVerticalAccuracyMeters", b"()F", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/Location#getVerticalAccuracyMeters()>
pub fn Location::vertical_accuracy_meters(self : Location) -> Float {
  let value = m_location__vertical_accuracy_meters.invoke_f32_0(self.0)
  value
}

///|
let m_location__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/Location", b"writeToParcel", b"(Landroid/os/Parcel;I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/Location#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] Location::write_to_parcel(
  self : Location,
  parcel : T,
  flags : Int32,
) -> Unit {
  m_location__write_to_parcel.invoke_void_obj_i32(
    self.0,
    parcel.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] Location::cast(obj : T) -> Location? {
  @JniRuntime.cast(obj.as_jobject())
}
