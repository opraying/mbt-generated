///|
/// Constants for the contacts table, which contains a record per aggregate of raw contacts representing the same person.
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.Contacts>
/// java: android.provider.ContactsContract$Contacts
pub struct ContactsContract_Contacts(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ContactsContract_Contacts with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ContactsContract_Contacts with fn from_jobject(
  obj,
) {
  ContactsContract_Contacts(obj)
}

///|
pub impl @JniRuntime.JavaObject for ContactsContract_Contacts with fn static_class_name() {
  Some(b"android/provider/ContactsContract$Contacts")
}

///|
pub impl Eq for ContactsContract_Contacts with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ContactsContract_Contacts with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ContactsContract_Contacts with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ContactsContract_Contacts with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ContactsContract_Contacts with Eq::{equal, not_equal}

///|
pub extend ContactsContract_Contacts with Hash::{hash_combine, hash}

///|
pub extend ContactsContract_Contacts with Show::{output, to_string}

///|
pub impl @debug.Debug for ContactsContract_Contacts with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ContactsContract_Contacts",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ContactsContract_Contacts with @debug.Debug::{to_repr}

///|
pub(open) trait IsContactsContract_Contacts {
  fn as_contacts_contract_contacts(Self) -> ContactsContract_Contacts
}

///|
pub impl IsContactsContract_Contacts for ContactsContract_Contacts with fn as_contacts_contract_contacts(
  self,
) {
  self
}

///|
pub extend ContactsContract_Contacts with IsContactsContract_Contacts::{
  as_contacts_contract_contacts,
}

///|
pub impl IsBaseColumns for ContactsContract_Contacts with fn as_base_columns(
  self,
) {
  BaseColumns::from_jobject(self.0)
}

///|
pub extend ContactsContract_Contacts with IsBaseColumns::{as_base_columns}

///|
pub impl IsContactsContract_ContactNameColumns for ContactsContract_Contacts with fn as_contacts_contract_contact_name_columns(
  self,
) {
  ContactsContract_ContactNameColumns::from_jobject(self.0)
}

///|
pub extend ContactsContract_Contacts with IsContactsContract_ContactNameColumns::{
  as_contacts_contract_contact_name_columns,
}

///|
pub impl IsContactsContract_ContactOptionsColumns for ContactsContract_Contacts with fn as_contacts_contract_contact_options_columns(
  self,
) {
  ContactsContract_ContactOptionsColumns::from_jobject(self.0)
}

///|
pub extend ContactsContract_Contacts with IsContactsContract_ContactOptionsColumns::{
  as_contacts_contract_contact_options_columns,
}

///|
pub impl IsContactsContract_ContactStatusColumns for ContactsContract_Contacts with fn as_contacts_contract_contact_status_columns(
  self,
) {
  ContactsContract_ContactStatusColumns::from_jobject(self.0)
}

///|
pub extend ContactsContract_Contacts with IsContactsContract_ContactStatusColumns::{
  as_contacts_contract_contact_status_columns,
}

///|
pub impl IsContactsContract_ContactsColumns for ContactsContract_Contacts with fn as_contacts_contract_contacts_columns(
  self,
) {
  ContactsContract_ContactsColumns::from_jobject(self.0)
}

///|
pub extend ContactsContract_Contacts with IsContactsContract_ContactsColumns::{
  as_contacts_contract_contacts_columns,
}

///|
pub impl @JavaLang.IsObject for ContactsContract_Contacts with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ContactsContract_Contacts with @JavaLang.IsObject::{as_object}

///|
let f_contacts_contract_contacts__content_filter_uri : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/provider/ContactsContract$Contacts", b"CONTENT_FILTER_URI", b"Landroid/net/Uri;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.Contacts#CONTENT_FILTER_URI>
pub fn ContactsContract_Contacts::get_content_filter_uri() -> @AndroidNet.Uri? {
  match f_contacts_contract_contacts__content_filter_uri.get_static_obj() {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
let f_contacts_contract_contacts__content_frequent_uri : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/provider/ContactsContract$Contacts", b"CONTENT_FREQUENT_URI", b"Landroid/net/Uri;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.Contacts#CONTENT_FREQUENT_URI>
pub fn ContactsContract_Contacts::get_content_frequent_uri() -> @AndroidNet.Uri? {
  match f_contacts_contract_contacts__content_frequent_uri.get_static_obj() {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
let f_contacts_contract_contacts__content_group_uri : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/provider/ContactsContract$Contacts", b"CONTENT_GROUP_URI", b"Landroid/net/Uri;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.Contacts#CONTENT_GROUP_URI>
pub fn ContactsContract_Contacts::get_content_group_uri() -> @AndroidNet.Uri? {
  match f_contacts_contract_contacts__content_group_uri.get_static_obj() {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.Contacts#CONTENT_ITEM_TYPE>
pub const ContactsContract_Contacts_CONTENT_ITEM_TYPE : String = "vnd.android.cursor.item/contact"

///|
let f_contacts_contract_contacts__content_lookup_uri : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/provider/ContactsContract$Contacts", b"CONTENT_LOOKUP_URI", b"Landroid/net/Uri;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.Contacts#CONTENT_LOOKUP_URI>
pub fn ContactsContract_Contacts::get_content_lookup_uri() -> @AndroidNet.Uri? {
  match f_contacts_contract_contacts__content_lookup_uri.get_static_obj() {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
let f_contacts_contract_contacts__content_multi_vcard_uri : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/provider/ContactsContract$Contacts", b"CONTENT_MULTI_VCARD_URI", b"Landroid/net/Uri;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.Contacts#CONTENT_MULTI_VCARD_URI>
pub fn ContactsContract_Contacts::get_content_multi_vcard_uri() -> @AndroidNet.Uri? {
  match f_contacts_contract_contacts__content_multi_vcard_uri.get_static_obj() {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
let f_contacts_contract_contacts__content_strequent_filter_uri : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/provider/ContactsContract$Contacts", b"CONTENT_STREQUENT_FILTER_URI",
  b"Landroid/net/Uri;", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.Contacts#CONTENT_STREQUENT_FILTER_URI>
pub fn ContactsContract_Contacts::get_content_strequent_filter_uri() -> @AndroidNet.Uri? {
  match
    f_contacts_contract_contacts__content_strequent_filter_uri.get_static_obj() {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
let f_contacts_contract_contacts__content_strequent_uri : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/provider/ContactsContract$Contacts", b"CONTENT_STREQUENT_URI", b"Landroid/net/Uri;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.Contacts#CONTENT_STREQUENT_URI>
pub fn ContactsContract_Contacts::get_content_strequent_uri() -> @AndroidNet.Uri? {
  match f_contacts_contract_contacts__content_strequent_uri.get_static_obj() {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.Contacts#CONTENT_TYPE>
pub const ContactsContract_Contacts_CONTENT_TYPE : String = "vnd.android.cursor.dir/contact"

///|
let f_contacts_contract_contacts__content_uri : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/provider/ContactsContract$Contacts", b"CONTENT_URI", b"Landroid/net/Uri;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.Contacts#CONTENT_URI>
pub fn ContactsContract_Contacts::get_content_uri() -> @AndroidNet.Uri? {
  match f_contacts_contract_contacts__content_uri.get_static_obj() {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.Contacts#CONTENT_VCARD_TYPE>
pub const ContactsContract_Contacts_CONTENT_VCARD_TYPE : String = "text/x-vcard"

///|
let f_contacts_contract_contacts__content_vcard_uri : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/provider/ContactsContract$Contacts", b"CONTENT_VCARD_URI", b"Landroid/net/Uri;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.Contacts#CONTENT_VCARD_URI>
pub fn ContactsContract_Contacts::get_content_vcard_uri() -> @AndroidNet.Uri? {
  match f_contacts_contract_contacts__content_vcard_uri.get_static_obj() {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
let f_contacts_contract_contacts__enterprise_content_filter_uri : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/provider/ContactsContract$Contacts", b"ENTERPRISE_CONTENT_FILTER_URI",
  b"Landroid/net/Uri;", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.Contacts#ENTERPRISE_CONTENT_FILTER_URI>
pub fn ContactsContract_Contacts::get_enterprise_content_filter_uri() -> @AndroidNet.Uri? {
  match
    f_contacts_contract_contacts__enterprise_content_filter_uri.get_static_obj() {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
let f_contacts_contract_contacts__enterprise_content_uri : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/provider/ContactsContract$Contacts", b"ENTERPRISE_CONTENT_URI", b"Landroid/net/Uri;",
  true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.Contacts#ENTERPRISE_CONTENT_URI>
pub fn ContactsContract_Contacts::get_enterprise_content_uri() -> @AndroidNet.Uri raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_contacts_contract_contacts__enterprise_content_uri.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidNet.Uri::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidNet.Uri::from_jobject(obj)
  }
}

///|
pub fn ContactsContract_Contacts::enterprise_content_uri_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.Contacts#EXTRA_ADDRESS_BOOK_INDEX>
pub const ContactsContract_Contacts_EXTRA_ADDRESS_BOOK_INDEX : String = "android.provider.extra.ADDRESS_BOOK_INDEX"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.Contacts#EXTRA_ADDRESS_BOOK_INDEX_COUNTS>
pub const ContactsContract_Contacts_EXTRA_ADDRESS_BOOK_INDEX_COUNTS : String = "android.provider.extra.ADDRESS_BOOK_INDEX_COUNTS"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.Contacts#EXTRA_ADDRESS_BOOK_INDEX_TITLES>
pub const ContactsContract_Contacts_EXTRA_ADDRESS_BOOK_INDEX_TITLES : String = "android.provider.extra.ADDRESS_BOOK_INDEX_TITLES"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.Contacts#QUERY_PARAMETER_VCARD_NO_PHOTO>
pub const ContactsContract_Contacts_QUERY_PARAMETER_VCARD_NO_PHOTO : String = "no_photo"

///|
let m_contacts_contract_contacts__get_lookup_uri : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/ContactsContract$Contacts", b"getLookupUri", b"(Landroid/content/ContentResolver;Landroid/net/Uri;)Landroid/net/Uri;",
  true,
)

///|
/// Builds a `#CONTENT_LOOKUP_URI` style `Uri` describing the requested `Contacts` entry.
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.Contacts#getLookupUri(android.content.ContentResolver,%20android.net.Uri)>
pub fn[T0 : @AndroidContent.IsContentResolver, T1 : @AndroidNet.IsUri] ContactsContract_Contacts::get_lookup_uri(
  resolver : T0,
  contact_uri : T1,
) -> @AndroidNet.Uri? {
  let args = m_contacts_contract_contacts__get_lookup_uri.borrow_args(2)
  let held0 = resolver.as_content_resolver().as_jobject()
  args.set_obj(0, held0)
  let held1 = contact_uri.as_uri().as_jobject()
  args.set_obj(1, held1)
  let value = m_contacts_contract_contacts__get_lookup_uri.invoke_static_obj(
    args,
  )
  m_contacts_contract_contacts__get_lookup_uri.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
let m_contacts_contract_contacts__get_lookup_uri_long_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/ContactsContract$Contacts", b"getLookupUri", b"(JLjava/lang/String;)Landroid/net/Uri;",
  true,
)

///|
/// Build a `#CONTENT_LOOKUP_URI` lookup `Uri` using the given `ContactsContract.Contacts#_ID` and `#LOOKUP_KEY`.
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.Contacts#getLookupUri(long,%20java.lang.String)>
pub fn ContactsContract_Contacts::get_lookup_uri_long_string(
  contact_id : Int64,
  lookup_key : String,
) -> @AndroidNet.Uri? {
  let args = m_contacts_contract_contacts__get_lookup_uri_long_string.borrow_args(
    2,
  )
  args.set_i64(0, contact_id)
  args.set_string(1, lookup_key)
  let value = m_contacts_contract_contacts__get_lookup_uri_long_string.invoke_static_obj(
    args,
  )
  args.drop_locals()
  m_contacts_contract_contacts__get_lookup_uri_long_string.release_args()
  match value {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
let m_contacts_contract_contacts__is_enterprise_contact_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/ContactsContract$Contacts", b"isEnterpriseContactId", b"(J)Z",
  true,
)

///|
/// Return `true` if a contact ID is from the contacts provider on the managed profile.
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.Contacts#isEnterpriseContactId(long)>
pub fn ContactsContract_Contacts::is_enterprise_contact_id(
  contact_id : Int64,
) -> Bool {
  let args = m_contacts_contract_contacts__is_enterprise_contact_id.borrow_args(
    1,
  )
  args.set_i64(0, contact_id)
  let value = m_contacts_contract_contacts__is_enterprise_contact_id.invoke_static_bool(
    args,
  )
  m_contacts_contract_contacts__is_enterprise_contact_id.release_args()
  value
}

///|
let m_contacts_contract_contacts__lookup_contact : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/ContactsContract$Contacts", b"lookupContact", b"(Landroid/content/ContentResolver;Landroid/net/Uri;)Landroid/net/Uri;",
  true,
)

///|
/// Computes a content URI (see `#CONTENT_URI`) given a lookup URI.
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.Contacts#lookupContact(android.content.ContentResolver,%20android.net.Uri)>
pub fn[T0 : @AndroidContent.IsContentResolver, T1 : @AndroidNet.IsUri] ContactsContract_Contacts::lookup_contact(
  resolver : T0,
  lookup_uri : T1,
) -> @AndroidNet.Uri? {
  let args = m_contacts_contract_contacts__lookup_contact.borrow_args(2)
  let held0 = resolver.as_content_resolver().as_jobject()
  args.set_obj(0, held0)
  let held1 = lookup_uri.as_uri().as_jobject()
  args.set_obj(1, held1)
  let value = m_contacts_contract_contacts__lookup_contact.invoke_static_obj(
    args,
  )
  m_contacts_contract_contacts__lookup_contact.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
let m_contacts_contract_contacts__mark_as_contacted : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/ContactsContract$Contacts", b"markAsContacted", b"(Landroid/content/ContentResolver;J)V",
  true,
)

///|
/// Mark a contact as having been contacted.
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.Contacts#markAsContacted(android.content.ContentResolver,%20long)>
pub fn[T : @AndroidContent.IsContentResolver] ContactsContract_Contacts::mark_as_contacted(
  resolver : T,
  contact_id : Int64,
) -> Unit {
  let args = m_contacts_contract_contacts__mark_as_contacted.borrow_args(2)
  let held0 = resolver.as_content_resolver().as_jobject()
  args.set_obj(0, held0)
  args.set_i64(1, contact_id)
  m_contacts_contract_contacts__mark_as_contacted.invoke_static_void(args)
  m_contacts_contract_contacts__mark_as_contacted.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_contacts_contract_contacts__open_contact_photo_input_stream : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/ContactsContract$Contacts", b"openContactPhotoInputStream",
  b"(Landroid/content/ContentResolver;Landroid/net/Uri;)Ljava/io/InputStream;", true,
)

///|
/// Opens an InputStream for the contacts's thumbnail photo and returns the photo as a byte stream.
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.Contacts#openContactPhotoInputStream(android.content.ContentResolver,%20android.net.Uri)>
pub fn[T0 : @AndroidContent.IsContentResolver, T1 : @AndroidNet.IsUri] ContactsContract_Contacts::open_contact_photo_input_stream(
  cr : T0,
  contact_uri : T1,
) -> @JavaIo.InputStream? {
  let args = m_contacts_contract_contacts__open_contact_photo_input_stream.borrow_args(
    2,
  )
  let held0 = cr.as_content_resolver().as_jobject()
  args.set_obj(0, held0)
  let held1 = contact_uri.as_uri().as_jobject()
  args.set_obj(1, held1)
  let value = m_contacts_contract_contacts__open_contact_photo_input_stream.invoke_static_obj(
    args,
  )
  m_contacts_contract_contacts__open_contact_photo_input_stream.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(@JavaIo.InputStream::from_jobject(obj))
  }
}

///|
let m_contacts_contract_contacts__open_contact_photo_input_stream_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/ContactsContract$Contacts", b"openContactPhotoInputStream",
  b"(Landroid/content/ContentResolver;Landroid/net/Uri;Z)Ljava/io/InputStream;",
  true,
)

///|
/// Opens an InputStream for the contacts's photo and returns the photo as a byte stream.
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.Contacts#openContactPhotoInputStream(android.content.ContentResolver,%20android.net.Uri,%20boolean)>
pub fn[T0 : @AndroidContent.IsContentResolver, T1 : @AndroidNet.IsUri] ContactsContract_Contacts::open_contact_photo_input_stream_bool(
  cr : T0,
  contact_uri : T1,
  prefer_highres : Bool,
) -> @JavaIo.InputStream? {
  let args = m_contacts_contract_contacts__open_contact_photo_input_stream_bool.borrow_args(
    3,
  )
  let held0 = cr.as_content_resolver().as_jobject()
  args.set_obj(0, held0)
  let held1 = contact_uri.as_uri().as_jobject()
  args.set_obj(1, held1)
  args.set_bool(2, prefer_highres)
  let value = m_contacts_contract_contacts__open_contact_photo_input_stream_bool.invoke_static_obj(
    args,
  )
  m_contacts_contract_contacts__open_contact_photo_input_stream_bool.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(@JavaIo.InputStream::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ContactsContract_Contacts::cast(
  obj : T,
) -> ContactsContract_Contacts? {
  @JniRuntime.cast(obj.as_jobject())
}
