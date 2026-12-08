///|
/// The Contacts provider stores all information about contacts.
/// Docs: <https://developer.android.com/reference/android/provider/Contacts>
/// java: android.provider.Contacts
pub struct Contacts(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Contacts with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Contacts with fn from_jobject(obj) {
  Contacts(obj)
}

///|
pub impl @JniRuntime.JavaObject for Contacts with fn static_class_name() {
  Some(b"android/provider/Contacts")
}

///|
pub impl Eq for Contacts with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Contacts with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Contacts with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Contacts with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Contacts with Eq::{equal, not_equal}

///|
pub extend Contacts with Hash::{hash_combine, hash}

///|
pub extend Contacts with Show::{output, to_string}

///|
pub impl @debug.Debug for Contacts with fn to_repr(self) {
  @debug.Repr::opaque_("Contacts", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Contacts with @debug.Debug::{to_repr}

///|
pub(open) trait IsContacts {
  fn as_contacts(Self) -> Contacts
}

///|
pub impl IsContacts for Contacts with fn as_contacts(self) {
  self
}

///|
pub extend Contacts with IsContacts::{as_contacts}

///|
pub impl @JavaLang.IsObject for Contacts with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Contacts with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts#AUTHORITY>
pub const Contacts_AUTHORITY : String = "contacts"

///|
let f_contacts__content_uri : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/provider/Contacts", b"CONTENT_URI", b"Landroid/net/Uri;", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts#CONTENT_URI>
pub fn Contacts::get_content_uri() -> @AndroidNet.Uri? {
  match f_contacts__content_uri.get_static_obj() {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts#KIND_EMAIL>
pub const Contacts_KIND_EMAIL : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts#KIND_IM>
pub const Contacts_KIND_IM : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts#KIND_ORGANIZATION>
pub const Contacts_KIND_ORGANIZATION : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts#KIND_PHONE>
pub const Contacts_KIND_PHONE : Int32 = 5

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts#KIND_POSTAL>
pub const Contacts_KIND_POSTAL : Int32 = 2

///|
pub fn[T : @JniRuntime.JavaObject] Contacts::cast(obj : T) -> Contacts? {
  @JniRuntime.cast(obj.as_jobject())
}
