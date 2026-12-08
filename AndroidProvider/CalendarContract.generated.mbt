///|
/// The contract between the calendar provider and applications.
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract>
/// java: android.provider.CalendarContract
pub struct CalendarContract(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CalendarContract with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CalendarContract with fn from_jobject(obj) {
  CalendarContract(obj)
}

///|
pub impl @JniRuntime.JavaObject for CalendarContract with fn static_class_name() {
  Some(b"android/provider/CalendarContract")
}

///|
pub impl Eq for CalendarContract with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CalendarContract with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CalendarContract with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CalendarContract with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CalendarContract with Eq::{equal, not_equal}

///|
pub extend CalendarContract with Hash::{hash_combine, hash}

///|
pub extend CalendarContract with Show::{output, to_string}

///|
pub impl @debug.Debug for CalendarContract with fn to_repr(self) {
  @debug.Repr::opaque_(
    "CalendarContract",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CalendarContract with @debug.Debug::{to_repr}

///|
pub(open) trait IsCalendarContract {
  fn as_calendar_contract(Self) -> CalendarContract
}

///|
pub impl IsCalendarContract for CalendarContract with fn as_calendar_contract(
  self,
) {
  self
}

///|
pub extend CalendarContract with IsCalendarContract::{as_calendar_contract}

///|
pub impl @JavaLang.IsObject for CalendarContract with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CalendarContract with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract#ACCOUNT_TYPE_LOCAL>
pub const CalendarContract_ACCOUNT_TYPE_LOCAL : String = "LOCAL"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract#ACTION_EVENT_REMINDER>
pub const CalendarContract_ACTION_EVENT_REMINDER : String = "android.intent.action.EVENT_REMINDER"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract#ACTION_HANDLE_CUSTOM_EVENT>
pub const CalendarContract_ACTION_HANDLE_CUSTOM_EVENT : String = "android.provider.calendar.action.HANDLE_CUSTOM_EVENT"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract#ACTION_VIEW_MANAGED_PROFILE_CALENDAR_EVENT>
pub const CalendarContract_ACTION_VIEW_MANAGED_PROFILE_CALENDAR_EVENT : String = "android.provider.calendar.action.VIEW_MANAGED_PROFILE_CALENDAR_EVENT"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract#AUTHORITY>
pub const CalendarContract_AUTHORITY : String = "com.android.calendar"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract#CALLER_IS_SYNCADAPTER>
pub const CalendarContract_CALLER_IS_SYNCADAPTER : String = "caller_is_syncadapter"

///|
let f_calendar_contract__content_uri : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/provider/CalendarContract", b"CONTENT_URI", b"Landroid/net/Uri;", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract#CONTENT_URI>
pub fn CalendarContract::get_content_uri() -> @AndroidNet.Uri? {
  match f_calendar_contract__content_uri.get_static_obj() {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract#EXTRA_CUSTOM_APP_URI>
pub const CalendarContract_EXTRA_CUSTOM_APP_URI : String = "customAppUri"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract#EXTRA_EVENT_ALL_DAY>
pub const CalendarContract_EXTRA_EVENT_ALL_DAY : String = "allDay"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract#EXTRA_EVENT_BEGIN_TIME>
pub const CalendarContract_EXTRA_EVENT_BEGIN_TIME : String = "beginTime"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract#EXTRA_EVENT_END_TIME>
pub const CalendarContract_EXTRA_EVENT_END_TIME : String = "endTime"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract#EXTRA_EVENT_ID>
pub const CalendarContract_EXTRA_EVENT_ID : String = "id"

///|
let m_calendar_contract__start_view_calendar_event_in_managed_profile : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/CalendarContract", b"startViewCalendarEventInManagedProfile",
  b"(Landroid/content/Context;JJJZI)Z", true,
)

///|
/// Starts an activity to view calendar events in the managed profile.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract#startViewCalendarEventInManagedProfile(android.content.Context,%20long,%20long,%20long,%20boolean,%20int)>
pub fn[T : @AndroidContent.IsContext] CalendarContract::start_view_calendar_event_in_managed_profile(
  context : T,
  event_id : Int64,
  start_ms : Int64,
  end_ms : Int64,
  all_day : Bool,
  flags : Int32,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_calendar_contract__start_view_calendar_event_in_managed_profile.borrow_args(
    6,
  )
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_i64(1, event_id)
  args.set_i64(2, start_ms)
  args.set_i64(3, end_ms)
  args.set_bool(4, all_day)
  args.set_i32(5, flags)
  let value = m_calendar_contract__start_view_calendar_event_in_managed_profile.invoke_static_bool(
    args,
  )
  m_calendar_contract__start_view_calendar_event_in_managed_profile.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
pub fn CalendarContract::start_view_calendar_event_in_managed_profile_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
pub fn[T : @JniRuntime.JavaObject] CalendarContract::cast(
  obj : T,
) -> CalendarContract? {
  @JniRuntime.cast(obj.as_jobject())
}
