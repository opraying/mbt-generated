///|
/// A data kind representing an event.
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.CommonDataKinds.Event>
/// java: android.provider.ContactsContract$CommonDataKinds$Event
pub struct ContactsContract_CommonDataKinds_Event(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ContactsContract_CommonDataKinds_Event with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ContactsContract_CommonDataKinds_Event with fn from_jobject(
  obj,
) {
  ContactsContract_CommonDataKinds_Event(obj)
}

///|
pub impl @JniRuntime.JavaObject for ContactsContract_CommonDataKinds_Event with fn static_class_name() {
  Some(b"android/provider/ContactsContract$CommonDataKinds$Event")
}

///|
pub impl Eq for ContactsContract_CommonDataKinds_Event with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for ContactsContract_CommonDataKinds_Event with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ContactsContract_CommonDataKinds_Event with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ContactsContract_CommonDataKinds_Event with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ContactsContract_CommonDataKinds_Event with Eq::{equal, not_equal}

///|
pub extend ContactsContract_CommonDataKinds_Event with Hash::{
  hash_combine,
  hash,
}

///|
pub extend ContactsContract_CommonDataKinds_Event with Show::{output, to_string}

///|
pub impl @debug.Debug for ContactsContract_CommonDataKinds_Event with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ContactsContract_CommonDataKinds_Event",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ContactsContract_CommonDataKinds_Event with @debug.Debug::{to_repr}

///|
pub(open) trait IsContactsContract_CommonDataKinds_Event {
  fn as_contacts_contract_common_data_kinds_event(Self) -> ContactsContract_CommonDataKinds_Event
}

///|
pub impl IsContactsContract_CommonDataKinds_Event for ContactsContract_CommonDataKinds_Event with fn as_contacts_contract_common_data_kinds_event(
  self,
) {
  self
}

///|
pub extend ContactsContract_CommonDataKinds_Event with IsContactsContract_CommonDataKinds_Event::{
  as_contacts_contract_common_data_kinds_event,
}

///|
pub impl IsBaseColumns for ContactsContract_CommonDataKinds_Event with fn as_base_columns(
  self,
) {
  BaseColumns::from_jobject(self.0)
}

///|
pub extend ContactsContract_CommonDataKinds_Event with IsBaseColumns::{
  as_base_columns,
}

///|
pub impl IsContactsContract_CommonDataKinds_BaseTypes for ContactsContract_CommonDataKinds_Event with fn as_contacts_contract_common_data_kinds_base_types(
  self,
) {
  ContactsContract_CommonDataKinds_BaseTypes::from_jobject(self.0)
}

///|
pub extend ContactsContract_CommonDataKinds_Event with IsContactsContract_CommonDataKinds_BaseTypes::{
  as_contacts_contract_common_data_kinds_base_types,
}

///|
pub impl IsContactsContract_CommonDataKinds_CommonColumns for ContactsContract_CommonDataKinds_Event with fn as_contacts_contract_common_data_kinds_common_columns(
  self,
) {
  ContactsContract_CommonDataKinds_CommonColumns::from_jobject(self.0)
}

///|
pub extend ContactsContract_CommonDataKinds_Event with IsContactsContract_CommonDataKinds_CommonColumns::{
  as_contacts_contract_common_data_kinds_common_columns,
}

///|
pub impl IsContactsContract_ContactNameColumns for ContactsContract_CommonDataKinds_Event with fn as_contacts_contract_contact_name_columns(
  self,
) {
  ContactsContract_ContactNameColumns::from_jobject(self.0)
}

///|
pub extend ContactsContract_CommonDataKinds_Event with IsContactsContract_ContactNameColumns::{
  as_contacts_contract_contact_name_columns,
}

///|
pub impl IsContactsContract_ContactOptionsColumns for ContactsContract_CommonDataKinds_Event with fn as_contacts_contract_contact_options_columns(
  self,
) {
  ContactsContract_ContactOptionsColumns::from_jobject(self.0)
}

///|
pub extend ContactsContract_CommonDataKinds_Event with IsContactsContract_ContactOptionsColumns::{
  as_contacts_contract_contact_options_columns,
}

///|
pub impl IsContactsContract_ContactStatusColumns for ContactsContract_CommonDataKinds_Event with fn as_contacts_contract_contact_status_columns(
  self,
) {
  ContactsContract_ContactStatusColumns::from_jobject(self.0)
}

///|
pub extend ContactsContract_CommonDataKinds_Event with IsContactsContract_ContactStatusColumns::{
  as_contacts_contract_contact_status_columns,
}

///|
pub impl IsContactsContract_ContactsColumns for ContactsContract_CommonDataKinds_Event with fn as_contacts_contract_contacts_columns(
  self,
) {
  ContactsContract_ContactsColumns::from_jobject(self.0)
}

///|
pub extend ContactsContract_CommonDataKinds_Event with IsContactsContract_ContactsColumns::{
  as_contacts_contract_contacts_columns,
}

///|
pub impl IsContactsContract_DataColumns for ContactsContract_CommonDataKinds_Event with fn as_contacts_contract_data_columns(
  self,
) {
  ContactsContract_DataColumns::from_jobject(self.0)
}

///|
pub extend ContactsContract_CommonDataKinds_Event with IsContactsContract_DataColumns::{
  as_contacts_contract_data_columns,
}

///|
pub impl IsContactsContract_DataColumnsWithJoins for ContactsContract_CommonDataKinds_Event with fn as_contacts_contract_data_columns_with_joins(
  self,
) {
  ContactsContract_DataColumnsWithJoins::from_jobject(self.0)
}

///|
pub extend ContactsContract_CommonDataKinds_Event with IsContactsContract_DataColumnsWithJoins::{
  as_contacts_contract_data_columns_with_joins,
}

///|
pub impl IsContactsContract_DataUsageStatColumns for ContactsContract_CommonDataKinds_Event with fn as_contacts_contract_data_usage_stat_columns(
  self,
) {
  ContactsContract_DataUsageStatColumns::from_jobject(self.0)
}

///|
pub extend ContactsContract_CommonDataKinds_Event with IsContactsContract_DataUsageStatColumns::{
  as_contacts_contract_data_usage_stat_columns,
}

///|
pub impl IsContactsContract_RawContactsColumns for ContactsContract_CommonDataKinds_Event with fn as_contacts_contract_raw_contacts_columns(
  self,
) {
  ContactsContract_RawContactsColumns::from_jobject(self.0)
}

///|
pub extend ContactsContract_CommonDataKinds_Event with IsContactsContract_RawContactsColumns::{
  as_contacts_contract_raw_contacts_columns,
}

///|
pub impl IsContactsContract_StatusColumns for ContactsContract_CommonDataKinds_Event with fn as_contacts_contract_status_columns(
  self,
) {
  ContactsContract_StatusColumns::from_jobject(self.0)
}

///|
pub extend ContactsContract_CommonDataKinds_Event with IsContactsContract_StatusColumns::{
  as_contacts_contract_status_columns,
}

///|
pub impl @JavaLang.IsObject for ContactsContract_CommonDataKinds_Event with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ContactsContract_CommonDataKinds_Event with @JavaLang.IsObject::{
  as_object,
}

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.CommonDataKinds.Event#CONTENT_ITEM_TYPE>
pub const ContactsContract_CommonDataKinds_Event_CONTENT_ITEM_TYPE : String = "vnd.android.cursor.item/contact_event"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.CommonDataKinds.Event#EXTRA_ADDRESS_BOOK_INDEX>
pub const ContactsContract_CommonDataKinds_Event_EXTRA_ADDRESS_BOOK_INDEX : String = "android.provider.extra.ADDRESS_BOOK_INDEX"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.CommonDataKinds.Event#EXTRA_ADDRESS_BOOK_INDEX_COUNTS>
pub const ContactsContract_CommonDataKinds_Event_EXTRA_ADDRESS_BOOK_INDEX_COUNTS : String = "android.provider.extra.ADDRESS_BOOK_INDEX_COUNTS"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.CommonDataKinds.Event#EXTRA_ADDRESS_BOOK_INDEX_TITLES>
pub const ContactsContract_CommonDataKinds_Event_EXTRA_ADDRESS_BOOK_INDEX_TITLES : String = "android.provider.extra.ADDRESS_BOOK_INDEX_TITLES"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.CommonDataKinds.Event#START_DATE>
pub const ContactsContract_CommonDataKinds_Event_START_DATE : String = "data1"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.CommonDataKinds.Event#TYPE_ANNIVERSARY>
pub const ContactsContract_CommonDataKinds_Event_TYPE_ANNIVERSARY : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.CommonDataKinds.Event#TYPE_BIRTHDAY>
pub const ContactsContract_CommonDataKinds_Event_TYPE_BIRTHDAY : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.CommonDataKinds.Event#TYPE_OTHER>
pub const ContactsContract_CommonDataKinds_Event_TYPE_OTHER : Int32 = 2

///|
let m_contacts_contract_common_data_kinds_event__get_type_label : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/ContactsContract$CommonDataKinds$Event", b"getTypeLabel", b"(Landroid/content/res/Resources;ILjava/lang/CharSequence;)Ljava/lang/CharSequence;",
  true,
)

///|
/// Return a `CharSequence` that best describes the given type, possibly substituting the given `#LABEL` value for `#TYPE_CUSTOM`.
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.CommonDataKinds.Event#getTypeLabel(android.content.res.Resources,%20int,%20java.lang.CharSequence)>
pub fn[T0 : @AndroidContentRes.IsResources, T2 : @JavaLang.ToCharSequence] ContactsContract_CommonDataKinds_Event::get_type_label(
  res : T0,
  type_ : Int32,
  label : T2,
) -> @JavaLang.CharSequence? {
  let args = m_contacts_contract_common_data_kinds_event__get_type_label.borrow_args(
    3,
  )
  let held0 = res.as_resources().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, type_)
  let held2 = label.to_char_sequence()
  args.set_obj(2, held2)
  let value = m_contacts_contract_common_data_kinds_event__get_type_label.invoke_static_obj(
    args,
  )
  m_contacts_contract_common_data_kinds_event__get_type_label.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_contacts_contract_common_data_kinds_event__get_type_resource : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/ContactsContract$CommonDataKinds$Event", b"getTypeResource",
  b"(Ljava/lang/Integer;)I", true,
)

///|
/// Return the string resource that best describes the given `#TYPE`.
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.CommonDataKinds.Event#getTypeResource(java.lang.Integer)>
pub fn[T : @JavaLang.IsInteger] ContactsContract_CommonDataKinds_Event::get_type_resource(
  type_ : T,
) -> Int32 {
  let value = m_contacts_contract_common_data_kinds_event__get_type_resource.invoke_static_i32_obj(
    type_.as_integer().as_jobject(),
  )
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] ContactsContract_CommonDataKinds_Event::cast(
  obj : T,
) -> ContactsContract_CommonDataKinds_Event? {
  @JniRuntime.cast(obj.as_jobject())
}
