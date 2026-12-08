///|
/// Constants for various styles of combining given name, family name etc into a full name.
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.FullNameStyle>
/// java: android.provider.ContactsContract$FullNameStyle
pub struct ContactsContract_FullNameStyle(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ContactsContract_FullNameStyle with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ContactsContract_FullNameStyle with fn from_jobject(
  obj,
) {
  ContactsContract_FullNameStyle(obj)
}

///|
pub impl @JniRuntime.JavaObject for ContactsContract_FullNameStyle with fn static_class_name() {
  Some(b"android/provider/ContactsContract$FullNameStyle")
}

///|
pub impl Eq for ContactsContract_FullNameStyle with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ContactsContract_FullNameStyle with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ContactsContract_FullNameStyle with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ContactsContract_FullNameStyle with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ContactsContract_FullNameStyle with Eq::{equal, not_equal}

///|
pub extend ContactsContract_FullNameStyle with Hash::{hash_combine, hash}

///|
pub extend ContactsContract_FullNameStyle with Show::{output, to_string}

///|
pub impl @debug.Debug for ContactsContract_FullNameStyle with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ContactsContract_FullNameStyle",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ContactsContract_FullNameStyle with @debug.Debug::{to_repr}

///|
pub(open) trait IsContactsContract_FullNameStyle {
  fn as_contacts_contract_full_name_style(Self) -> ContactsContract_FullNameStyle
}

///|
pub impl IsContactsContract_FullNameStyle for ContactsContract_FullNameStyle with fn as_contacts_contract_full_name_style(
  self,
) {
  self
}

///|
pub extend ContactsContract_FullNameStyle with IsContactsContract_FullNameStyle::{
  as_contacts_contract_full_name_style,
}

///|
pub impl @JavaLang.IsObject for ContactsContract_FullNameStyle with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ContactsContract_FullNameStyle with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.FullNameStyle#CHINESE>
pub const ContactsContract_FullNameStyle_CHINESE : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.FullNameStyle#CJK>
pub const ContactsContract_FullNameStyle_CJK : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.FullNameStyle#JAPANESE>
pub const ContactsContract_FullNameStyle_JAPANESE : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.FullNameStyle#KOREAN>
pub const ContactsContract_FullNameStyle_KOREAN : Int32 = 5

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.FullNameStyle#UNDEFINED>
pub const ContactsContract_FullNameStyle_UNDEFINED : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.FullNameStyle#WESTERN>
pub const ContactsContract_FullNameStyle_WESTERN : Int32 = 1

///|
pub fn[T : @JniRuntime.JavaObject] ContactsContract_FullNameStyle::cast(
  obj : T,
) -> ContactsContract_FullNameStyle? {
  @JniRuntime.cast(obj.as_jobject())
}
