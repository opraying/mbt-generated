///|
/// This table stores phone numbers and a reference to the person that the contact method belongs to.
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.Phones>
/// java: android.provider.Contacts$Phones
pub struct Contacts_Phones(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Contacts_Phones with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Contacts_Phones with fn from_jobject(obj) {
  Contacts_Phones(obj)
}

///|
pub impl @JniRuntime.JavaObject for Contacts_Phones with fn static_class_name() {
  Some(b"android/provider/Contacts$Phones")
}

///|
pub impl Eq for Contacts_Phones with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Contacts_Phones with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Contacts_Phones with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Contacts_Phones with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Contacts_Phones with Eq::{equal, not_equal}

///|
pub extend Contacts_Phones with Hash::{hash_combine, hash}

///|
pub extend Contacts_Phones with Show::{output, to_string}

///|
pub impl @debug.Debug for Contacts_Phones with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Contacts_Phones",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Contacts_Phones with @debug.Debug::{to_repr}

///|
pub(open) trait IsContacts_Phones {
  fn as_contacts_phones(Self) -> Contacts_Phones
}

///|
pub impl IsContacts_Phones for Contacts_Phones with fn as_contacts_phones(self) {
  self
}

///|
pub extend Contacts_Phones with IsContacts_Phones::{as_contacts_phones}

///|
pub impl IsBaseColumns for Contacts_Phones with fn as_base_columns(self) {
  BaseColumns::from_jobject(self.0)
}

///|
pub extend Contacts_Phones with IsBaseColumns::{as_base_columns}

///|
pub impl IsContacts_PeopleColumns for Contacts_Phones with fn as_contacts_people_columns(
  self,
) {
  Contacts_PeopleColumns::from_jobject(self.0)
}

///|
pub extend Contacts_Phones with IsContacts_PeopleColumns::{
  as_contacts_people_columns,
}

///|
pub impl IsContacts_PhonesColumns for Contacts_Phones with fn as_contacts_phones_columns(
  self,
) {
  Contacts_PhonesColumns::from_jobject(self.0)
}

///|
pub extend Contacts_Phones with IsContacts_PhonesColumns::{
  as_contacts_phones_columns,
}

///|
pub impl @JavaLang.IsObject for Contacts_Phones with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Contacts_Phones with @JavaLang.IsObject::{as_object}

///|
let f_contacts_phones__content_filter_url : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/provider/Contacts$Phones", b"CONTENT_FILTER_URL", b"Landroid/net/Uri;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.Phones#CONTENT_FILTER_URL>
pub fn Contacts_Phones::get_content_filter_url() -> @AndroidNet.Uri? {
  match f_contacts_phones__content_filter_url.get_static_obj() {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.Phones#CONTENT_ITEM_TYPE>
pub const Contacts_Phones_CONTENT_ITEM_TYPE : String = "vnd.android.cursor.item/phone"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.Phones#CONTENT_TYPE>
pub const Contacts_Phones_CONTENT_TYPE : String = "vnd.android.cursor.dir/phone"

///|
let f_contacts_phones__content_uri : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/provider/Contacts$Phones", b"CONTENT_URI", b"Landroid/net/Uri;", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.Phones#CONTENT_URI>
pub fn Contacts_Phones::get_content_uri() -> @AndroidNet.Uri? {
  match f_contacts_phones__content_uri.get_static_obj() {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.Phones#DEFAULT_SORT_ORDER>
pub const Contacts_Phones_DEFAULT_SORT_ORDER : String = "name ASC"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.Phones#PERSON_ID>
pub const Contacts_Phones_PERSON_ID : String = "person"

///|
let m_contacts_phones__get_display_label : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/Contacts$Phones", b"getDisplayLabel", b"(Landroid/content/Context;ILjava/lang/CharSequence;)Ljava/lang/CharSequence;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.Phones#getDisplayLabel(android.content.Context,%20int,%20java.lang.CharSequence)>
pub fn[T0 : @AndroidContent.IsContext, T2 : @JavaLang.ToCharSequence] Contacts_Phones::get_display_label(
  context : T0,
  type_ : Int32,
  label : T2,
) -> @JavaLang.CharSequence? {
  let args = m_contacts_phones__get_display_label.borrow_args(3)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, type_)
  let held2 = label.to_char_sequence()
  args.set_obj(2, held2)
  let value = m_contacts_phones__get_display_label.invoke_static_obj(args)
  m_contacts_phones__get_display_label.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_contacts_phones__get_display_label_array_char_sequence : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/Contacts$Phones", b"getDisplayLabel", b"(Landroid/content/Context;ILjava/lang/CharSequence;[Ljava/lang/CharSequence;)Ljava/lang/CharSequence;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.Phones#getDisplayLabel(android.content.Context,%20int,%20java.lang.CharSequence,%20java.lang.CharSequence[])>
pub fn[T0 : @AndroidContent.IsContext, T2 : @JavaLang.ToCharSequence] Contacts_Phones::get_display_label_array_char_sequence(
  context : T0,
  type_ : Int32,
  label : T2,
  label_array : @JniRuntime.JObjectArray[@JavaLang.CharSequence],
) -> @JavaLang.CharSequence? {
  let args = m_contacts_phones__get_display_label_array_char_sequence.borrow_args(
    4,
  )
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, type_)
  let held2 = label.to_char_sequence()
  args.set_obj(2, held2)
  let held3 = label_array.as_jobject()
  args.set_obj(3, held3)
  let value = m_contacts_phones__get_display_label_array_char_sequence.invoke_static_obj(
    args,
  )
  m_contacts_phones__get_display_label_array_char_sequence.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] Contacts_Phones::cast(
  obj : T,
) -> Contacts_Phones? {
  @JniRuntime.cast(obj.as_jobject())
}
