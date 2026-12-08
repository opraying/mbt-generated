///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.RemindersColumns>
/// java: android.provider.CalendarContract$RemindersColumns
pub struct CalendarContract_RemindersColumns(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CalendarContract_RemindersColumns with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CalendarContract_RemindersColumns with fn from_jobject(
  obj,
) {
  CalendarContract_RemindersColumns(obj)
}

///|
pub impl @JniRuntime.JavaObject for CalendarContract_RemindersColumns with fn static_class_name() {
  Some(b"android/provider/CalendarContract$RemindersColumns")
}

///|
pub impl Eq for CalendarContract_RemindersColumns with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CalendarContract_RemindersColumns with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CalendarContract_RemindersColumns with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CalendarContract_RemindersColumns with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CalendarContract_RemindersColumns with Eq::{equal, not_equal}

///|
pub extend CalendarContract_RemindersColumns with Hash::{hash_combine, hash}

///|
pub extend CalendarContract_RemindersColumns with Show::{output, to_string}

///|
pub impl @debug.Debug for CalendarContract_RemindersColumns with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "CalendarContract_RemindersColumns",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CalendarContract_RemindersColumns with @debug.Debug::{to_repr}

///|
pub(open) trait IsCalendarContract_RemindersColumns {
  fn as_calendar_contract_reminders_columns(Self) -> CalendarContract_RemindersColumns
}

///|
pub impl IsCalendarContract_RemindersColumns for CalendarContract_RemindersColumns with fn as_calendar_contract_reminders_columns(
  self,
) {
  self
}

///|
pub extend CalendarContract_RemindersColumns with IsCalendarContract_RemindersColumns::{
  as_calendar_contract_reminders_columns,
}

///|
pub impl @JavaLang.IsObject for CalendarContract_RemindersColumns with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CalendarContract_RemindersColumns with @JavaLang.IsObject::{
  as_object,
}

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.RemindersColumns#EVENT_ID>
pub const CalendarContract_RemindersColumns_EVENT_ID : String = "event_id"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.RemindersColumns#METHOD>
pub const CalendarContract_RemindersColumns_METHOD : String = "method"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.RemindersColumns#METHOD_ALARM>
pub const CalendarContract_RemindersColumns_METHOD_ALARM : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.RemindersColumns#METHOD_ALERT>
pub const CalendarContract_RemindersColumns_METHOD_ALERT : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.RemindersColumns#METHOD_DEFAULT>
pub const CalendarContract_RemindersColumns_METHOD_DEFAULT : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.RemindersColumns#METHOD_EMAIL>
pub const CalendarContract_RemindersColumns_METHOD_EMAIL : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.RemindersColumns#METHOD_SMS>
pub const CalendarContract_RemindersColumns_METHOD_SMS : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.RemindersColumns#MINUTES>
pub const CalendarContract_RemindersColumns_MINUTES : String = "minutes"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.RemindersColumns#MINUTES_DEFAULT>
pub const CalendarContract_RemindersColumns_MINUTES_DEFAULT : Int32 = -1

///|
pub fn[T : @JniRuntime.JavaObject] CalendarContract_RemindersColumns::cast(
  obj : T,
) -> CalendarContract_RemindersColumns? {
  @JniRuntime.cast(obj.as_jobject())
}
