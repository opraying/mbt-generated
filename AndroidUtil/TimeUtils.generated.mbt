///|
/// A class containing utility methods related to time zones.
/// Docs: <https://developer.android.com/reference/android/util/TimeUtils>
/// java: android.util.TimeUtils
pub struct TimeUtils(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TimeUtils with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TimeUtils with fn from_jobject(obj) {
  TimeUtils(obj)
}

///|
pub impl @JniRuntime.JavaObject for TimeUtils with fn static_class_name() {
  Some(b"android/util/TimeUtils")
}

///|
pub impl Eq for TimeUtils with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TimeUtils with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TimeUtils with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TimeUtils with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TimeUtils with Eq::{equal, not_equal}

///|
pub extend TimeUtils with Hash::{hash_combine, hash}

///|
pub extend TimeUtils with Show::{output, to_string}

///|
pub impl @debug.Debug for TimeUtils with fn to_repr(self) {
  @debug.Repr::opaque_("TimeUtils", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend TimeUtils with @debug.Debug::{to_repr}

///|
pub(open) trait IsTimeUtils {
  fn as_time_utils(Self) -> TimeUtils
}

///|
pub impl IsTimeUtils for TimeUtils with fn as_time_utils(self) {
  self
}

///|
pub extend TimeUtils with IsTimeUtils::{as_time_utils}

///|
pub impl @JavaLang.IsObject for TimeUtils with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TimeUtils with @JavaLang.IsObject::{as_object}

///|
let m_time_utils__get_time_zone : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/TimeUtils", b"getTimeZone", b"(IZJLjava/lang/String;)Ljava/util/TimeZone;",
  true,
)

///|
/// Tries to return a time zone that would have had the specified offset and DST value at the specified moment in the specified country.
/// Docs: <https://developer.android.com/reference/android/util/TimeUtils#getTimeZone(int,%20boolean,%20long,%20java.lang.String)>
pub fn TimeUtils::get_time_zone(
  offset : Int32,
  dst : Bool,
  when : Int64,
  country : String,
) -> @JavaUtil.TimeZone? {
  let args = m_time_utils__get_time_zone.borrow_args(4)
  args.set_i32(0, offset)
  args.set_bool(1, dst)
  args.set_i64(2, when)
  args.set_string(3, country)
  let value = m_time_utils__get_time_zone.invoke_static_obj(args)
  args.drop_locals()
  m_time_utils__get_time_zone.release_args()
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.TimeZone::from_jobject(obj))
  }
}

///|
let m_time_utils__get_time_zone_ids_for_country_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/TimeUtils", b"getTimeZoneIdsForCountryCode", b"(Ljava/lang/String;)Ljava/util/List;",
  true,
)

///|
/// Returns time zone IDs for time zones known to be associated with a country.
/// signature: (Ljava/lang/String;)Ljava/util/List<Ljava/lang/String;>;
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/util/TimeUtils#getTimeZoneIdsForCountryCode(java.lang.String)>
pub fn TimeUtils::get_time_zone_ids_for_country_code(
  country_code : String,
) -> @JavaUtil.List[@JavaLang.JString]? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_time_utils__get_time_zone_ids_for_country_code.borrow_args(1)
  args.set_string(0, country_code)
  let value = m_time_utils__get_time_zone_ids_for_country_code.invoke_static_obj(
    args,
  )
  args.drop_locals()
  m_time_utils__get_time_zone_ids_for_country_code.release_args()
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.List::from_jobject(obj))
  }
}

///|
pub fn TimeUtils::get_time_zone_ids_for_country_code_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_time_utils__is_time_between : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/TimeUtils", b"isTimeBetween", b"(Ljava/time/LocalTime;Ljava/time/LocalTime;Ljava/time/LocalTime;)Z",
  true,
)

///|
/// This method is used to find if a clock time is inclusively between two other clock times
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/util/TimeUtils#isTimeBetween(java.time.LocalTime,%20java.time.LocalTime,%20java.time.LocalTime)>
pub fn[
  T0 : @JavaTime.IsLocalTime,
  T1 : @JavaTime.IsLocalTime,
  T2 : @JavaTime.IsLocalTime,
] TimeUtils::is_time_between(
  reference : T0,
  start : T1,
  end : T2,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_time_utils__is_time_between.borrow_args(3)
  let held0 = reference.as_local_time().as_jobject()
  args.set_obj(0, held0)
  let held1 = start.as_local_time().as_jobject()
  args.set_obj(1, held1)
  let held2 = end.as_local_time().as_jobject()
  args.set_obj(2, held2)
  let value = m_time_utils__is_time_between.invoke_static_bool(args)
  m_time_utils__is_time_between.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  value
}

///|
pub fn TimeUtils::is_time_between_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_time_utils__time_zone_database_version : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/TimeUtils", b"getTimeZoneDatabaseVersion", b"()Ljava/lang/String;",
  true,
)

///|
/// Returns a String indicating the version of the time zone database currently in use.
/// Docs: <https://developer.android.com/reference/android/util/TimeUtils#getTimeZoneDatabaseVersion()>
pub fn TimeUtils::time_zone_database_version() -> String? {
  let value = m_time_utils__time_zone_database_version.invoke_static_string_0()
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] TimeUtils::cast(obj : T) -> TimeUtils? {
  @JniRuntime.cast(obj.as_jobject())
}
