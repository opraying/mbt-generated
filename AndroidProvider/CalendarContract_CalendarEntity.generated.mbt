///|
/// Class that represents a Calendar Entity.
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.CalendarEntity>
/// java: android.provider.CalendarContract$CalendarEntity
pub struct CalendarContract_CalendarEntity(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CalendarContract_CalendarEntity with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CalendarContract_CalendarEntity with fn from_jobject(
  obj,
) {
  CalendarContract_CalendarEntity(obj)
}

///|
pub impl @JniRuntime.JavaObject for CalendarContract_CalendarEntity with fn static_class_name() {
  Some(b"android/provider/CalendarContract$CalendarEntity")
}

///|
pub impl Eq for CalendarContract_CalendarEntity with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CalendarContract_CalendarEntity with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CalendarContract_CalendarEntity with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CalendarContract_CalendarEntity with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CalendarContract_CalendarEntity with Eq::{equal, not_equal}

///|
pub extend CalendarContract_CalendarEntity with Hash::{hash_combine, hash}

///|
pub extend CalendarContract_CalendarEntity with Show::{output, to_string}

///|
pub impl @debug.Debug for CalendarContract_CalendarEntity with fn to_repr(self) {
  @debug.Repr::opaque_(
    "CalendarContract_CalendarEntity",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CalendarContract_CalendarEntity with @debug.Debug::{to_repr}

///|
pub(open) trait IsCalendarContract_CalendarEntity {
  fn as_calendar_contract_calendar_entity(Self) -> CalendarContract_CalendarEntity
}

///|
pub impl IsCalendarContract_CalendarEntity for CalendarContract_CalendarEntity with fn as_calendar_contract_calendar_entity(
  self,
) {
  self
}

///|
pub extend CalendarContract_CalendarEntity with IsCalendarContract_CalendarEntity::{
  as_calendar_contract_calendar_entity,
}

///|
pub impl IsBaseColumns for CalendarContract_CalendarEntity with fn as_base_columns(
  self,
) {
  BaseColumns::from_jobject(self.0)
}

///|
pub extend CalendarContract_CalendarEntity with IsBaseColumns::{as_base_columns}

///|
pub impl IsCalendarContract_CalendarColumns for CalendarContract_CalendarEntity with fn as_calendar_contract_calendar_columns(
  self,
) {
  CalendarContract_CalendarColumns::from_jobject(self.0)
}

///|
pub extend CalendarContract_CalendarEntity with IsCalendarContract_CalendarColumns::{
  as_calendar_contract_calendar_columns,
}

///|
pub impl IsCalendarContract_CalendarSyncColumns for CalendarContract_CalendarEntity with fn as_calendar_contract_calendar_sync_columns(
  self,
) {
  CalendarContract_CalendarSyncColumns::from_jobject(self.0)
}

///|
pub extend CalendarContract_CalendarEntity with IsCalendarContract_CalendarSyncColumns::{
  as_calendar_contract_calendar_sync_columns,
}

///|
pub impl IsCalendarContract_SyncColumns for CalendarContract_CalendarEntity with fn as_calendar_contract_sync_columns(
  self,
) {
  CalendarContract_SyncColumns::from_jobject(self.0)
}

///|
pub extend CalendarContract_CalendarEntity with IsCalendarContract_SyncColumns::{
  as_calendar_contract_sync_columns,
}

///|
pub impl @JavaLang.IsObject for CalendarContract_CalendarEntity with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CalendarContract_CalendarEntity with @JavaLang.IsObject::{as_object}

///|
let f_calendar_contract_calendar_entity__content_uri : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/provider/CalendarContract$CalendarEntity", b"CONTENT_URI", b"Landroid/net/Uri;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.CalendarEntity#CONTENT_URI>
pub fn CalendarContract_CalendarEntity::get_content_uri() -> @AndroidNet.Uri? {
  match f_calendar_contract_calendar_entity__content_uri.get_static_obj() {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
let m_calendar_contract_calendar_entity__new_entity_iterator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/CalendarContract$CalendarEntity", b"newEntityIterator", b"(Landroid/database/Cursor;)Landroid/content/EntityIterator;",
  true,
)

///|
/// Creates an entity iterator for the given cursor.
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.CalendarEntity#newEntityIterator(android.database.Cursor)>
pub fn[T : @AndroidDatabase.IsCursor] CalendarContract_CalendarEntity::new_entity_iterator(
  cursor : T,
) -> @AndroidContent.EntityIterator? {
  let value = m_calendar_contract_calendar_entity__new_entity_iterator.invoke_static_obj_obj(
    cursor.as_cursor().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidContent.EntityIterator::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] CalendarContract_CalendarEntity::cast(
  obj : T,
) -> CalendarContract_CalendarEntity? {
  @JniRuntime.cast(obj.as_jobject())
}
