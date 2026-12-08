///|
/// A data kind representing an IM address
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.CommonDataKinds.Im>
/// java: android.provider.ContactsContract$CommonDataKinds$Im
pub struct ContactsContract_CommonDataKinds_Im(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ContactsContract_CommonDataKinds_Im with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ContactsContract_CommonDataKinds_Im with fn from_jobject(
  obj,
) {
  ContactsContract_CommonDataKinds_Im(obj)
}

///|
pub impl @JniRuntime.JavaObject for ContactsContract_CommonDataKinds_Im with fn static_class_name() {
  Some(b"android/provider/ContactsContract$CommonDataKinds$Im")
}

///|
pub impl Eq for ContactsContract_CommonDataKinds_Im with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ContactsContract_CommonDataKinds_Im with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ContactsContract_CommonDataKinds_Im with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ContactsContract_CommonDataKinds_Im with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ContactsContract_CommonDataKinds_Im with Eq::{equal, not_equal}

///|
pub extend ContactsContract_CommonDataKinds_Im with Hash::{hash_combine, hash}

///|
pub extend ContactsContract_CommonDataKinds_Im with Show::{output, to_string}

///|
pub impl @debug.Debug for ContactsContract_CommonDataKinds_Im with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ContactsContract_CommonDataKinds_Im",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ContactsContract_CommonDataKinds_Im with @debug.Debug::{to_repr}

///|
pub(open) trait IsContactsContract_CommonDataKinds_Im {
  fn as_contacts_contract_common_data_kinds_im(Self) -> ContactsContract_CommonDataKinds_Im
}

///|
pub impl IsContactsContract_CommonDataKinds_Im for ContactsContract_CommonDataKinds_Im with fn as_contacts_contract_common_data_kinds_im(
  self,
) {
  self
}

///|
pub extend ContactsContract_CommonDataKinds_Im with IsContactsContract_CommonDataKinds_Im::{
  as_contacts_contract_common_data_kinds_im,
}

///|
pub impl IsBaseColumns for ContactsContract_CommonDataKinds_Im with fn as_base_columns(
  self,
) {
  BaseColumns::from_jobject(self.0)
}

///|
pub extend ContactsContract_CommonDataKinds_Im with IsBaseColumns::{
  as_base_columns,
}

///|
pub impl IsContactsContract_CommonDataKinds_BaseTypes for ContactsContract_CommonDataKinds_Im with fn as_contacts_contract_common_data_kinds_base_types(
  self,
) {
  ContactsContract_CommonDataKinds_BaseTypes::from_jobject(self.0)
}

///|
pub extend ContactsContract_CommonDataKinds_Im with IsContactsContract_CommonDataKinds_BaseTypes::{
  as_contacts_contract_common_data_kinds_base_types,
}

///|
pub impl IsContactsContract_CommonDataKinds_CommonColumns for ContactsContract_CommonDataKinds_Im with fn as_contacts_contract_common_data_kinds_common_columns(
  self,
) {
  ContactsContract_CommonDataKinds_CommonColumns::from_jobject(self.0)
}

///|
pub extend ContactsContract_CommonDataKinds_Im with IsContactsContract_CommonDataKinds_CommonColumns::{
  as_contacts_contract_common_data_kinds_common_columns,
}

///|
pub impl IsContactsContract_ContactNameColumns for ContactsContract_CommonDataKinds_Im with fn as_contacts_contract_contact_name_columns(
  self,
) {
  ContactsContract_ContactNameColumns::from_jobject(self.0)
}

///|
pub extend ContactsContract_CommonDataKinds_Im with IsContactsContract_ContactNameColumns::{
  as_contacts_contract_contact_name_columns,
}

///|
pub impl IsContactsContract_ContactOptionsColumns for ContactsContract_CommonDataKinds_Im with fn as_contacts_contract_contact_options_columns(
  self,
) {
  ContactsContract_ContactOptionsColumns::from_jobject(self.0)
}

///|
pub extend ContactsContract_CommonDataKinds_Im with IsContactsContract_ContactOptionsColumns::{
  as_contacts_contract_contact_options_columns,
}

///|
pub impl IsContactsContract_ContactStatusColumns for ContactsContract_CommonDataKinds_Im with fn as_contacts_contract_contact_status_columns(
  self,
) {
  ContactsContract_ContactStatusColumns::from_jobject(self.0)
}

///|
pub extend ContactsContract_CommonDataKinds_Im with IsContactsContract_ContactStatusColumns::{
  as_contacts_contract_contact_status_columns,
}

///|
pub impl IsContactsContract_ContactsColumns for ContactsContract_CommonDataKinds_Im with fn as_contacts_contract_contacts_columns(
  self,
) {
  ContactsContract_ContactsColumns::from_jobject(self.0)
}

///|
pub extend ContactsContract_CommonDataKinds_Im with IsContactsContract_ContactsColumns::{
  as_contacts_contract_contacts_columns,
}

///|
pub impl IsContactsContract_DataColumns for ContactsContract_CommonDataKinds_Im with fn as_contacts_contract_data_columns(
  self,
) {
  ContactsContract_DataColumns::from_jobject(self.0)
}

///|
pub extend ContactsContract_CommonDataKinds_Im with IsContactsContract_DataColumns::{
  as_contacts_contract_data_columns,
}

///|
pub impl IsContactsContract_DataColumnsWithJoins for ContactsContract_CommonDataKinds_Im with fn as_contacts_contract_data_columns_with_joins(
  self,
) {
  ContactsContract_DataColumnsWithJoins::from_jobject(self.0)
}

///|
pub extend ContactsContract_CommonDataKinds_Im with IsContactsContract_DataColumnsWithJoins::{
  as_contacts_contract_data_columns_with_joins,
}

///|
pub impl IsContactsContract_DataUsageStatColumns for ContactsContract_CommonDataKinds_Im with fn as_contacts_contract_data_usage_stat_columns(
  self,
) {
  ContactsContract_DataUsageStatColumns::from_jobject(self.0)
}

///|
pub extend ContactsContract_CommonDataKinds_Im with IsContactsContract_DataUsageStatColumns::{
  as_contacts_contract_data_usage_stat_columns,
}

///|
pub impl IsContactsContract_RawContactsColumns for ContactsContract_CommonDataKinds_Im with fn as_contacts_contract_raw_contacts_columns(
  self,
) {
  ContactsContract_RawContactsColumns::from_jobject(self.0)
}

///|
pub extend ContactsContract_CommonDataKinds_Im with IsContactsContract_RawContactsColumns::{
  as_contacts_contract_raw_contacts_columns,
}

///|
pub impl IsContactsContract_StatusColumns for ContactsContract_CommonDataKinds_Im with fn as_contacts_contract_status_columns(
  self,
) {
  ContactsContract_StatusColumns::from_jobject(self.0)
}

///|
pub extend ContactsContract_CommonDataKinds_Im with IsContactsContract_StatusColumns::{
  as_contacts_contract_status_columns,
}

///|
pub impl @JavaLang.IsObject for ContactsContract_CommonDataKinds_Im with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ContactsContract_CommonDataKinds_Im with @JavaLang.IsObject::{
  as_object,
}

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.CommonDataKinds.Im#CONTENT_ITEM_TYPE>
pub const ContactsContract_CommonDataKinds_Im_CONTENT_ITEM_TYPE : String = "vnd.android.cursor.item/im"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.CommonDataKinds.Im#CUSTOM_PROTOCOL>
pub const ContactsContract_CommonDataKinds_Im_CUSTOM_PROTOCOL : String = "data6"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.CommonDataKinds.Im#EXTRA_ADDRESS_BOOK_INDEX>
pub const ContactsContract_CommonDataKinds_Im_EXTRA_ADDRESS_BOOK_INDEX : String = "android.provider.extra.ADDRESS_BOOK_INDEX"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.CommonDataKinds.Im#EXTRA_ADDRESS_BOOK_INDEX_COUNTS>
pub const ContactsContract_CommonDataKinds_Im_EXTRA_ADDRESS_BOOK_INDEX_COUNTS : String = "android.provider.extra.ADDRESS_BOOK_INDEX_COUNTS"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.CommonDataKinds.Im#EXTRA_ADDRESS_BOOK_INDEX_TITLES>
pub const ContactsContract_CommonDataKinds_Im_EXTRA_ADDRESS_BOOK_INDEX_TITLES : String = "android.provider.extra.ADDRESS_BOOK_INDEX_TITLES"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.CommonDataKinds.Im#PROTOCOL>
pub const ContactsContract_CommonDataKinds_Im_PROTOCOL : String = "data5"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.CommonDataKinds.Im#PROTOCOL_AIM>
pub const ContactsContract_CommonDataKinds_Im_PROTOCOL_AIM : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.CommonDataKinds.Im#PROTOCOL_CUSTOM>
pub const ContactsContract_CommonDataKinds_Im_PROTOCOL_CUSTOM : Int32 = -1

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.CommonDataKinds.Im#PROTOCOL_GOOGLE_TALK>
pub const ContactsContract_CommonDataKinds_Im_PROTOCOL_GOOGLE_TALK : Int32 = 5

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.CommonDataKinds.Im#PROTOCOL_ICQ>
pub const ContactsContract_CommonDataKinds_Im_PROTOCOL_ICQ : Int32 = 6

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.CommonDataKinds.Im#PROTOCOL_JABBER>
pub const ContactsContract_CommonDataKinds_Im_PROTOCOL_JABBER : Int32 = 7

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.CommonDataKinds.Im#PROTOCOL_MSN>
pub const ContactsContract_CommonDataKinds_Im_PROTOCOL_MSN : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.CommonDataKinds.Im#PROTOCOL_NETMEETING>
pub const ContactsContract_CommonDataKinds_Im_PROTOCOL_NETMEETING : Int32 = 8

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.CommonDataKinds.Im#PROTOCOL_QQ>
pub const ContactsContract_CommonDataKinds_Im_PROTOCOL_QQ : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.CommonDataKinds.Im#PROTOCOL_SKYPE>
pub const ContactsContract_CommonDataKinds_Im_PROTOCOL_SKYPE : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.CommonDataKinds.Im#PROTOCOL_YAHOO>
pub const ContactsContract_CommonDataKinds_Im_PROTOCOL_YAHOO : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.CommonDataKinds.Im#TYPE_HOME>
pub const ContactsContract_CommonDataKinds_Im_TYPE_HOME : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.CommonDataKinds.Im#TYPE_OTHER>
pub const ContactsContract_CommonDataKinds_Im_TYPE_OTHER : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.CommonDataKinds.Im#TYPE_WORK>
pub const ContactsContract_CommonDataKinds_Im_TYPE_WORK : Int32 = 2

///|
let m_contacts_contract_common_data_kinds_im__get_protocol_label : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/ContactsContract$CommonDataKinds$Im", b"getProtocolLabel", b"(Landroid/content/res/Resources;ILjava/lang/CharSequence;)Ljava/lang/CharSequence;",
  true,
)

///|
/// Return a `CharSequence` that best describes the given protocol, possibly substituting the given `#CUSTOM_PROTOCOL` value for `#PROTOCOL_CUSTOM`.
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.CommonDataKinds.Im#getProtocolLabel(android.content.res.Resources,%20int,%20java.lang.CharSequence)>
pub fn[T0 : @AndroidContentRes.IsResources, T2 : @JavaLang.ToCharSequence] ContactsContract_CommonDataKinds_Im::get_protocol_label(
  res : T0,
  type_ : Int32,
  label : T2,
) -> @JavaLang.CharSequence? {
  let args = m_contacts_contract_common_data_kinds_im__get_protocol_label.borrow_args(
    3,
  )
  let held0 = res.as_resources().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, type_)
  let held2 = label.to_char_sequence()
  args.set_obj(2, held2)
  let value = m_contacts_contract_common_data_kinds_im__get_protocol_label.invoke_static_obj(
    args,
  )
  m_contacts_contract_common_data_kinds_im__get_protocol_label.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_contacts_contract_common_data_kinds_im__get_protocol_label_resource : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/ContactsContract$CommonDataKinds$Im", b"getProtocolLabelResource",
  b"(I)I", true,
)

///|
/// Return the string resource that best describes the given `#PROTOCOL`.
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.CommonDataKinds.Im#getProtocolLabelResource(int)>
pub fn ContactsContract_CommonDataKinds_Im::get_protocol_label_resource(
  type_ : Int32,
) -> Int32 {
  let args = m_contacts_contract_common_data_kinds_im__get_protocol_label_resource.borrow_args(
    1,
  )
  args.set_i32(0, type_)
  let value = m_contacts_contract_common_data_kinds_im__get_protocol_label_resource.invoke_static_i32(
    args,
  )
  m_contacts_contract_common_data_kinds_im__get_protocol_label_resource.release_args()
  value
}

///|
let m_contacts_contract_common_data_kinds_im__get_type_label : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/ContactsContract$CommonDataKinds$Im", b"getTypeLabel", b"(Landroid/content/res/Resources;ILjava/lang/CharSequence;)Ljava/lang/CharSequence;",
  true,
)

///|
/// Return a `CharSequence` that best describes the given type, possibly substituting the given `#LABEL` value for `#TYPE_CUSTOM`.
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.CommonDataKinds.Im#getTypeLabel(android.content.res.Resources,%20int,%20java.lang.CharSequence)>
pub fn[T0 : @AndroidContentRes.IsResources, T2 : @JavaLang.ToCharSequence] ContactsContract_CommonDataKinds_Im::get_type_label(
  res : T0,
  type_ : Int32,
  label : T2,
) -> @JavaLang.CharSequence? {
  let args = m_contacts_contract_common_data_kinds_im__get_type_label.borrow_args(
    3,
  )
  let held0 = res.as_resources().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, type_)
  let held2 = label.to_char_sequence()
  args.set_obj(2, held2)
  let value = m_contacts_contract_common_data_kinds_im__get_type_label.invoke_static_obj(
    args,
  )
  m_contacts_contract_common_data_kinds_im__get_type_label.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_contacts_contract_common_data_kinds_im__get_type_label_resource : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/ContactsContract$CommonDataKinds$Im", b"getTypeLabelResource",
  b"(I)I", true,
)

///|
/// Return the string resource that best describes the given `#TYPE`.
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.CommonDataKinds.Im#getTypeLabelResource(int)>
pub fn ContactsContract_CommonDataKinds_Im::get_type_label_resource(
  type_ : Int32,
) -> Int32 {
  let args = m_contacts_contract_common_data_kinds_im__get_type_label_resource.borrow_args(
    1,
  )
  args.set_i32(0, type_)
  let value = m_contacts_contract_common_data_kinds_im__get_type_label_resource.invoke_static_i32(
    args,
  )
  m_contacts_contract_common_data_kinds_im__get_type_label_resource.release_args()
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] ContactsContract_CommonDataKinds_Im::cast(
  obj : T,
) -> ContactsContract_CommonDataKinds_Im? {
  @JniRuntime.cast(obj.as_jobject())
}
