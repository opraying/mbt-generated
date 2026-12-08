///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.ColorsColumns>
/// java: android.provider.CalendarContract$ColorsColumns
pub struct CalendarContract_ColorsColumns(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CalendarContract_ColorsColumns with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CalendarContract_ColorsColumns with fn from_jobject(
  obj,
) {
  CalendarContract_ColorsColumns(obj)
}

///|
pub impl @JniRuntime.JavaObject for CalendarContract_ColorsColumns with fn static_class_name() {
  Some(b"android/provider/CalendarContract$ColorsColumns")
}

///|
pub impl Eq for CalendarContract_ColorsColumns with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CalendarContract_ColorsColumns with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CalendarContract_ColorsColumns with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CalendarContract_ColorsColumns with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CalendarContract_ColorsColumns with Eq::{equal, not_equal}

///|
pub extend CalendarContract_ColorsColumns with Hash::{hash_combine, hash}

///|
pub extend CalendarContract_ColorsColumns with Show::{output, to_string}

///|
pub impl @debug.Debug for CalendarContract_ColorsColumns with fn to_repr(self) {
  @debug.Repr::opaque_(
    "CalendarContract_ColorsColumns",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CalendarContract_ColorsColumns with @debug.Debug::{to_repr}

///|
pub(open) trait IsCalendarContract_ColorsColumns {
  fn as_calendar_contract_colors_columns(Self) -> CalendarContract_ColorsColumns
}

///|
pub impl IsCalendarContract_ColorsColumns for CalendarContract_ColorsColumns with fn as_calendar_contract_colors_columns(
  self,
) {
  self
}

///|
pub extend CalendarContract_ColorsColumns with IsCalendarContract_ColorsColumns::{
  as_calendar_contract_colors_columns,
}

///|
pub impl IsBaseColumns for CalendarContract_ColorsColumns with fn as_base_columns(
  self,
) {
  BaseColumns::from_jobject(self.0)
}

///|
pub extend CalendarContract_ColorsColumns with IsBaseColumns::{as_base_columns}

///|
pub impl IsSyncStateContract_Columns for CalendarContract_ColorsColumns with fn as_sync_state_contract_columns(
  self,
) {
  SyncStateContract_Columns::from_jobject(self.0)
}

///|
pub extend CalendarContract_ColorsColumns with IsSyncStateContract_Columns::{
  as_sync_state_contract_columns,
}

///|
pub impl @JavaLang.IsObject for CalendarContract_ColorsColumns with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CalendarContract_ColorsColumns with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.ColorsColumns#COLOR>
pub const CalendarContract_ColorsColumns_COLOR : String = "color"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.ColorsColumns#COLOR_KEY>
pub const CalendarContract_ColorsColumns_COLOR_KEY : String = "color_index"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.ColorsColumns#COLOR_TYPE>
pub const CalendarContract_ColorsColumns_COLOR_TYPE : String = "color_type"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.ColorsColumns#TYPE_CALENDAR>
pub const CalendarContract_ColorsColumns_TYPE_CALENDAR : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.ColorsColumns#TYPE_EVENT>
pub const CalendarContract_ColorsColumns_TYPE_EVENT : Int32 = 1

///|
pub fn[T : @JniRuntime.JavaObject] CalendarContract_ColorsColumns::cast(
  obj : T,
) -> CalendarContract_ColorsColumns? {
  @JniRuntime.cast(obj.as_jobject())
}
