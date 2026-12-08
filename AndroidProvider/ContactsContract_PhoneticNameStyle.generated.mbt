///|
/// Constants for various styles of capturing the pronunciation of a person's name.
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.PhoneticNameStyle>
/// java: android.provider.ContactsContract$PhoneticNameStyle
pub struct ContactsContract_PhoneticNameStyle(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ContactsContract_PhoneticNameStyle with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ContactsContract_PhoneticNameStyle with fn from_jobject(
  obj,
) {
  ContactsContract_PhoneticNameStyle(obj)
}

///|
pub impl @JniRuntime.JavaObject for ContactsContract_PhoneticNameStyle with fn static_class_name() {
  Some(b"android/provider/ContactsContract$PhoneticNameStyle")
}

///|
pub impl Eq for ContactsContract_PhoneticNameStyle with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ContactsContract_PhoneticNameStyle with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ContactsContract_PhoneticNameStyle with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ContactsContract_PhoneticNameStyle with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ContactsContract_PhoneticNameStyle with Eq::{equal, not_equal}

///|
pub extend ContactsContract_PhoneticNameStyle with Hash::{hash_combine, hash}

///|
pub extend ContactsContract_PhoneticNameStyle with Show::{output, to_string}

///|
pub impl @debug.Debug for ContactsContract_PhoneticNameStyle with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ContactsContract_PhoneticNameStyle",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ContactsContract_PhoneticNameStyle with @debug.Debug::{to_repr}

///|
pub(open) trait IsContactsContract_PhoneticNameStyle {
  fn as_contacts_contract_phonetic_name_style(Self) -> ContactsContract_PhoneticNameStyle
}

///|
pub impl IsContactsContract_PhoneticNameStyle for ContactsContract_PhoneticNameStyle with fn as_contacts_contract_phonetic_name_style(
  self,
) {
  self
}

///|
pub extend ContactsContract_PhoneticNameStyle with IsContactsContract_PhoneticNameStyle::{
  as_contacts_contract_phonetic_name_style,
}

///|
pub impl @JavaLang.IsObject for ContactsContract_PhoneticNameStyle with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ContactsContract_PhoneticNameStyle with @JavaLang.IsObject::{
  as_object,
}

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.PhoneticNameStyle#JAPANESE>
pub const ContactsContract_PhoneticNameStyle_JAPANESE : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.PhoneticNameStyle#KOREAN>
pub const ContactsContract_PhoneticNameStyle_KOREAN : Int32 = 5

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.PhoneticNameStyle#PINYIN>
pub const ContactsContract_PhoneticNameStyle_PINYIN : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.PhoneticNameStyle#UNDEFINED>
pub const ContactsContract_PhoneticNameStyle_UNDEFINED : Int32 = 0

///|
pub fn[T : @JniRuntime.JavaObject] ContactsContract_PhoneticNameStyle::cast(
  obj : T,
) -> ContactsContract_PhoneticNameStyle? {
  @JniRuntime.cast(obj.as_jobject())
}
