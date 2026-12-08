///|
/// A table provided for sync adapters to use for storing private sync state data.
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.SyncState>
/// java: android.provider.CalendarContract$SyncState
pub struct CalendarContract_SyncState(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CalendarContract_SyncState with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CalendarContract_SyncState with fn from_jobject(
  obj,
) {
  CalendarContract_SyncState(obj)
}

///|
pub impl @JniRuntime.JavaObject for CalendarContract_SyncState with fn static_class_name() {
  Some(b"android/provider/CalendarContract$SyncState")
}

///|
pub impl Eq for CalendarContract_SyncState with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CalendarContract_SyncState with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CalendarContract_SyncState with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CalendarContract_SyncState with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CalendarContract_SyncState with Eq::{equal, not_equal}

///|
pub extend CalendarContract_SyncState with Hash::{hash_combine, hash}

///|
pub extend CalendarContract_SyncState with Show::{output, to_string}

///|
pub impl @debug.Debug for CalendarContract_SyncState with fn to_repr(self) {
  @debug.Repr::opaque_(
    "CalendarContract_SyncState",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CalendarContract_SyncState with @debug.Debug::{to_repr}

///|
pub(open) trait IsCalendarContract_SyncState {
  fn as_calendar_contract_sync_state(Self) -> CalendarContract_SyncState
}

///|
pub impl IsCalendarContract_SyncState for CalendarContract_SyncState with fn as_calendar_contract_sync_state(
  self,
) {
  self
}

///|
pub extend CalendarContract_SyncState with IsCalendarContract_SyncState::{
  as_calendar_contract_sync_state,
}

///|
pub impl IsBaseColumns for CalendarContract_SyncState with fn as_base_columns(
  self,
) {
  BaseColumns::from_jobject(self.0)
}

///|
pub extend CalendarContract_SyncState with IsBaseColumns::{as_base_columns}

///|
pub impl IsSyncStateContract_Columns for CalendarContract_SyncState with fn as_sync_state_contract_columns(
  self,
) {
  SyncStateContract_Columns::from_jobject(self.0)
}

///|
pub extend CalendarContract_SyncState with IsSyncStateContract_Columns::{
  as_sync_state_contract_columns,
}

///|
pub impl @JavaLang.IsObject for CalendarContract_SyncState with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CalendarContract_SyncState with @JavaLang.IsObject::{as_object}

///|
let f_calendar_contract_sync_state__content_uri : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/provider/CalendarContract$SyncState", b"CONTENT_URI", b"Landroid/net/Uri;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.SyncState#CONTENT_URI>
pub fn CalendarContract_SyncState::get_content_uri() -> @AndroidNet.Uri? {
  match f_calendar_contract_sync_state__content_uri.get_static_obj() {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] CalendarContract_SyncState::cast(
  obj : T,
) -> CalendarContract_SyncState? {
  @JniRuntime.cast(obj.as_jobject())
}
