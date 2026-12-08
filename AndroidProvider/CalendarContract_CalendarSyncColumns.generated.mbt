///|
/// Generic columns for use by sync adapters.
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.CalendarSyncColumns>
/// java: android.provider.CalendarContract$CalendarSyncColumns
pub struct CalendarContract_CalendarSyncColumns(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CalendarContract_CalendarSyncColumns with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CalendarContract_CalendarSyncColumns with fn from_jobject(
  obj,
) {
  CalendarContract_CalendarSyncColumns(obj)
}

///|
pub impl @JniRuntime.JavaObject for CalendarContract_CalendarSyncColumns with fn static_class_name() {
  Some(b"android/provider/CalendarContract$CalendarSyncColumns")
}

///|
pub impl Eq for CalendarContract_CalendarSyncColumns with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CalendarContract_CalendarSyncColumns with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CalendarContract_CalendarSyncColumns with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CalendarContract_CalendarSyncColumns with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CalendarContract_CalendarSyncColumns with Eq::{equal, not_equal}

///|
pub extend CalendarContract_CalendarSyncColumns with Hash::{hash_combine, hash}

///|
pub extend CalendarContract_CalendarSyncColumns with Show::{output, to_string}

///|
pub impl @debug.Debug for CalendarContract_CalendarSyncColumns with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "CalendarContract_CalendarSyncColumns",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CalendarContract_CalendarSyncColumns with @debug.Debug::{to_repr}

///|
pub(open) trait IsCalendarContract_CalendarSyncColumns {
  fn as_calendar_contract_calendar_sync_columns(Self) -> CalendarContract_CalendarSyncColumns
}

///|
pub impl IsCalendarContract_CalendarSyncColumns for CalendarContract_CalendarSyncColumns with fn as_calendar_contract_calendar_sync_columns(
  self,
) {
  self
}

///|
pub extend CalendarContract_CalendarSyncColumns with IsCalendarContract_CalendarSyncColumns::{
  as_calendar_contract_calendar_sync_columns,
}

///|
pub impl @JavaLang.IsObject for CalendarContract_CalendarSyncColumns with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CalendarContract_CalendarSyncColumns with @JavaLang.IsObject::{
  as_object,
}

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.CalendarSyncColumns#CAL_SYNC1>
pub const CalendarContract_CalendarSyncColumns_CAL_SYNC1 : String = "cal_sync1"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.CalendarSyncColumns#CAL_SYNC10>
pub const CalendarContract_CalendarSyncColumns_CAL_SYNC10 : String = "cal_sync10"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.CalendarSyncColumns#CAL_SYNC2>
pub const CalendarContract_CalendarSyncColumns_CAL_SYNC2 : String = "cal_sync2"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.CalendarSyncColumns#CAL_SYNC3>
pub const CalendarContract_CalendarSyncColumns_CAL_SYNC3 : String = "cal_sync3"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.CalendarSyncColumns#CAL_SYNC4>
pub const CalendarContract_CalendarSyncColumns_CAL_SYNC4 : String = "cal_sync4"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.CalendarSyncColumns#CAL_SYNC5>
pub const CalendarContract_CalendarSyncColumns_CAL_SYNC5 : String = "cal_sync5"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.CalendarSyncColumns#CAL_SYNC6>
pub const CalendarContract_CalendarSyncColumns_CAL_SYNC6 : String = "cal_sync6"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.CalendarSyncColumns#CAL_SYNC7>
pub const CalendarContract_CalendarSyncColumns_CAL_SYNC7 : String = "cal_sync7"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.CalendarSyncColumns#CAL_SYNC8>
pub const CalendarContract_CalendarSyncColumns_CAL_SYNC8 : String = "cal_sync8"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.CalendarSyncColumns#CAL_SYNC9>
pub const CalendarContract_CalendarSyncColumns_CAL_SYNC9 : String = "cal_sync9"

///|
pub fn[T : @JniRuntime.JavaObject] CalendarContract_CalendarSyncColumns::cast(
  obj : T,
) -> CalendarContract_CalendarSyncColumns? {
  @JniRuntime.cast(obj.as_jobject())
}
