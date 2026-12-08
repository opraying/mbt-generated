///|
/// Columns for Sync information used by Calendars and Events tables.
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.SyncColumns>
/// java: android.provider.CalendarContract$SyncColumns
pub struct CalendarContract_SyncColumns(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CalendarContract_SyncColumns with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CalendarContract_SyncColumns with fn from_jobject(
  obj,
) {
  CalendarContract_SyncColumns(obj)
}

///|
pub impl @JniRuntime.JavaObject for CalendarContract_SyncColumns with fn static_class_name() {
  Some(b"android/provider/CalendarContract$SyncColumns")
}

///|
pub impl Eq for CalendarContract_SyncColumns with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CalendarContract_SyncColumns with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CalendarContract_SyncColumns with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CalendarContract_SyncColumns with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CalendarContract_SyncColumns with Eq::{equal, not_equal}

///|
pub extend CalendarContract_SyncColumns with Hash::{hash_combine, hash}

///|
pub extend CalendarContract_SyncColumns with Show::{output, to_string}

///|
pub impl @debug.Debug for CalendarContract_SyncColumns with fn to_repr(self) {
  @debug.Repr::opaque_(
    "CalendarContract_SyncColumns",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CalendarContract_SyncColumns with @debug.Debug::{to_repr}

///|
pub(open) trait IsCalendarContract_SyncColumns {
  fn as_calendar_contract_sync_columns(Self) -> CalendarContract_SyncColumns
}

///|
pub impl IsCalendarContract_SyncColumns for CalendarContract_SyncColumns with fn as_calendar_contract_sync_columns(
  self,
) {
  self
}

///|
pub extend CalendarContract_SyncColumns with IsCalendarContract_SyncColumns::{
  as_calendar_contract_sync_columns,
}

///|
pub impl IsCalendarContract_CalendarSyncColumns for CalendarContract_SyncColumns with fn as_calendar_contract_calendar_sync_columns(
  self,
) {
  CalendarContract_CalendarSyncColumns::from_jobject(self.0)
}

///|
pub extend CalendarContract_SyncColumns with IsCalendarContract_CalendarSyncColumns::{
  as_calendar_contract_calendar_sync_columns,
}

///|
pub impl @JavaLang.IsObject for CalendarContract_SyncColumns with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CalendarContract_SyncColumns with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.SyncColumns#ACCOUNT_NAME>
pub const CalendarContract_SyncColumns_ACCOUNT_NAME : String = "account_name"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.SyncColumns#ACCOUNT_TYPE>
pub const CalendarContract_SyncColumns_ACCOUNT_TYPE : String = "account_type"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.SyncColumns#CAN_PARTIALLY_UPDATE>
pub const CalendarContract_SyncColumns_CAN_PARTIALLY_UPDATE : String = "canPartiallyUpdate"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.SyncColumns#DELETED>
pub const CalendarContract_SyncColumns_DELETED : String = "deleted"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.SyncColumns#DIRTY>
pub const CalendarContract_SyncColumns_DIRTY : String = "dirty"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.SyncColumns#MUTATORS>
pub const CalendarContract_SyncColumns_MUTATORS : String = "mutators"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.SyncColumns#_SYNC_ID>
pub const CalendarContract_SyncColumns__SYNC_ID : String = "_sync_id"

///|
pub fn[T : @JniRuntime.JavaObject] CalendarContract_SyncColumns::cast(
  obj : T,
) -> CalendarContract_SyncColumns? {
  @JniRuntime.cast(obj.as_jobject())
}
