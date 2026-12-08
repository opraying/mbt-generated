///|
/// Fields and helpers for accessing calendar alerts information.
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.CalendarAlerts>
/// java: android.provider.CalendarContract$CalendarAlerts
pub struct CalendarContract_CalendarAlerts(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CalendarContract_CalendarAlerts with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CalendarContract_CalendarAlerts with fn from_jobject(
  obj,
) {
  CalendarContract_CalendarAlerts(obj)
}

///|
pub impl @JniRuntime.JavaObject for CalendarContract_CalendarAlerts with fn static_class_name() {
  Some(b"android/provider/CalendarContract$CalendarAlerts")
}

///|
pub impl Eq for CalendarContract_CalendarAlerts with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CalendarContract_CalendarAlerts with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CalendarContract_CalendarAlerts with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CalendarContract_CalendarAlerts with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CalendarContract_CalendarAlerts with Eq::{equal, not_equal}

///|
pub extend CalendarContract_CalendarAlerts with Hash::{hash_combine, hash}

///|
pub extend CalendarContract_CalendarAlerts with Show::{output, to_string}

///|
pub impl @debug.Debug for CalendarContract_CalendarAlerts with fn to_repr(self) {
  @debug.Repr::opaque_(
    "CalendarContract_CalendarAlerts",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CalendarContract_CalendarAlerts with @debug.Debug::{to_repr}

///|
pub(open) trait IsCalendarContract_CalendarAlerts {
  fn as_calendar_contract_calendar_alerts(Self) -> CalendarContract_CalendarAlerts
}

///|
pub impl IsCalendarContract_CalendarAlerts for CalendarContract_CalendarAlerts with fn as_calendar_contract_calendar_alerts(
  self,
) {
  self
}

///|
pub extend CalendarContract_CalendarAlerts with IsCalendarContract_CalendarAlerts::{
  as_calendar_contract_calendar_alerts,
}

///|
pub impl IsBaseColumns for CalendarContract_CalendarAlerts with fn as_base_columns(
  self,
) {
  BaseColumns::from_jobject(self.0)
}

///|
pub extend CalendarContract_CalendarAlerts with IsBaseColumns::{as_base_columns}

///|
pub impl IsCalendarContract_CalendarAlertsColumns for CalendarContract_CalendarAlerts with fn as_calendar_contract_calendar_alerts_columns(
  self,
) {
  CalendarContract_CalendarAlertsColumns::from_jobject(self.0)
}

///|
pub extend CalendarContract_CalendarAlerts with IsCalendarContract_CalendarAlertsColumns::{
  as_calendar_contract_calendar_alerts_columns,
}

///|
pub impl IsCalendarContract_CalendarColumns for CalendarContract_CalendarAlerts with fn as_calendar_contract_calendar_columns(
  self,
) {
  CalendarContract_CalendarColumns::from_jobject(self.0)
}

///|
pub extend CalendarContract_CalendarAlerts with IsCalendarContract_CalendarColumns::{
  as_calendar_contract_calendar_columns,
}

///|
pub impl IsCalendarContract_EventsColumns for CalendarContract_CalendarAlerts with fn as_calendar_contract_events_columns(
  self,
) {
  CalendarContract_EventsColumns::from_jobject(self.0)
}

///|
pub extend CalendarContract_CalendarAlerts with IsCalendarContract_EventsColumns::{
  as_calendar_contract_events_columns,
}

///|
pub impl @JavaLang.IsObject for CalendarContract_CalendarAlerts with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CalendarContract_CalendarAlerts with @JavaLang.IsObject::{as_object}

///|
let f_calendar_contract_calendar_alerts__content_uri : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/provider/CalendarContract$CalendarAlerts", b"CONTENT_URI", b"Landroid/net/Uri;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.CalendarAlerts#CONTENT_URI>
pub fn CalendarContract_CalendarAlerts::get_content_uri() -> @AndroidNet.Uri? {
  match f_calendar_contract_calendar_alerts__content_uri.get_static_obj() {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
let f_calendar_contract_calendar_alerts__content_uri_by_instance : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/provider/CalendarContract$CalendarAlerts", b"CONTENT_URI_BY_INSTANCE",
  b"Landroid/net/Uri;", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.CalendarAlerts#CONTENT_URI_BY_INSTANCE>
pub fn CalendarContract_CalendarAlerts::get_content_uri_by_instance() -> @AndroidNet.Uri? {
  match
    f_calendar_contract_calendar_alerts__content_uri_by_instance.get_static_obj() {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] CalendarContract_CalendarAlerts::cast(
  obj : T,
) -> CalendarContract_CalendarAlerts? {
  @JniRuntime.cast(obj.as_jobject())
}
