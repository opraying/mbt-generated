///|
/// Columns specific to the Calendars Uri that other Uris can query.
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.CalendarColumns>
/// java: android.provider.CalendarContract$CalendarColumns
pub struct CalendarContract_CalendarColumns(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CalendarContract_CalendarColumns with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CalendarContract_CalendarColumns with fn from_jobject(
  obj,
) {
  CalendarContract_CalendarColumns(obj)
}

///|
pub impl @JniRuntime.JavaObject for CalendarContract_CalendarColumns with fn static_class_name() {
  Some(b"android/provider/CalendarContract$CalendarColumns")
}

///|
pub impl Eq for CalendarContract_CalendarColumns with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CalendarContract_CalendarColumns with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CalendarContract_CalendarColumns with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CalendarContract_CalendarColumns with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CalendarContract_CalendarColumns with Eq::{equal, not_equal}

///|
pub extend CalendarContract_CalendarColumns with Hash::{hash_combine, hash}

///|
pub extend CalendarContract_CalendarColumns with Show::{output, to_string}

///|
pub impl @debug.Debug for CalendarContract_CalendarColumns with fn to_repr(self) {
  @debug.Repr::opaque_(
    "CalendarContract_CalendarColumns",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CalendarContract_CalendarColumns with @debug.Debug::{to_repr}

///|
pub(open) trait IsCalendarContract_CalendarColumns {
  fn as_calendar_contract_calendar_columns(Self) -> CalendarContract_CalendarColumns
}

///|
pub impl IsCalendarContract_CalendarColumns for CalendarContract_CalendarColumns with fn as_calendar_contract_calendar_columns(
  self,
) {
  self
}

///|
pub extend CalendarContract_CalendarColumns with IsCalendarContract_CalendarColumns::{
  as_calendar_contract_calendar_columns,
}

///|
pub impl @JavaLang.IsObject for CalendarContract_CalendarColumns with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CalendarContract_CalendarColumns with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.CalendarColumns#ALLOWED_ATTENDEE_TYPES>
pub const CalendarContract_CalendarColumns_ALLOWED_ATTENDEE_TYPES : String = "allowedAttendeeTypes"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.CalendarColumns#ALLOWED_AVAILABILITY>
pub const CalendarContract_CalendarColumns_ALLOWED_AVAILABILITY : String = "allowedAvailability"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.CalendarColumns#ALLOWED_REMINDERS>
pub const CalendarContract_CalendarColumns_ALLOWED_REMINDERS : String = "allowedReminders"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.CalendarColumns#CALENDAR_ACCESS_LEVEL>
pub const CalendarContract_CalendarColumns_CALENDAR_ACCESS_LEVEL : String = "calendar_access_level"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.CalendarColumns#CALENDAR_COLOR>
pub const CalendarContract_CalendarColumns_CALENDAR_COLOR : String = "calendar_color"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.CalendarColumns#CALENDAR_COLOR_KEY>
pub const CalendarContract_CalendarColumns_CALENDAR_COLOR_KEY : String = "calendar_color_index"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.CalendarColumns#CALENDAR_DISPLAY_NAME>
pub const CalendarContract_CalendarColumns_CALENDAR_DISPLAY_NAME : String = "calendar_displayName"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.CalendarColumns#CALENDAR_TIME_ZONE>
pub const CalendarContract_CalendarColumns_CALENDAR_TIME_ZONE : String = "calendar_timezone"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.CalendarColumns#CAL_ACCESS_CONTRIBUTOR>
pub const CalendarContract_CalendarColumns_CAL_ACCESS_CONTRIBUTOR : Int32 = 500

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.CalendarColumns#CAL_ACCESS_EDITOR>
pub const CalendarContract_CalendarColumns_CAL_ACCESS_EDITOR : Int32 = 600

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.CalendarColumns#CAL_ACCESS_FREEBUSY>
pub const CalendarContract_CalendarColumns_CAL_ACCESS_FREEBUSY : Int32 = 100

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.CalendarColumns#CAL_ACCESS_NONE>
pub const CalendarContract_CalendarColumns_CAL_ACCESS_NONE : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.CalendarColumns#CAL_ACCESS_OVERRIDE>
pub const CalendarContract_CalendarColumns_CAL_ACCESS_OVERRIDE : Int32 = 400

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.CalendarColumns#CAL_ACCESS_OWNER>
pub const CalendarContract_CalendarColumns_CAL_ACCESS_OWNER : Int32 = 700

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.CalendarColumns#CAL_ACCESS_READ>
pub const CalendarContract_CalendarColumns_CAL_ACCESS_READ : Int32 = 200

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.CalendarColumns#CAL_ACCESS_RESPOND>
pub const CalendarContract_CalendarColumns_CAL_ACCESS_RESPOND : Int32 = 300

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.CalendarColumns#CAL_ACCESS_ROOT>
pub const CalendarContract_CalendarColumns_CAL_ACCESS_ROOT : Int32 = 800

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.CalendarColumns#CAN_MODIFY_TIME_ZONE>
pub const CalendarContract_CalendarColumns_CAN_MODIFY_TIME_ZONE : String = "canModifyTimeZone"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.CalendarColumns#CAN_ORGANIZER_RESPOND>
pub const CalendarContract_CalendarColumns_CAN_ORGANIZER_RESPOND : String = "canOrganizerRespond"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.CalendarColumns#IS_PRIMARY>
pub const CalendarContract_CalendarColumns_IS_PRIMARY : String = "isPrimary"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.CalendarColumns#MAX_REMINDERS>
pub const CalendarContract_CalendarColumns_MAX_REMINDERS : String = "maxReminders"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.CalendarColumns#OWNER_ACCOUNT>
pub const CalendarContract_CalendarColumns_OWNER_ACCOUNT : String = "ownerAccount"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.CalendarColumns#SYNC_EVENTS>
pub const CalendarContract_CalendarColumns_SYNC_EVENTS : String = "sync_events"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.CalendarColumns#VISIBLE>
pub const CalendarContract_CalendarColumns_VISIBLE : String = "visible"

///|
pub fn[T : @JniRuntime.JavaObject] CalendarContract_CalendarColumns::cast(
  obj : T,
) -> CalendarContract_CalendarColumns? {
  @JniRuntime.cast(obj.as_jobject())
}
