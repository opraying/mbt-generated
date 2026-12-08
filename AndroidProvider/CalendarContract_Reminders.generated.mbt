///|
/// Fields and helpers for accessing reminders for an event.
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.Reminders>
/// java: android.provider.CalendarContract$Reminders
pub struct CalendarContract_Reminders(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CalendarContract_Reminders with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CalendarContract_Reminders with fn from_jobject(
  obj,
) {
  CalendarContract_Reminders(obj)
}

///|
pub impl @JniRuntime.JavaObject for CalendarContract_Reminders with fn static_class_name() {
  Some(b"android/provider/CalendarContract$Reminders")
}

///|
pub impl Eq for CalendarContract_Reminders with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CalendarContract_Reminders with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CalendarContract_Reminders with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CalendarContract_Reminders with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CalendarContract_Reminders with Eq::{equal, not_equal}

///|
pub extend CalendarContract_Reminders with Hash::{hash_combine, hash}

///|
pub extend CalendarContract_Reminders with Show::{output, to_string}

///|
pub impl @debug.Debug for CalendarContract_Reminders with fn to_repr(self) {
  @debug.Repr::opaque_(
    "CalendarContract_Reminders",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CalendarContract_Reminders with @debug.Debug::{to_repr}

///|
pub(open) trait IsCalendarContract_Reminders {
  fn as_calendar_contract_reminders(Self) -> CalendarContract_Reminders
}

///|
pub impl IsCalendarContract_Reminders for CalendarContract_Reminders with fn as_calendar_contract_reminders(
  self,
) {
  self
}

///|
pub extend CalendarContract_Reminders with IsCalendarContract_Reminders::{
  as_calendar_contract_reminders,
}

///|
pub impl IsBaseColumns for CalendarContract_Reminders with fn as_base_columns(
  self,
) {
  BaseColumns::from_jobject(self.0)
}

///|
pub extend CalendarContract_Reminders with IsBaseColumns::{as_base_columns}

///|
pub impl IsCalendarContract_EventsColumns for CalendarContract_Reminders with fn as_calendar_contract_events_columns(
  self,
) {
  CalendarContract_EventsColumns::from_jobject(self.0)
}

///|
pub extend CalendarContract_Reminders with IsCalendarContract_EventsColumns::{
  as_calendar_contract_events_columns,
}

///|
pub impl IsCalendarContract_RemindersColumns for CalendarContract_Reminders with fn as_calendar_contract_reminders_columns(
  self,
) {
  CalendarContract_RemindersColumns::from_jobject(self.0)
}

///|
pub extend CalendarContract_Reminders with IsCalendarContract_RemindersColumns::{
  as_calendar_contract_reminders_columns,
}

///|
pub impl @JavaLang.IsObject for CalendarContract_Reminders with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CalendarContract_Reminders with @JavaLang.IsObject::{as_object}

///|
let f_calendar_contract_reminders__content_uri : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/provider/CalendarContract$Reminders", b"CONTENT_URI", b"Landroid/net/Uri;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.Reminders#CONTENT_URI>
pub fn CalendarContract_Reminders::get_content_uri() -> @AndroidNet.Uri? {
  match f_calendar_contract_reminders__content_uri.get_static_obj() {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
let m_calendar_contract_reminders__query : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/CalendarContract$Reminders", b"query", b"(Landroid/content/ContentResolver;J[Ljava/lang/String;)Landroid/database/Cursor;",
  true,
)

///|
/// Queries all reminders associated with the given event.
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.Reminders#query(android.content.ContentResolver,%20long,%20java.lang.String[])>
pub fn[T : @AndroidContent.IsContentResolver] CalendarContract_Reminders::query(
  cr : T,
  event_id : Int64,
  projection : @JniRuntime.JObjectArray[@JavaLang.JString],
) -> @AndroidDatabase.Cursor? {
  let args = m_calendar_contract_reminders__query.borrow_args(3)
  let held0 = cr.as_content_resolver().as_jobject()
  args.set_obj(0, held0)
  args.set_i64(1, event_id)
  let held2 = projection.as_jobject()
  args.set_obj(2, held2)
  let value = m_calendar_contract_reminders__query.invoke_static_obj(args)
  m_calendar_contract_reminders__query.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(@AndroidDatabase.Cursor::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] CalendarContract_Reminders::cast(
  obj : T,
) -> CalendarContract_Reminders? {
  @JniRuntime.cast(obj.as_jobject())
}
