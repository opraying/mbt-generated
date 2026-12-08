///|
/// Columns from the Attendees table that other tables join into themselves.
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.AttendeesColumns>
/// java: android.provider.CalendarContract$AttendeesColumns
pub struct CalendarContract_AttendeesColumns(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CalendarContract_AttendeesColumns with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CalendarContract_AttendeesColumns with fn from_jobject(
  obj,
) {
  CalendarContract_AttendeesColumns(obj)
}

///|
pub impl @JniRuntime.JavaObject for CalendarContract_AttendeesColumns with fn static_class_name() {
  Some(b"android/provider/CalendarContract$AttendeesColumns")
}

///|
pub impl Eq for CalendarContract_AttendeesColumns with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CalendarContract_AttendeesColumns with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CalendarContract_AttendeesColumns with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CalendarContract_AttendeesColumns with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CalendarContract_AttendeesColumns with Eq::{equal, not_equal}

///|
pub extend CalendarContract_AttendeesColumns with Hash::{hash_combine, hash}

///|
pub extend CalendarContract_AttendeesColumns with Show::{output, to_string}

///|
pub impl @debug.Debug for CalendarContract_AttendeesColumns with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "CalendarContract_AttendeesColumns",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CalendarContract_AttendeesColumns with @debug.Debug::{to_repr}

///|
pub(open) trait IsCalendarContract_AttendeesColumns {
  fn as_calendar_contract_attendees_columns(Self) -> CalendarContract_AttendeesColumns
}

///|
pub impl IsCalendarContract_AttendeesColumns for CalendarContract_AttendeesColumns with fn as_calendar_contract_attendees_columns(
  self,
) {
  self
}

///|
pub extend CalendarContract_AttendeesColumns with IsCalendarContract_AttendeesColumns::{
  as_calendar_contract_attendees_columns,
}

///|
pub impl @JavaLang.IsObject for CalendarContract_AttendeesColumns with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CalendarContract_AttendeesColumns with @JavaLang.IsObject::{
  as_object,
}

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.AttendeesColumns#ATTENDEE_EMAIL>
pub const CalendarContract_AttendeesColumns_ATTENDEE_EMAIL : String = "attendeeEmail"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.AttendeesColumns#ATTENDEE_IDENTITY>
pub const CalendarContract_AttendeesColumns_ATTENDEE_IDENTITY : String = "attendeeIdentity"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.AttendeesColumns#ATTENDEE_ID_NAMESPACE>
pub const CalendarContract_AttendeesColumns_ATTENDEE_ID_NAMESPACE : String = "attendeeIdNamespace"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.AttendeesColumns#ATTENDEE_NAME>
pub const CalendarContract_AttendeesColumns_ATTENDEE_NAME : String = "attendeeName"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.AttendeesColumns#ATTENDEE_RELATIONSHIP>
pub const CalendarContract_AttendeesColumns_ATTENDEE_RELATIONSHIP : String = "attendeeRelationship"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.AttendeesColumns#ATTENDEE_STATUS>
pub const CalendarContract_AttendeesColumns_ATTENDEE_STATUS : String = "attendeeStatus"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.AttendeesColumns#ATTENDEE_STATUS_ACCEPTED>
pub const CalendarContract_AttendeesColumns_ATTENDEE_STATUS_ACCEPTED : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.AttendeesColumns#ATTENDEE_STATUS_DECLINED>
pub const CalendarContract_AttendeesColumns_ATTENDEE_STATUS_DECLINED : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.AttendeesColumns#ATTENDEE_STATUS_INVITED>
pub const CalendarContract_AttendeesColumns_ATTENDEE_STATUS_INVITED : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.AttendeesColumns#ATTENDEE_STATUS_NONE>
pub const CalendarContract_AttendeesColumns_ATTENDEE_STATUS_NONE : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.AttendeesColumns#ATTENDEE_STATUS_TENTATIVE>
pub const CalendarContract_AttendeesColumns_ATTENDEE_STATUS_TENTATIVE : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.AttendeesColumns#ATTENDEE_TYPE>
pub const CalendarContract_AttendeesColumns_ATTENDEE_TYPE : String = "attendeeType"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.AttendeesColumns#EVENT_ID>
pub const CalendarContract_AttendeesColumns_EVENT_ID : String = "event_id"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.AttendeesColumns#RELATIONSHIP_ATTENDEE>
pub const CalendarContract_AttendeesColumns_RELATIONSHIP_ATTENDEE : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.AttendeesColumns#RELATIONSHIP_NONE>
pub const CalendarContract_AttendeesColumns_RELATIONSHIP_NONE : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.AttendeesColumns#RELATIONSHIP_ORGANIZER>
pub const CalendarContract_AttendeesColumns_RELATIONSHIP_ORGANIZER : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.AttendeesColumns#RELATIONSHIP_PERFORMER>
pub const CalendarContract_AttendeesColumns_RELATIONSHIP_PERFORMER : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.AttendeesColumns#RELATIONSHIP_SPEAKER>
pub const CalendarContract_AttendeesColumns_RELATIONSHIP_SPEAKER : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.AttendeesColumns#TYPE_NONE>
pub const CalendarContract_AttendeesColumns_TYPE_NONE : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.AttendeesColumns#TYPE_OPTIONAL>
pub const CalendarContract_AttendeesColumns_TYPE_OPTIONAL : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.AttendeesColumns#TYPE_REQUIRED>
pub const CalendarContract_AttendeesColumns_TYPE_REQUIRED : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.AttendeesColumns#TYPE_RESOURCE>
pub const CalendarContract_AttendeesColumns_TYPE_RESOURCE : Int32 = 3

///|
pub fn[T : @JniRuntime.JavaObject] CalendarContract_AttendeesColumns::cast(
  obj : T,
) -> CalendarContract_AttendeesColumns? {
  @JniRuntime.cast(obj.as_jobject())
}
