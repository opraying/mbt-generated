///|
/// This table stores all non-phone contact methods and a reference to the person that the contact method belongs to.
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.ContactMethods>
/// java: android.provider.Contacts$ContactMethods
pub struct Contacts_ContactMethods(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Contacts_ContactMethods with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Contacts_ContactMethods with fn from_jobject(
  obj,
) {
  Contacts_ContactMethods(obj)
}

///|
pub impl @JniRuntime.JavaObject for Contacts_ContactMethods with fn static_class_name() {
  Some(b"android/provider/Contacts$ContactMethods")
}

///|
pub impl Eq for Contacts_ContactMethods with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Contacts_ContactMethods with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Contacts_ContactMethods with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Contacts_ContactMethods with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Contacts_ContactMethods with Eq::{equal, not_equal}

///|
pub extend Contacts_ContactMethods with Hash::{hash_combine, hash}

///|
pub extend Contacts_ContactMethods with Show::{output, to_string}

///|
pub impl @debug.Debug for Contacts_ContactMethods with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Contacts_ContactMethods",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Contacts_ContactMethods with @debug.Debug::{to_repr}

///|
pub(open) trait IsContacts_ContactMethods {
  fn as_contacts_contact_methods(Self) -> Contacts_ContactMethods
}

///|
pub impl IsContacts_ContactMethods for Contacts_ContactMethods with fn as_contacts_contact_methods(
  self,
) {
  self
}

///|
pub extend Contacts_ContactMethods with IsContacts_ContactMethods::{
  as_contacts_contact_methods,
}

///|
pub impl IsBaseColumns for Contacts_ContactMethods with fn as_base_columns(self) {
  BaseColumns::from_jobject(self.0)
}

///|
pub extend Contacts_ContactMethods with IsBaseColumns::{as_base_columns}

///|
pub impl IsContacts_ContactMethodsColumns for Contacts_ContactMethods with fn as_contacts_contact_methods_columns(
  self,
) {
  Contacts_ContactMethodsColumns::from_jobject(self.0)
}

///|
pub extend Contacts_ContactMethods with IsContacts_ContactMethodsColumns::{
  as_contacts_contact_methods_columns,
}

///|
pub impl IsContacts_PeopleColumns for Contacts_ContactMethods with fn as_contacts_people_columns(
  self,
) {
  Contacts_PeopleColumns::from_jobject(self.0)
}

///|
pub extend Contacts_ContactMethods with IsContacts_PeopleColumns::{
  as_contacts_people_columns,
}

///|
pub impl @JavaLang.IsObject for Contacts_ContactMethods with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Contacts_ContactMethods with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.ContactMethods#CONTENT_EMAIL_ITEM_TYPE>
pub const Contacts_ContactMethods_CONTENT_EMAIL_ITEM_TYPE : String = "vnd.android.cursor.item/email"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.ContactMethods#CONTENT_EMAIL_TYPE>
pub const Contacts_ContactMethods_CONTENT_EMAIL_TYPE : String = "vnd.android.cursor.dir/email"

///|
let f_contacts_contact_methods__content_email_uri : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/provider/Contacts$ContactMethods", b"CONTENT_EMAIL_URI", b"Landroid/net/Uri;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.ContactMethods#CONTENT_EMAIL_URI>
pub fn Contacts_ContactMethods::get_content_email_uri() -> @AndroidNet.Uri? {
  match f_contacts_contact_methods__content_email_uri.get_static_obj() {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.ContactMethods#CONTENT_IM_ITEM_TYPE>
pub const Contacts_ContactMethods_CONTENT_IM_ITEM_TYPE : String = "vnd.android.cursor.item/jabber-im"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.ContactMethods#CONTENT_POSTAL_ITEM_TYPE>
pub const Contacts_ContactMethods_CONTENT_POSTAL_ITEM_TYPE : String = "vnd.android.cursor.item/postal-address"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.ContactMethods#CONTENT_POSTAL_TYPE>
pub const Contacts_ContactMethods_CONTENT_POSTAL_TYPE : String = "vnd.android.cursor.dir/postal-address"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.ContactMethods#CONTENT_TYPE>
pub const Contacts_ContactMethods_CONTENT_TYPE : String = "vnd.android.cursor.dir/contact-methods"

///|
let f_contacts_contact_methods__content_uri : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/provider/Contacts$ContactMethods", b"CONTENT_URI", b"Landroid/net/Uri;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.ContactMethods#CONTENT_URI>
pub fn Contacts_ContactMethods::get_content_uri() -> @AndroidNet.Uri? {
  match f_contacts_contact_methods__content_uri.get_static_obj() {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.ContactMethods#DEFAULT_SORT_ORDER>
pub const Contacts_ContactMethods_DEFAULT_SORT_ORDER : String = "name ASC"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.ContactMethods#PERSON_ID>
pub const Contacts_ContactMethods_PERSON_ID : String = "person"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.ContactMethods#POSTAL_LOCATION_LATITUDE>
pub const Contacts_ContactMethods_POSTAL_LOCATION_LATITUDE : String = "data"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.ContactMethods#POSTAL_LOCATION_LONGITUDE>
pub const Contacts_ContactMethods_POSTAL_LOCATION_LONGITUDE : String = "aux_data"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.ContactMethods#PROTOCOL_AIM>
pub const Contacts_ContactMethods_PROTOCOL_AIM : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.ContactMethods#PROTOCOL_GOOGLE_TALK>
pub const Contacts_ContactMethods_PROTOCOL_GOOGLE_TALK : Int32 = 5

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.ContactMethods#PROTOCOL_ICQ>
pub const Contacts_ContactMethods_PROTOCOL_ICQ : Int32 = 6

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.ContactMethods#PROTOCOL_JABBER>
pub const Contacts_ContactMethods_PROTOCOL_JABBER : Int32 = 7

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.ContactMethods#PROTOCOL_MSN>
pub const Contacts_ContactMethods_PROTOCOL_MSN : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.ContactMethods#PROTOCOL_QQ>
pub const Contacts_ContactMethods_PROTOCOL_QQ : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.ContactMethods#PROTOCOL_SKYPE>
pub const Contacts_ContactMethods_PROTOCOL_SKYPE : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.ContactMethods#PROTOCOL_YAHOO>
pub const Contacts_ContactMethods_PROTOCOL_YAHOO : Int32 = 2

///|
let m_contacts_contact_methods__add_postal_location : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/Contacts$ContactMethods", b"addPostalLocation", b"(Landroid/content/Context;JDD)V",
  false,
)

///|
/// Add a longitude and latitude location to a postal address.
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.ContactMethods#addPostalLocation(android.content.Context,%20long,%20double,%20double)>
pub fn[T : @AndroidContent.IsContext] Contacts_ContactMethods::add_postal_location(
  self : Contacts_ContactMethods,
  context : T,
  postal_id : Int64,
  latitude : Double,
  longitude : Double,
) -> Unit {
  let args = m_contacts_contact_methods__add_postal_location.borrow_args(4)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_i64(1, postal_id)
  args.set_f64(2, latitude)
  args.set_f64(3, longitude)
  m_contacts_contact_methods__add_postal_location.invoke_void(self.0, args)
  m_contacts_contact_methods__add_postal_location.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_contacts_contact_methods__decode_im_protocol : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/Contacts$ContactMethods", b"decodeImProtocol", b"(Ljava/lang/String;)Ljava/lang/Object;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.ContactMethods#decodeImProtocol(java.lang.String)>
pub fn Contacts_ContactMethods::decode_im_protocol(
  encoded_string : String,
) -> @JavaLang.Object? {
  let args = m_contacts_contact_methods__decode_im_protocol.borrow_args(1)
  args.set_string(0, encoded_string)
  let value = m_contacts_contact_methods__decode_im_protocol.invoke_static_obj(
    args,
  )
  args.drop_locals()
  m_contacts_contact_methods__decode_im_protocol.release_args()
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
let m_contacts_contact_methods__encode_custom_im_protocol : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/Contacts$ContactMethods", b"encodeCustomImProtocol", b"(Ljava/lang/String;)Ljava/lang/String;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.ContactMethods#encodeCustomImProtocol(java.lang.String)>
pub fn Contacts_ContactMethods::encode_custom_im_protocol(
  protocol_string : String,
) -> String? {
  let args = m_contacts_contact_methods__encode_custom_im_protocol.borrow_args(
    1,
  )
  args.set_string(0, protocol_string)
  let value = m_contacts_contact_methods__encode_custom_im_protocol.invoke_static_string(
    args,
  )
  args.drop_locals()
  m_contacts_contact_methods__encode_custom_im_protocol.release_args()
  value
}

///|
let m_contacts_contact_methods__encode_predefined_im_protocol : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/Contacts$ContactMethods", b"encodePredefinedImProtocol", b"(I)Ljava/lang/String;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.ContactMethods#encodePredefinedImProtocol(int)>
pub fn Contacts_ContactMethods::encode_predefined_im_protocol(
  protocol : Int32,
) -> String? {
  let value = m_contacts_contact_methods__encode_predefined_im_protocol.invoke_static_string_i32(
    protocol,
  )
  value
}

///|
let m_contacts_contact_methods__get_display_label : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/Contacts$ContactMethods", b"getDisplayLabel", b"(Landroid/content/Context;IILjava/lang/CharSequence;)Ljava/lang/CharSequence;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.ContactMethods#getDisplayLabel(android.content.Context,%20int,%20int,%20java.lang.CharSequence)>
pub fn[T0 : @AndroidContent.IsContext, T3 : @JavaLang.ToCharSequence] Contacts_ContactMethods::get_display_label(
  context : T0,
  kind : Int32,
  type_ : Int32,
  label : T3,
) -> @JavaLang.CharSequence? {
  let args = m_contacts_contact_methods__get_display_label.borrow_args(4)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, kind)
  args.set_i32(2, type_)
  let held3 = label.to_char_sequence()
  args.set_obj(3, held3)
  let value = m_contacts_contact_methods__get_display_label.invoke_static_obj(
    args,
  )
  m_contacts_contact_methods__get_display_label.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held3)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] Contacts_ContactMethods::cast(
  obj : T,
) -> Contacts_ContactMethods? {
  @JniRuntime.cast(obj.as_jobject())
}
