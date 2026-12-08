///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.CalendarCacheColumns>
/// java: android.provider.CalendarContract$CalendarCacheColumns
pub struct CalendarContract_CalendarCacheColumns(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CalendarContract_CalendarCacheColumns with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CalendarContract_CalendarCacheColumns with fn from_jobject(
  obj,
) {
  CalendarContract_CalendarCacheColumns(obj)
}

///|
pub impl @JniRuntime.JavaObject for CalendarContract_CalendarCacheColumns with fn static_class_name() {
  Some(b"android/provider/CalendarContract$CalendarCacheColumns")
}

///|
pub impl Eq for CalendarContract_CalendarCacheColumns with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CalendarContract_CalendarCacheColumns with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CalendarContract_CalendarCacheColumns with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CalendarContract_CalendarCacheColumns with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CalendarContract_CalendarCacheColumns with Eq::{equal, not_equal}

///|
pub extend CalendarContract_CalendarCacheColumns with Hash::{hash_combine, hash}

///|
pub extend CalendarContract_CalendarCacheColumns with Show::{output, to_string}

///|
pub impl @debug.Debug for CalendarContract_CalendarCacheColumns with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "CalendarContract_CalendarCacheColumns",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CalendarContract_CalendarCacheColumns with @debug.Debug::{to_repr}

///|
pub(open) trait IsCalendarContract_CalendarCacheColumns {
  fn as_calendar_contract_calendar_cache_columns(Self) -> CalendarContract_CalendarCacheColumns
}

///|
pub impl IsCalendarContract_CalendarCacheColumns for CalendarContract_CalendarCacheColumns with fn as_calendar_contract_calendar_cache_columns(
  self,
) {
  self
}

///|
pub extend CalendarContract_CalendarCacheColumns with IsCalendarContract_CalendarCacheColumns::{
  as_calendar_contract_calendar_cache_columns,
}

///|
pub impl @JavaLang.IsObject for CalendarContract_CalendarCacheColumns with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CalendarContract_CalendarCacheColumns with @JavaLang.IsObject::{
  as_object,
}

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.CalendarCacheColumns#KEY>
pub const CalendarContract_CalendarCacheColumns_KEY : String = "key"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.CalendarCacheColumns#VALUE>
pub const CalendarContract_CalendarCacheColumns_VALUE : String = "value"

///|
pub fn[T : @JniRuntime.JavaObject] CalendarContract_CalendarCacheColumns::cast(
  obj : T,
) -> CalendarContract_CalendarCacheColumns? {
  @JniRuntime.cast(obj.as_jobject())
}
