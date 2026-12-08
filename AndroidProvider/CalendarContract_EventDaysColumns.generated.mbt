///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.EventDaysColumns>
/// java: android.provider.CalendarContract$EventDaysColumns
pub struct CalendarContract_EventDaysColumns(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CalendarContract_EventDaysColumns with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CalendarContract_EventDaysColumns with fn from_jobject(
  obj,
) {
  CalendarContract_EventDaysColumns(obj)
}

///|
pub impl @JniRuntime.JavaObject for CalendarContract_EventDaysColumns with fn static_class_name() {
  Some(b"android/provider/CalendarContract$EventDaysColumns")
}

///|
pub impl Eq for CalendarContract_EventDaysColumns with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CalendarContract_EventDaysColumns with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CalendarContract_EventDaysColumns with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CalendarContract_EventDaysColumns with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CalendarContract_EventDaysColumns with Eq::{equal, not_equal}

///|
pub extend CalendarContract_EventDaysColumns with Hash::{hash_combine, hash}

///|
pub extend CalendarContract_EventDaysColumns with Show::{output, to_string}

///|
pub impl @debug.Debug for CalendarContract_EventDaysColumns with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "CalendarContract_EventDaysColumns",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CalendarContract_EventDaysColumns with @debug.Debug::{to_repr}

///|
pub(open) trait IsCalendarContract_EventDaysColumns {
  fn as_calendar_contract_event_days_columns(Self) -> CalendarContract_EventDaysColumns
}

///|
pub impl IsCalendarContract_EventDaysColumns for CalendarContract_EventDaysColumns with fn as_calendar_contract_event_days_columns(
  self,
) {
  self
}

///|
pub extend CalendarContract_EventDaysColumns with IsCalendarContract_EventDaysColumns::{
  as_calendar_contract_event_days_columns,
}

///|
pub impl @JavaLang.IsObject for CalendarContract_EventDaysColumns with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CalendarContract_EventDaysColumns with @JavaLang.IsObject::{
  as_object,
}

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.EventDaysColumns#ENDDAY>
pub const CalendarContract_EventDaysColumns_ENDDAY : String = "endDay"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.EventDaysColumns#STARTDAY>
pub const CalendarContract_EventDaysColumns_STARTDAY : String = "startDay"

///|
pub fn[T : @JniRuntime.JavaObject] CalendarContract_EventDaysColumns::cast(
  obj : T,
) -> CalendarContract_EventDaysColumns? {
  @JniRuntime.cast(obj.as_jobject())
}
