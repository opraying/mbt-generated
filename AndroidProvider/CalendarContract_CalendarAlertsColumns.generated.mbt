///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.CalendarAlertsColumns>
/// java: android.provider.CalendarContract$CalendarAlertsColumns
pub struct CalendarContract_CalendarAlertsColumns(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CalendarContract_CalendarAlertsColumns with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CalendarContract_CalendarAlertsColumns with fn from_jobject(
  obj,
) {
  CalendarContract_CalendarAlertsColumns(obj)
}

///|
pub impl @JniRuntime.JavaObject for CalendarContract_CalendarAlertsColumns with fn static_class_name() {
  Some(b"android/provider/CalendarContract$CalendarAlertsColumns")
}

///|
pub impl Eq for CalendarContract_CalendarAlertsColumns with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for CalendarContract_CalendarAlertsColumns with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CalendarContract_CalendarAlertsColumns with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CalendarContract_CalendarAlertsColumns with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CalendarContract_CalendarAlertsColumns with Eq::{equal, not_equal}

///|
pub extend CalendarContract_CalendarAlertsColumns with Hash::{
  hash_combine,
  hash,
}

///|
pub extend CalendarContract_CalendarAlertsColumns with Show::{output, to_string}

///|
pub impl @debug.Debug for CalendarContract_CalendarAlertsColumns with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "CalendarContract_CalendarAlertsColumns",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CalendarContract_CalendarAlertsColumns with @debug.Debug::{to_repr}

///|
pub(open) trait IsCalendarContract_CalendarAlertsColumns {
  fn as_calendar_contract_calendar_alerts_columns(Self) -> CalendarContract_CalendarAlertsColumns
}

///|
pub impl IsCalendarContract_CalendarAlertsColumns for CalendarContract_CalendarAlertsColumns with fn as_calendar_contract_calendar_alerts_columns(
  self,
) {
  self
}

///|
pub extend CalendarContract_CalendarAlertsColumns with IsCalendarContract_CalendarAlertsColumns::{
  as_calendar_contract_calendar_alerts_columns,
}

///|
pub impl @JavaLang.IsObject for CalendarContract_CalendarAlertsColumns with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CalendarContract_CalendarAlertsColumns with @JavaLang.IsObject::{
  as_object,
}

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.CalendarAlertsColumns#ALARM_TIME>
pub const CalendarContract_CalendarAlertsColumns_ALARM_TIME : String = "alarmTime"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.CalendarAlertsColumns#BEGIN>
pub const CalendarContract_CalendarAlertsColumns_BEGIN : String = "begin"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.CalendarAlertsColumns#CREATION_TIME>
pub const CalendarContract_CalendarAlertsColumns_CREATION_TIME : String = "creationTime"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.CalendarAlertsColumns#DEFAULT_SORT_ORDER>
pub const CalendarContract_CalendarAlertsColumns_DEFAULT_SORT_ORDER : String = "begin ASC,title ASC"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.CalendarAlertsColumns#END>
pub const CalendarContract_CalendarAlertsColumns_END : String = "end"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.CalendarAlertsColumns#EVENT_ID>
pub const CalendarContract_CalendarAlertsColumns_EVENT_ID : String = "event_id"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.CalendarAlertsColumns#MINUTES>
pub const CalendarContract_CalendarAlertsColumns_MINUTES : String = "minutes"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.CalendarAlertsColumns#NOTIFY_TIME>
pub const CalendarContract_CalendarAlertsColumns_NOTIFY_TIME : String = "notifyTime"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.CalendarAlertsColumns#RECEIVED_TIME>
pub const CalendarContract_CalendarAlertsColumns_RECEIVED_TIME : String = "receivedTime"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.CalendarAlertsColumns#STATE>
pub const CalendarContract_CalendarAlertsColumns_STATE : String = "state"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.CalendarAlertsColumns#STATE_DISMISSED>
pub const CalendarContract_CalendarAlertsColumns_STATE_DISMISSED : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.CalendarAlertsColumns#STATE_FIRED>
pub const CalendarContract_CalendarAlertsColumns_STATE_FIRED : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.CalendarAlertsColumns#STATE_SCHEDULED>
pub const CalendarContract_CalendarAlertsColumns_STATE_SCHEDULED : Int32 = 0

///|
pub fn[T : @JniRuntime.JavaObject] CalendarContract_CalendarAlertsColumns::cast(
  obj : T,
) -> CalendarContract_CalendarAlertsColumns? {
  @JniRuntime.cast(obj.as_jobject())
}
