///|
/// A sub directory of a single person that contains all of their Phones.
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.Organizations>
/// java: android.provider.Contacts$Organizations
pub struct Contacts_Organizations(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Contacts_Organizations with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Contacts_Organizations with fn from_jobject(
  obj,
) {
  Contacts_Organizations(obj)
}

///|
pub impl @JniRuntime.JavaObject for Contacts_Organizations with fn static_class_name() {
  Some(b"android/provider/Contacts$Organizations")
}

///|
pub impl Eq for Contacts_Organizations with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Contacts_Organizations with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Contacts_Organizations with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Contacts_Organizations with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Contacts_Organizations with Eq::{equal, not_equal}

///|
pub extend Contacts_Organizations with Hash::{hash_combine, hash}

///|
pub extend Contacts_Organizations with Show::{output, to_string}

///|
pub impl @debug.Debug for Contacts_Organizations with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Contacts_Organizations",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Contacts_Organizations with @debug.Debug::{to_repr}

///|
pub(open) trait IsContacts_Organizations {
  fn as_contacts_organizations(Self) -> Contacts_Organizations
}

///|
pub impl IsContacts_Organizations for Contacts_Organizations with fn as_contacts_organizations(
  self,
) {
  self
}

///|
pub extend Contacts_Organizations with IsContacts_Organizations::{
  as_contacts_organizations,
}

///|
pub impl IsBaseColumns for Contacts_Organizations with fn as_base_columns(self) {
  BaseColumns::from_jobject(self.0)
}

///|
pub extend Contacts_Organizations with IsBaseColumns::{as_base_columns}

///|
pub impl IsContacts_OrganizationColumns for Contacts_Organizations with fn as_contacts_organization_columns(
  self,
) {
  Contacts_OrganizationColumns::from_jobject(self.0)
}

///|
pub extend Contacts_Organizations with IsContacts_OrganizationColumns::{
  as_contacts_organization_columns,
}

///|
pub impl @JavaLang.IsObject for Contacts_Organizations with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Contacts_Organizations with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.Organizations#CONTENT_DIRECTORY>
pub const Contacts_Organizations_CONTENT_DIRECTORY : String = "organizations"

///|
let f_contacts_organizations__content_uri : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/provider/Contacts$Organizations", b"CONTENT_URI", b"Landroid/net/Uri;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.Organizations#CONTENT_URI>
pub fn Contacts_Organizations::get_content_uri() -> @AndroidNet.Uri? {
  match f_contacts_organizations__content_uri.get_static_obj() {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.Organizations#DEFAULT_SORT_ORDER>
pub const Contacts_Organizations_DEFAULT_SORT_ORDER : String = "company, title, isprimary ASC"

///|
let m_contacts_organizations__get_display_label : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/Contacts$Organizations", b"getDisplayLabel", b"(Landroid/content/Context;ILjava/lang/CharSequence;)Ljava/lang/CharSequence;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.Organizations#getDisplayLabel(android.content.Context,%20int,%20java.lang.CharSequence)>
pub fn[T0 : @AndroidContent.IsContext, T2 : @JavaLang.ToCharSequence] Contacts_Organizations::get_display_label(
  context : T0,
  type_ : Int32,
  label : T2,
) -> @JavaLang.CharSequence? {
  let args = m_contacts_organizations__get_display_label.borrow_args(3)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, type_)
  let held2 = label.to_char_sequence()
  args.set_obj(2, held2)
  let value = m_contacts_organizations__get_display_label.invoke_static_obj(
    args,
  )
  m_contacts_organizations__get_display_label.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] Contacts_Organizations::cast(
  obj : T,
) -> Contacts_Organizations? {
  @JniRuntime.cast(obj.as_jobject())
}
