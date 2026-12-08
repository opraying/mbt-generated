///|
/// Fields for accessing colors available for a given account.
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.Colors>
/// java: android.provider.CalendarContract$Colors
pub struct CalendarContract_Colors(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CalendarContract_Colors with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CalendarContract_Colors with fn from_jobject(
  obj,
) {
  CalendarContract_Colors(obj)
}

///|
pub impl @JniRuntime.JavaObject for CalendarContract_Colors with fn static_class_name() {
  Some(b"android/provider/CalendarContract$Colors")
}

///|
pub impl Eq for CalendarContract_Colors with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CalendarContract_Colors with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CalendarContract_Colors with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CalendarContract_Colors with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CalendarContract_Colors with Eq::{equal, not_equal}

///|
pub extend CalendarContract_Colors with Hash::{hash_combine, hash}

///|
pub extend CalendarContract_Colors with Show::{output, to_string}

///|
pub impl @debug.Debug for CalendarContract_Colors with fn to_repr(self) {
  @debug.Repr::opaque_(
    "CalendarContract_Colors",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CalendarContract_Colors with @debug.Debug::{to_repr}

///|
pub(open) trait IsCalendarContract_Colors {
  fn as_calendar_contract_colors(Self) -> CalendarContract_Colors
}

///|
pub impl IsCalendarContract_Colors for CalendarContract_Colors with fn as_calendar_contract_colors(
  self,
) {
  self
}

///|
pub extend CalendarContract_Colors with IsCalendarContract_Colors::{
  as_calendar_contract_colors,
}

///|
pub impl IsBaseColumns for CalendarContract_Colors with fn as_base_columns(self) {
  BaseColumns::from_jobject(self.0)
}

///|
pub extend CalendarContract_Colors with IsBaseColumns::{as_base_columns}

///|
pub impl IsCalendarContract_ColorsColumns for CalendarContract_Colors with fn as_calendar_contract_colors_columns(
  self,
) {
  CalendarContract_ColorsColumns::from_jobject(self.0)
}

///|
pub extend CalendarContract_Colors with IsCalendarContract_ColorsColumns::{
  as_calendar_contract_colors_columns,
}

///|
pub impl IsSyncStateContract_Columns for CalendarContract_Colors with fn as_sync_state_contract_columns(
  self,
) {
  SyncStateContract_Columns::from_jobject(self.0)
}

///|
pub extend CalendarContract_Colors with IsSyncStateContract_Columns::{
  as_sync_state_contract_columns,
}

///|
pub impl @JavaLang.IsObject for CalendarContract_Colors with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CalendarContract_Colors with @JavaLang.IsObject::{as_object}

///|
let f_calendar_contract_colors__content_uri : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/provider/CalendarContract$Colors", b"CONTENT_URI", b"Landroid/net/Uri;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.Colors#CONTENT_URI>
pub fn CalendarContract_Colors::get_content_uri() -> @AndroidNet.Uri? {
  match f_calendar_contract_colors__content_uri.get_static_obj() {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] CalendarContract_Colors::cast(
  obj : T,
) -> CalendarContract_Colors? {
  @JniRuntime.cast(obj.as_jobject())
}
