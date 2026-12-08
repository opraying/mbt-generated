///|
/// Class that represents an Event Entity.
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.EventsEntity>
/// java: android.provider.CalendarContract$EventsEntity
pub struct CalendarContract_EventsEntity(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CalendarContract_EventsEntity with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CalendarContract_EventsEntity with fn from_jobject(
  obj,
) {
  CalendarContract_EventsEntity(obj)
}

///|
pub impl @JniRuntime.JavaObject for CalendarContract_EventsEntity with fn static_class_name() {
  Some(b"android/provider/CalendarContract$EventsEntity")
}

///|
pub impl Eq for CalendarContract_EventsEntity with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CalendarContract_EventsEntity with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CalendarContract_EventsEntity with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CalendarContract_EventsEntity with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CalendarContract_EventsEntity with Eq::{equal, not_equal}

///|
pub extend CalendarContract_EventsEntity with Hash::{hash_combine, hash}

///|
pub extend CalendarContract_EventsEntity with Show::{output, to_string}

///|
pub impl @debug.Debug for CalendarContract_EventsEntity with fn to_repr(self) {
  @debug.Repr::opaque_(
    "CalendarContract_EventsEntity",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CalendarContract_EventsEntity with @debug.Debug::{to_repr}

///|
pub(open) trait IsCalendarContract_EventsEntity {
  fn as_calendar_contract_events_entity(Self) -> CalendarContract_EventsEntity
}

///|
pub impl IsCalendarContract_EventsEntity for CalendarContract_EventsEntity with fn as_calendar_contract_events_entity(
  self,
) {
  self
}

///|
pub extend CalendarContract_EventsEntity with IsCalendarContract_EventsEntity::{
  as_calendar_contract_events_entity,
}

///|
pub impl IsBaseColumns for CalendarContract_EventsEntity with fn as_base_columns(
  self,
) {
  BaseColumns::from_jobject(self.0)
}

///|
pub extend CalendarContract_EventsEntity with IsBaseColumns::{as_base_columns}

///|
pub impl IsCalendarContract_CalendarSyncColumns for CalendarContract_EventsEntity with fn as_calendar_contract_calendar_sync_columns(
  self,
) {
  CalendarContract_CalendarSyncColumns::from_jobject(self.0)
}

///|
pub extend CalendarContract_EventsEntity with IsCalendarContract_CalendarSyncColumns::{
  as_calendar_contract_calendar_sync_columns,
}

///|
pub impl IsCalendarContract_EventsColumns for CalendarContract_EventsEntity with fn as_calendar_contract_events_columns(
  self,
) {
  CalendarContract_EventsColumns::from_jobject(self.0)
}

///|
pub extend CalendarContract_EventsEntity with IsCalendarContract_EventsColumns::{
  as_calendar_contract_events_columns,
}

///|
pub impl IsCalendarContract_SyncColumns for CalendarContract_EventsEntity with fn as_calendar_contract_sync_columns(
  self,
) {
  CalendarContract_SyncColumns::from_jobject(self.0)
}

///|
pub extend CalendarContract_EventsEntity with IsCalendarContract_SyncColumns::{
  as_calendar_contract_sync_columns,
}

///|
pub impl @JavaLang.IsObject for CalendarContract_EventsEntity with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CalendarContract_EventsEntity with @JavaLang.IsObject::{as_object}

///|
let f_calendar_contract_events_entity__content_uri : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/provider/CalendarContract$EventsEntity", b"CONTENT_URI", b"Landroid/net/Uri;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.EventsEntity#CONTENT_URI>
pub fn CalendarContract_EventsEntity::get_content_uri() -> @AndroidNet.Uri? {
  match f_calendar_contract_events_entity__content_uri.get_static_obj() {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
let m_calendar_contract_events_entity__new_entity_iterator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/CalendarContract$EventsEntity", b"newEntityIterator", b"(Landroid/database/Cursor;Landroid/content/ContentProviderClient;)Landroid/content/EntityIterator;",
  true,
)

///|
/// Creates a new iterator for events
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.EventsEntity#newEntityIterator(android.database.Cursor,%20android.content.ContentProviderClient)>
pub fn[
  T0 : @AndroidDatabase.IsCursor,
  T1 : @AndroidContent.IsContentProviderClient,
] CalendarContract_EventsEntity::new_entity_iterator(
  cursor : T0,
  provider : T1,
) -> @AndroidContent.EntityIterator? {
  let args = m_calendar_contract_events_entity__new_entity_iterator.borrow_args(
    2,
  )
  let held0 = cursor.as_cursor().as_jobject()
  args.set_obj(0, held0)
  let held1 = provider.as_content_provider_client().as_jobject()
  args.set_obj(1, held1)
  let value = m_calendar_contract_events_entity__new_entity_iterator.invoke_static_obj(
    args,
  )
  m_calendar_contract_events_entity__new_entity_iterator.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(@AndroidContent.EntityIterator::from_jobject(obj))
  }
}

///|
let m_calendar_contract_events_entity__new_entity_iterator_content_resolver : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/CalendarContract$EventsEntity", b"newEntityIterator", b"(Landroid/database/Cursor;Landroid/content/ContentResolver;)Landroid/content/EntityIterator;",
  true,
)

///|
/// Creates a new iterator for events
/// Docs: <https://developer.android.com/reference/android/provider/CalendarContract.EventsEntity#newEntityIterator(android.database.Cursor,%20android.content.ContentResolver)>
pub fn[T0 : @AndroidDatabase.IsCursor, T1 : @AndroidContent.IsContentResolver] CalendarContract_EventsEntity::new_entity_iterator_content_resolver(
  cursor : T0,
  resolver : T1,
) -> @AndroidContent.EntityIterator? {
  let args = m_calendar_contract_events_entity__new_entity_iterator_content_resolver.borrow_args(
    2,
  )
  let held0 = cursor.as_cursor().as_jobject()
  args.set_obj(0, held0)
  let held1 = resolver.as_content_resolver().as_jobject()
  args.set_obj(1, held1)
  let value = m_calendar_contract_events_entity__new_entity_iterator_content_resolver.invoke_static_obj(
    args,
  )
  m_calendar_contract_events_entity__new_entity_iterator_content_resolver.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(@AndroidContent.EntityIterator::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] CalendarContract_EventsEntity::cast(
  obj : T,
) -> CalendarContract_EventsEntity? {
  @JniRuntime.cast(obj.as_jobject())
}
