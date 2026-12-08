///|
/// CalendarCache stores some settings for calendar including the current time zone for the instances.
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.CalendarCache>
/// java: android.provider.CalendarContract$CalendarCache
pub struct CalendarContract_CalendarCache(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CalendarContract_CalendarCache with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CalendarContract_CalendarCache with fn from_jobject(
  obj,
) {
  CalendarContract_CalendarCache(obj)
}

///|
pub impl @JniRuntime.JavaObject for CalendarContract_CalendarCache with fn static_class_name() {
  Some(b"android/provider/CalendarContract$CalendarCache")
}

///|
pub impl Eq for CalendarContract_CalendarCache with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CalendarContract_CalendarCache with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CalendarContract_CalendarCache with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CalendarContract_CalendarCache with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CalendarContract_CalendarCache with Eq::{equal, not_equal}

///|
pub extend CalendarContract_CalendarCache with Hash::{hash_combine, hash}

///|
pub extend CalendarContract_CalendarCache with Show::{output, to_string}

///|
pub impl @debug.Debug for CalendarContract_CalendarCache with fn to_repr(self) {
  @debug.Repr::opaque_(
    "CalendarContract_CalendarCache",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CalendarContract_CalendarCache with @debug.Debug::{to_repr}

///|
pub(open) trait IsCalendarContract_CalendarCache {
  fn as_calendar_contract_calendar_cache(Self) -> CalendarContract_CalendarCache
}

///|
pub impl IsCalendarContract_CalendarCache for CalendarContract_CalendarCache with fn as_calendar_contract_calendar_cache(
  self,
) {
  self
}

///|
pub extend CalendarContract_CalendarCache with IsCalendarContract_CalendarCache::{
  as_calendar_contract_calendar_cache,
}

///|
pub impl IsCalendarContract_CalendarCacheColumns for CalendarContract_CalendarCache with fn as_calendar_contract_calendar_cache_columns(
  self,
) {
  CalendarContract_CalendarCacheColumns::from_jobject(self.0)
}

///|
pub extend CalendarContract_CalendarCache with IsCalendarContract_CalendarCacheColumns::{
  as_calendar_contract_calendar_cache_columns,
}

///|
pub impl @JavaLang.IsObject for CalendarContract_CalendarCache with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CalendarContract_CalendarCache with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.CalendarCache#KEY_TIMEZONE_INSTANCES>
pub const CalendarContract_CalendarCache_KEY_TIMEZONE_INSTANCES : String = "timezoneInstances"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.CalendarCache#KEY_TIMEZONE_INSTANCES_PREVIOUS>
pub const CalendarContract_CalendarCache_KEY_TIMEZONE_INSTANCES_PREVIOUS : String = "timezoneInstancesPrevious"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.CalendarCache#KEY_TIMEZONE_TYPE>
pub const CalendarContract_CalendarCache_KEY_TIMEZONE_TYPE : String = "timezoneType"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.CalendarCache#TIMEZONE_TYPE_AUTO>
pub const CalendarContract_CalendarCache_TIMEZONE_TYPE_AUTO : String = "auto"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.CalendarCache#TIMEZONE_TYPE_HOME>
pub const CalendarContract_CalendarCache_TIMEZONE_TYPE_HOME : String = "home"

///|
let f_calendar_contract_calendar_cache__uri : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/provider/CalendarContract$CalendarCache", b"URI", b"Landroid/net/Uri;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.CalendarCache#URI>
pub fn CalendarContract_CalendarCache::get_uri() -> @AndroidNet.Uri? {
  match f_calendar_contract_calendar_cache__uri.get_static_obj() {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] CalendarContract_CalendarCache::cast(
  obj : T,
) -> CalendarContract_CalendarCache? {
  @JniRuntime.cast(obj.as_jobject())
}
