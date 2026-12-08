///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.PhoneLookupColumns>
/// java: android.provider.ContactsContract$PhoneLookupColumns
pub struct ContactsContract_PhoneLookupColumns(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ContactsContract_PhoneLookupColumns with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ContactsContract_PhoneLookupColumns with fn from_jobject(
  obj,
) {
  ContactsContract_PhoneLookupColumns(obj)
}

///|
pub impl @JniRuntime.JavaObject for ContactsContract_PhoneLookupColumns with fn static_class_name() {
  Some(b"android/provider/ContactsContract$PhoneLookupColumns")
}

///|
pub impl Eq for ContactsContract_PhoneLookupColumns with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ContactsContract_PhoneLookupColumns with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ContactsContract_PhoneLookupColumns with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ContactsContract_PhoneLookupColumns with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ContactsContract_PhoneLookupColumns with Eq::{equal, not_equal}

///|
pub extend ContactsContract_PhoneLookupColumns with Hash::{hash_combine, hash}

///|
pub extend ContactsContract_PhoneLookupColumns with Show::{output, to_string}

///|
pub impl @debug.Debug for ContactsContract_PhoneLookupColumns with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ContactsContract_PhoneLookupColumns",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ContactsContract_PhoneLookupColumns with @debug.Debug::{to_repr}

///|
pub(open) trait IsContactsContract_PhoneLookupColumns {
  fn as_contacts_contract_phone_lookup_columns(Self) -> ContactsContract_PhoneLookupColumns
}

///|
pub impl IsContactsContract_PhoneLookupColumns for ContactsContract_PhoneLookupColumns with fn as_contacts_contract_phone_lookup_columns(
  self,
) {
  self
}

///|
pub extend ContactsContract_PhoneLookupColumns with IsContactsContract_PhoneLookupColumns::{
  as_contacts_contract_phone_lookup_columns,
}

///|
pub impl @JavaLang.IsObject for ContactsContract_PhoneLookupColumns with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ContactsContract_PhoneLookupColumns with @JavaLang.IsObject::{
  as_object,
}

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.PhoneLookupColumns#CONTACT_ID>
pub const ContactsContract_PhoneLookupColumns_CONTACT_ID : String = "contact_id"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.PhoneLookupColumns#DATA_ID>
pub const ContactsContract_PhoneLookupColumns_DATA_ID : String = "data_id"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.PhoneLookupColumns#LABEL>
pub const ContactsContract_PhoneLookupColumns_LABEL : String = "label"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.PhoneLookupColumns#NORMALIZED_NUMBER>
pub const ContactsContract_PhoneLookupColumns_NORMALIZED_NUMBER : String = "normalized_number"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.PhoneLookupColumns#NUMBER>
pub const ContactsContract_PhoneLookupColumns_NUMBER : String = "number"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.PhoneLookupColumns#TYPE>
pub const ContactsContract_PhoneLookupColumns_TYPE : String = "type"

///|
pub fn[T : @JniRuntime.JavaObject] ContactsContract_PhoneLookupColumns::cast(
  obj : T,
) -> ContactsContract_PhoneLookupColumns? {
  @JniRuntime.cast(obj.as_jobject())
}
