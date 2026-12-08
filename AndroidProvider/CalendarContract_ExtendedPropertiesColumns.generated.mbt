///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.ExtendedPropertiesColumns>
/// java: android.provider.CalendarContract$ExtendedPropertiesColumns
pub struct CalendarContract_ExtendedPropertiesColumns(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CalendarContract_ExtendedPropertiesColumns with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CalendarContract_ExtendedPropertiesColumns with fn from_jobject(
  obj,
) {
  CalendarContract_ExtendedPropertiesColumns(obj)
}

///|
pub impl @JniRuntime.JavaObject for CalendarContract_ExtendedPropertiesColumns with fn static_class_name() {
  Some(b"android/provider/CalendarContract$ExtendedPropertiesColumns")
}

///|
pub impl Eq for CalendarContract_ExtendedPropertiesColumns with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for CalendarContract_ExtendedPropertiesColumns with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CalendarContract_ExtendedPropertiesColumns with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CalendarContract_ExtendedPropertiesColumns with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CalendarContract_ExtendedPropertiesColumns with Eq::{
  equal,
  not_equal,
}

///|
pub extend CalendarContract_ExtendedPropertiesColumns with Hash::{
  hash_combine,
  hash,
}

///|
pub extend CalendarContract_ExtendedPropertiesColumns with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for CalendarContract_ExtendedPropertiesColumns with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "CalendarContract_ExtendedPropertiesColumns",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CalendarContract_ExtendedPropertiesColumns with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsCalendarContract_ExtendedPropertiesColumns {
  fn as_calendar_contract_extended_properties_columns(Self) -> CalendarContract_ExtendedPropertiesColumns
}

///|
pub impl IsCalendarContract_ExtendedPropertiesColumns for CalendarContract_ExtendedPropertiesColumns with fn as_calendar_contract_extended_properties_columns(
  self,
) {
  self
}

///|
pub extend CalendarContract_ExtendedPropertiesColumns with IsCalendarContract_ExtendedPropertiesColumns::{
  as_calendar_contract_extended_properties_columns,
}

///|
pub impl @JavaLang.IsObject for CalendarContract_ExtendedPropertiesColumns with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CalendarContract_ExtendedPropertiesColumns with @JavaLang.IsObject::{
  as_object,
}

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.ExtendedPropertiesColumns#EVENT_ID>
pub const CalendarContract_ExtendedPropertiesColumns_EVENT_ID : String = "event_id"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.ExtendedPropertiesColumns#NAME>
pub const CalendarContract_ExtendedPropertiesColumns_NAME : String = "name"

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.ExtendedPropertiesColumns#VALUE>
pub const CalendarContract_ExtendedPropertiesColumns_VALUE : String = "value"

///|
pub fn[T : @JniRuntime.JavaObject] CalendarContract_ExtendedPropertiesColumns::cast(
  obj : T,
) -> CalendarContract_ExtendedPropertiesColumns? {
  @JniRuntime.cast(obj.as_jobject())
}
