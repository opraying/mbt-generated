///|
/// Fields for accessing the Extended Properties.
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.ExtendedProperties>
/// java: android.provider.CalendarContract$ExtendedProperties
pub struct CalendarContract_ExtendedProperties(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CalendarContract_ExtendedProperties with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CalendarContract_ExtendedProperties with fn from_jobject(
  obj,
) {
  CalendarContract_ExtendedProperties(obj)
}

///|
pub impl @JniRuntime.JavaObject for CalendarContract_ExtendedProperties with fn static_class_name() {
  Some(b"android/provider/CalendarContract$ExtendedProperties")
}

///|
pub impl Eq for CalendarContract_ExtendedProperties with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CalendarContract_ExtendedProperties with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CalendarContract_ExtendedProperties with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CalendarContract_ExtendedProperties with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CalendarContract_ExtendedProperties with Eq::{equal, not_equal}

///|
pub extend CalendarContract_ExtendedProperties with Hash::{hash_combine, hash}

///|
pub extend CalendarContract_ExtendedProperties with Show::{output, to_string}

///|
pub impl @debug.Debug for CalendarContract_ExtendedProperties with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "CalendarContract_ExtendedProperties",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CalendarContract_ExtendedProperties with @debug.Debug::{to_repr}

///|
pub(open) trait IsCalendarContract_ExtendedProperties {
  fn as_calendar_contract_extended_properties(Self) -> CalendarContract_ExtendedProperties
}

///|
pub impl IsCalendarContract_ExtendedProperties for CalendarContract_ExtendedProperties with fn as_calendar_contract_extended_properties(
  self,
) {
  self
}

///|
pub extend CalendarContract_ExtendedProperties with IsCalendarContract_ExtendedProperties::{
  as_calendar_contract_extended_properties,
}

///|
pub impl IsBaseColumns for CalendarContract_ExtendedProperties with fn as_base_columns(
  self,
) {
  BaseColumns::from_jobject(self.0)
}

///|
pub extend CalendarContract_ExtendedProperties with IsBaseColumns::{
  as_base_columns,
}

///|
pub impl IsCalendarContract_EventsColumns for CalendarContract_ExtendedProperties with fn as_calendar_contract_events_columns(
  self,
) {
  CalendarContract_EventsColumns::from_jobject(self.0)
}

///|
pub extend CalendarContract_ExtendedProperties with IsCalendarContract_EventsColumns::{
  as_calendar_contract_events_columns,
}

///|
pub impl IsCalendarContract_ExtendedPropertiesColumns for CalendarContract_ExtendedProperties with fn as_calendar_contract_extended_properties_columns(
  self,
) {
  CalendarContract_ExtendedPropertiesColumns::from_jobject(self.0)
}

///|
pub extend CalendarContract_ExtendedProperties with IsCalendarContract_ExtendedPropertiesColumns::{
  as_calendar_contract_extended_properties_columns,
}

///|
pub impl @JavaLang.IsObject for CalendarContract_ExtendedProperties with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CalendarContract_ExtendedProperties with @JavaLang.IsObject::{
  as_object,
}

///|
let f_calendar_contract_extended_properties__content_uri : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/provider/CalendarContract$ExtendedProperties", b"CONTENT_URI", b"Landroid/net/Uri;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.ExtendedProperties#CONTENT_URI>
pub fn CalendarContract_ExtendedProperties::get_content_uri() -> @AndroidNet.Uri? {
  match f_calendar_contract_extended_properties__content_uri.get_static_obj() {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] CalendarContract_ExtendedProperties::cast(
  obj : T,
) -> CalendarContract_ExtendedProperties? {
  @JniRuntime.cast(obj.as_jobject())
}
