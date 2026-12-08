///|
/// Constants and helpers for the Calendars table, which contains details for individual calendars.
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.Calendars>
/// java: android.provider.CalendarContract$Calendars
pub struct CalendarContract_Calendars(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CalendarContract_Calendars with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CalendarContract_Calendars with fn from_jobject(
  obj,
) {
  CalendarContract_Calendars(obj)
}

///|
pub impl @JniRuntime.JavaObject for CalendarContract_Calendars with fn static_class_name() {
  Some(b"android/provider/CalendarContract$Calendars")
}

///|
pub impl Eq for CalendarContract_Calendars with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CalendarContract_Calendars with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CalendarContract_Calendars with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CalendarContract_Calendars with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CalendarContract_Calendars with Eq::{equal, not_equal}

///|
pub extend CalendarContract_Calendars with Hash::{hash_combine, hash}

///|
pub extend CalendarContract_Calendars with Show::{output, to_string}

///|
pub impl @debug.Debug for CalendarContract_Calendars with fn to_repr(self) {
  @debug.Repr::opaque_(
    "CalendarContract_Calendars",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CalendarContract_Calendars with @debug.Debug::{to_repr}

///|
pub(open) trait IsCalendarContract_Calendars {
  fn as_calendar_contract_calendars(Self) -> CalendarContract_Calendars
}

///|
pub impl IsCalendarContract_Calendars for CalendarContract_Calendars with fn as_calendar_contract_calendars(
  self,
) {
  self
}

///|
pub extend CalendarContract_Calendars with IsCalendarContract_Calendars::{
  as_calendar_contract_calendars,
}

///|
pub impl IsBaseColumns for CalendarContract_Calendars with fn as_base_columns(
  self,
) {
  BaseColumns::from_jobject(self.0)
}

///|
pub extend CalendarContract_Calendars with IsBaseColumns::{as_base_columns}

///|
pub impl IsCalendarContract_CalendarColumns for CalendarContract_Calendars with fn as_calendar_contract_calendar_columns(
  self,
) {
  CalendarContract_CalendarColumns::from_jobject(self.0)
}

///|
pub extend CalendarContract_Calendars with IsCalendarContract_CalendarColumns::{
  as_calendar_contract_calendar_columns,
}

///|
pub impl IsCalendarContract_CalendarSyncColumns for CalendarContract_Calendars with fn as_calendar_contract_calendar_sync_columns(
  self,
) {
  CalendarContract_CalendarSyncColumns::from_jobject(self.0)
}

///|
pub extend CalendarContract_Calendars with IsCalendarContract_CalendarSyncColumns::{
  as_calendar_contract_calendar_sync_columns,
}

///|
pub impl IsCalendarContract_SyncColumns for CalendarContract_Calendars with fn as_calendar_contract_sync_columns(
  self,
) {
  CalendarContract_SyncColumns::from_jobject(self.0)
}

///|
pub extend CalendarContract_Calendars with IsCalendarContract_SyncColumns::{
  as_calendar_contract_sync_columns,
}

///|
pub impl @JavaLang.IsObject for CalendarContract_Calendars with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CalendarContract_Calendars with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.Calendars#CALENDAR_LOCATION>
pub const CalendarContract_Calendars_CALENDAR_LOCATION : String = "calendar_location"

///|
let f_calendar_contract_calendars__content_uri : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/provider/CalendarContract$Calendars", b"CONTENT_URI", b"Landroid/net/Uri;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.Calendars#CONTENT_URI>
pub fn CalendarContract_Calendars::get_content_uri() -> @AndroidNet.Uri? {
  match f_calendar_contract_calendars__content_uri.get_static_obj() {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.Calendars#DEFAULT_SORT_ORDER>
pub const CalendarContract_Calendars_DEFAULT_SORT_ORDER : String = "calendar_displayName"

///|
let f_calendar_contract_calendars__enterprise_content_uri : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/provider/CalendarContract$Calendars", b"ENTERPRISE_CONTENT_URI", b"Landroid/net/Uri;",
  true,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.Calendars#ENTERPRISE_CONTENT_URI>
pub fn CalendarContract_Calendars::get_enterprise_content_uri() -> @AndroidNet.Uri raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  match f_calendar_contract_calendars__enterprise_content_uri.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidNet.Uri::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidNet.Uri::from_jobject(obj)
  }
}

///|
pub fn CalendarContract_Calendars::enterprise_content_uri_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.Calendars#NAME>
pub const CalendarContract_Calendars_NAME : String = "name"

///|
pub fn[T : @JniRuntime.JavaObject] CalendarContract_Calendars::cast(
  obj : T,
) -> CalendarContract_Calendars? {
  @JniRuntime.cast(obj.as_jobject())
}
