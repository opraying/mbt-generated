///|
/// Constants and helpers for the Events table, which contains details for individual events.
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.Events>
/// java: android.provider.CalendarContract$Events
pub struct CalendarContract_Events(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CalendarContract_Events with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CalendarContract_Events with fn from_jobject(
  obj,
) {
  CalendarContract_Events(obj)
}

///|
pub impl @JniRuntime.JavaObject for CalendarContract_Events with fn static_class_name() {
  Some(b"android/provider/CalendarContract$Events")
}

///|
pub impl Eq for CalendarContract_Events with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CalendarContract_Events with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CalendarContract_Events with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CalendarContract_Events with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CalendarContract_Events with Eq::{equal, not_equal}

///|
pub extend CalendarContract_Events with Hash::{hash_combine, hash}

///|
pub extend CalendarContract_Events with Show::{output, to_string}

///|
pub impl @debug.Debug for CalendarContract_Events with fn to_repr(self) {
  @debug.Repr::opaque_(
    "CalendarContract_Events",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CalendarContract_Events with @debug.Debug::{to_repr}

///|
pub(open) trait IsCalendarContract_Events {
  fn as_calendar_contract_events(Self) -> CalendarContract_Events
}

///|
pub impl IsCalendarContract_Events for CalendarContract_Events with fn as_calendar_contract_events(
  self,
) {
  self
}

///|
pub extend CalendarContract_Events with IsCalendarContract_Events::{
  as_calendar_contract_events,
}

///|
pub impl IsBaseColumns for CalendarContract_Events with fn as_base_columns(self) {
  BaseColumns::from_jobject(self.0)
}

///|
pub extend CalendarContract_Events with IsBaseColumns::{as_base_columns}

///|
pub impl IsCalendarContract_CalendarColumns for CalendarContract_Events with fn as_calendar_contract_calendar_columns(
  self,
) {
  CalendarContract_CalendarColumns::from_jobject(self.0)
}

///|
pub extend CalendarContract_Events with IsCalendarContract_CalendarColumns::{
  as_calendar_contract_calendar_columns,
}

///|
pub impl IsCalendarContract_CalendarSyncColumns for CalendarContract_Events with fn as_calendar_contract_calendar_sync_columns(
  self,
) {
  CalendarContract_CalendarSyncColumns::from_jobject(self.0)
}

///|
pub extend CalendarContract_Events with IsCalendarContract_CalendarSyncColumns::{
  as_calendar_contract_calendar_sync_columns,
}

///|
pub impl IsCalendarContract_EventsColumns for CalendarContract_Events with fn as_calendar_contract_events_columns(
  self,
) {
  CalendarContract_EventsColumns::from_jobject(self.0)
}

///|
pub extend CalendarContract_Events with IsCalendarContract_EventsColumns::{
  as_calendar_contract_events_columns,
}

///|
pub impl IsCalendarContract_SyncColumns for CalendarContract_Events with fn as_calendar_contract_sync_columns(
  self,
) {
  CalendarContract_SyncColumns::from_jobject(self.0)
}

///|
pub extend CalendarContract_Events with IsCalendarContract_SyncColumns::{
  as_calendar_contract_sync_columns,
}

///|
pub impl @JavaLang.IsObject for CalendarContract_Events with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CalendarContract_Events with @JavaLang.IsObject::{as_object}

///|
let f_calendar_contract_events__content_exception_uri : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/provider/CalendarContract$Events", b"CONTENT_EXCEPTION_URI", b"Landroid/net/Uri;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.Events#CONTENT_EXCEPTION_URI>
pub fn CalendarContract_Events::get_content_exception_uri() -> @AndroidNet.Uri? {
  match f_calendar_contract_events__content_exception_uri.get_static_obj() {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
let f_calendar_contract_events__content_uri : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/provider/CalendarContract$Events", b"CONTENT_URI", b"Landroid/net/Uri;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.Events#CONTENT_URI>
pub fn CalendarContract_Events::get_content_uri() -> @AndroidNet.Uri? {
  match f_calendar_contract_events__content_uri.get_static_obj() {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
let f_calendar_contract_events__enterprise_content_uri : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/provider/CalendarContract$Events", b"ENTERPRISE_CONTENT_URI", b"Landroid/net/Uri;",
  true,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.Events#ENTERPRISE_CONTENT_URI>
pub fn CalendarContract_Events::get_enterprise_content_uri() -> @AndroidNet.Uri raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  match f_calendar_contract_events__enterprise_content_uri.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidNet.Uri::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidNet.Uri::from_jobject(obj)
  }
}

///|
pub fn CalendarContract_Events::enterprise_content_uri_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
pub fn[T : @JniRuntime.JavaObject] CalendarContract_Events::cast(
  obj : T,
) -> CalendarContract_Events? {
  @JniRuntime.cast(obj.as_jobject())
}
