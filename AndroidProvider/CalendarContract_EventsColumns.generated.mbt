///|
/// Columns from the Events table that other tables join into themselves.
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.EventsColumns>
/// java: android.provider.CalendarContract$EventsColumns
pub struct CalendarContract_EventsColumns(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CalendarContract_EventsColumns with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CalendarContract_EventsColumns with fn from_jobject(
  obj,
) {
  CalendarContract_EventsColumns(obj)
}

///|
pub impl @JniRuntime.JavaObject for CalendarContract_EventsColumns with fn static_class_name() {
  Some(b"android/provider/CalendarContract$EventsColumns")
}

///|
pub impl Eq for CalendarContract_EventsColumns with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CalendarContract_EventsColumns with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CalendarContract_EventsColumns with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CalendarContract_EventsColumns with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CalendarContract_EventsColumns with Eq::{equal, not_equal}

///|
pub extend CalendarContract_EventsColumns with Hash::{hash_combine, hash}

///|
pub extend CalendarContract_EventsColumns with Show::{output, to_string}

///|
pub impl @debug.Debug for CalendarContract_EventsColumns with fn to_repr(self) {
  @debug.Repr::opaque_(
    "CalendarContract_EventsColumns",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CalendarContract_EventsColumns with @debug.Debug::{to_repr}

///|
pub(open) trait IsCalendarContract_EventsColumns {
  fn as_calendar_contract_events_columns(Self) -> CalendarContract_EventsColumns
}

///|
pub impl IsCalendarContract_EventsColumns for CalendarContract_EventsColumns with fn as_calendar_contract_events_columns(
  self,
) {
  self
}

///|
pub extend CalendarContract_EventsColumns with IsCalendarContract_EventsColumns::{
  as_calendar_contract_events_columns,
}

///|
pub impl @JavaLang.IsObject for CalendarContract_EventsColumns with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CalendarContract_EventsColumns with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.EventsColumns#ACCESS_CONFIDENTIAL>
pub const CalendarContract_EventsColumns_ACCESS_CONFIDENTIAL : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.EventsColumns#ACCESS_DEFAULT>
pub const CalendarContract_EventsColumns_ACCESS_DEFAULT : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.EventsColumns#ACCESS_LEVEL>
pub const CalendarContract_EventsColumns_ACCESS_LEVEL : String = "accessLevel"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.EventsColumns#ACCESS_PRIVATE>
pub const CalendarContract_EventsColumns_ACCESS_PRIVATE : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.EventsColumns#ACCESS_PUBLIC>
pub const CalendarContract_EventsColumns_ACCESS_PUBLIC : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.EventsColumns#ALL_DAY>
pub const CalendarContract_EventsColumns_ALL_DAY : String = "allDay"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.EventsColumns#AVAILABILITY>
pub const CalendarContract_EventsColumns_AVAILABILITY : String = "availability"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.EventsColumns#AVAILABILITY_BUSY>
pub const CalendarContract_EventsColumns_AVAILABILITY_BUSY : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.EventsColumns#AVAILABILITY_FREE>
pub const CalendarContract_EventsColumns_AVAILABILITY_FREE : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.EventsColumns#AVAILABILITY_TENTATIVE>
pub const CalendarContract_EventsColumns_AVAILABILITY_TENTATIVE : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.EventsColumns#CALENDAR_ID>
pub const CalendarContract_EventsColumns_CALENDAR_ID : String = "calendar_id"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.EventsColumns#CAN_INVITE_OTHERS>
pub const CalendarContract_EventsColumns_CAN_INVITE_OTHERS : String = "canInviteOthers"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.EventsColumns#CUSTOM_APP_PACKAGE>
pub const CalendarContract_EventsColumns_CUSTOM_APP_PACKAGE : String = "customAppPackage"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.EventsColumns#CUSTOM_APP_URI>
pub const CalendarContract_EventsColumns_CUSTOM_APP_URI : String = "customAppUri"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.EventsColumns#DESCRIPTION>
pub const CalendarContract_EventsColumns_DESCRIPTION : String = "description"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.EventsColumns#DISPLAY_COLOR>
pub const CalendarContract_EventsColumns_DISPLAY_COLOR : String = "displayColor"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.EventsColumns#DTEND>
pub const CalendarContract_EventsColumns_DTEND : String = "dtend"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.EventsColumns#DTSTART>
pub const CalendarContract_EventsColumns_DTSTART : String = "dtstart"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.EventsColumns#DURATION>
pub const CalendarContract_EventsColumns_DURATION : String = "duration"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.EventsColumns#EVENT_COLOR>
pub const CalendarContract_EventsColumns_EVENT_COLOR : String = "eventColor"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.EventsColumns#EVENT_COLOR_KEY>
pub const CalendarContract_EventsColumns_EVENT_COLOR_KEY : String = "eventColor_index"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.EventsColumns#EVENT_END_TIMEZONE>
pub const CalendarContract_EventsColumns_EVENT_END_TIMEZONE : String = "eventEndTimezone"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.EventsColumns#EVENT_LOCATION>
pub const CalendarContract_EventsColumns_EVENT_LOCATION : String = "eventLocation"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.EventsColumns#EVENT_TIMEZONE>
pub const CalendarContract_EventsColumns_EVENT_TIMEZONE : String = "eventTimezone"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.EventsColumns#EXDATE>
pub const CalendarContract_EventsColumns_EXDATE : String = "exdate"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.EventsColumns#EXRULE>
pub const CalendarContract_EventsColumns_EXRULE : String = "exrule"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.EventsColumns#GUESTS_CAN_INVITE_OTHERS>
pub const CalendarContract_EventsColumns_GUESTS_CAN_INVITE_OTHERS : String = "guestsCanInviteOthers"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.EventsColumns#GUESTS_CAN_MODIFY>
pub const CalendarContract_EventsColumns_GUESTS_CAN_MODIFY : String = "guestsCanModify"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.EventsColumns#GUESTS_CAN_SEE_GUESTS>
pub const CalendarContract_EventsColumns_GUESTS_CAN_SEE_GUESTS : String = "guestsCanSeeGuests"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.EventsColumns#HAS_ALARM>
pub const CalendarContract_EventsColumns_HAS_ALARM : String = "hasAlarm"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.EventsColumns#HAS_ATTENDEE_DATA>
pub const CalendarContract_EventsColumns_HAS_ATTENDEE_DATA : String = "hasAttendeeData"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.EventsColumns#HAS_EXTENDED_PROPERTIES>
pub const CalendarContract_EventsColumns_HAS_EXTENDED_PROPERTIES : String = "hasExtendedProperties"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.EventsColumns#IS_ORGANIZER>
pub const CalendarContract_EventsColumns_IS_ORGANIZER : String = "isOrganizer"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.EventsColumns#LAST_DATE>
pub const CalendarContract_EventsColumns_LAST_DATE : String = "lastDate"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.EventsColumns#LAST_SYNCED>
pub const CalendarContract_EventsColumns_LAST_SYNCED : String = "lastSynced"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.EventsColumns#ORGANIZER>
pub const CalendarContract_EventsColumns_ORGANIZER : String = "organizer"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.EventsColumns#ORIGINAL_ALL_DAY>
pub const CalendarContract_EventsColumns_ORIGINAL_ALL_DAY : String = "originalAllDay"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.EventsColumns#ORIGINAL_ID>
pub const CalendarContract_EventsColumns_ORIGINAL_ID : String = "original_id"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.EventsColumns#ORIGINAL_INSTANCE_TIME>
pub const CalendarContract_EventsColumns_ORIGINAL_INSTANCE_TIME : String = "originalInstanceTime"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.EventsColumns#ORIGINAL_SYNC_ID>
pub const CalendarContract_EventsColumns_ORIGINAL_SYNC_ID : String = "original_sync_id"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.EventsColumns#RDATE>
pub const CalendarContract_EventsColumns_RDATE : String = "rdate"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.EventsColumns#RRULE>
pub const CalendarContract_EventsColumns_RRULE : String = "rrule"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.EventsColumns#SELF_ATTENDEE_STATUS>
pub const CalendarContract_EventsColumns_SELF_ATTENDEE_STATUS : String = "selfAttendeeStatus"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.EventsColumns#STATUS>
pub const CalendarContract_EventsColumns_STATUS : String = "eventStatus"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.EventsColumns#STATUS_CANCELED>
pub const CalendarContract_EventsColumns_STATUS_CANCELED : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.EventsColumns#STATUS_CONFIRMED>
pub const CalendarContract_EventsColumns_STATUS_CONFIRMED : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.EventsColumns#STATUS_TENTATIVE>
pub const CalendarContract_EventsColumns_STATUS_TENTATIVE : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.EventsColumns#SYNC_DATA1>
pub const CalendarContract_EventsColumns_SYNC_DATA1 : String = "sync_data1"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.EventsColumns#SYNC_DATA10>
pub const CalendarContract_EventsColumns_SYNC_DATA10 : String = "sync_data10"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.EventsColumns#SYNC_DATA2>
pub const CalendarContract_EventsColumns_SYNC_DATA2 : String = "sync_data2"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.EventsColumns#SYNC_DATA3>
pub const CalendarContract_EventsColumns_SYNC_DATA3 : String = "sync_data3"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.EventsColumns#SYNC_DATA4>
pub const CalendarContract_EventsColumns_SYNC_DATA4 : String = "sync_data4"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.EventsColumns#SYNC_DATA5>
pub const CalendarContract_EventsColumns_SYNC_DATA5 : String = "sync_data5"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.EventsColumns#SYNC_DATA6>
pub const CalendarContract_EventsColumns_SYNC_DATA6 : String = "sync_data6"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.EventsColumns#SYNC_DATA7>
pub const CalendarContract_EventsColumns_SYNC_DATA7 : String = "sync_data7"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.EventsColumns#SYNC_DATA8>
pub const CalendarContract_EventsColumns_SYNC_DATA8 : String = "sync_data8"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.EventsColumns#SYNC_DATA9>
pub const CalendarContract_EventsColumns_SYNC_DATA9 : String = "sync_data9"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.EventsColumns#TITLE>
pub const CalendarContract_EventsColumns_TITLE : String = "title"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.EventsColumns#UID_2445>
pub const CalendarContract_EventsColumns_UID_2445 : String = "uid2445"

///|
pub fn[T : @JniRuntime.JavaObject] CalendarContract_EventsColumns::cast(
  obj : T,
) -> CalendarContract_EventsColumns? {
  @JniRuntime.cast(obj.as_jobject())
}
