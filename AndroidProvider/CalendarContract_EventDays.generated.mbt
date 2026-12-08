///|
/// Fields and helpers for querying for a list of days that contain events.
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.EventDays>
/// java: android.provider.CalendarContract$EventDays
pub struct CalendarContract_EventDays(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CalendarContract_EventDays with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CalendarContract_EventDays with fn from_jobject(
  obj,
) {
  CalendarContract_EventDays(obj)
}

///|
pub impl @JniRuntime.JavaObject for CalendarContract_EventDays with fn static_class_name() {
  Some(b"android/provider/CalendarContract$EventDays")
}

///|
pub impl Eq for CalendarContract_EventDays with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CalendarContract_EventDays with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CalendarContract_EventDays with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CalendarContract_EventDays with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CalendarContract_EventDays with Eq::{equal, not_equal}

///|
pub extend CalendarContract_EventDays with Hash::{hash_combine, hash}

///|
pub extend CalendarContract_EventDays with Show::{output, to_string}

///|
pub impl @debug.Debug for CalendarContract_EventDays with fn to_repr(self) {
  @debug.Repr::opaque_(
    "CalendarContract_EventDays",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CalendarContract_EventDays with @debug.Debug::{to_repr}

///|
pub(open) trait IsCalendarContract_EventDays {
  fn as_calendar_contract_event_days(Self) -> CalendarContract_EventDays
}

///|
pub impl IsCalendarContract_EventDays for CalendarContract_EventDays with fn as_calendar_contract_event_days(
  self,
) {
  self
}

///|
pub extend CalendarContract_EventDays with IsCalendarContract_EventDays::{
  as_calendar_contract_event_days,
}

///|
pub impl IsCalendarContract_EventDaysColumns for CalendarContract_EventDays with fn as_calendar_contract_event_days_columns(
  self,
) {
  CalendarContract_EventDaysColumns::from_jobject(self.0)
}

///|
pub extend CalendarContract_EventDays with IsCalendarContract_EventDaysColumns::{
  as_calendar_contract_event_days_columns,
}

///|
pub impl @JavaLang.IsObject for CalendarContract_EventDays with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CalendarContract_EventDays with @JavaLang.IsObject::{as_object}

///|
let f_calendar_contract_event_days__content_uri : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/provider/CalendarContract$EventDays", b"CONTENT_URI", b"Landroid/net/Uri;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.EventDays#CONTENT_URI>
pub fn CalendarContract_EventDays::get_content_uri() -> @AndroidNet.Uri? {
  match f_calendar_contract_event_days__content_uri.get_static_obj() {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
let m_calendar_contract_event_days__query : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/CalendarContract$EventDays", b"query", b"(Landroid/content/ContentResolver;II[Ljava/lang/String;)Landroid/database/Cursor;",
  true,
)

///|
/// Retrieves the days with events for the Julian days starting at "startDay" for "numDays".
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.EventDays#query(android.content.ContentResolver,%20int,%20int,%20java.lang.String[])>
pub fn[T : @AndroidContent.IsContentResolver] CalendarContract_EventDays::query(
  cr : T,
  start_day : Int32,
  num_days : Int32,
  projection : @JniRuntime.JObjectArray[@JavaLang.JString],
) -> @AndroidDatabase.Cursor? {
  let args = m_calendar_contract_event_days__query.borrow_args(4)
  let held0 = cr.as_content_resolver().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, start_day)
  args.set_i32(2, num_days)
  let held3 = projection.as_jobject()
  args.set_obj(3, held3)
  let value = m_calendar_contract_event_days__query.invoke_static_obj(args)
  m_calendar_contract_event_days__query.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held3)
  match value {
    None => None
    Some(obj) => Some(@AndroidDatabase.Cursor::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] CalendarContract_EventDays::cast(
  obj : T,
) -> CalendarContract_EventDays? {
  @JniRuntime.cast(obj.as_jobject())
}
