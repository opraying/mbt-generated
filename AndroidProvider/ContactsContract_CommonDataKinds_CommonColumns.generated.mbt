///|
/// Columns common across the specific types.
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.CommonDataKinds.CommonColumns>
/// java: android.provider.ContactsContract$CommonDataKinds$CommonColumns
pub struct ContactsContract_CommonDataKinds_CommonColumns(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ContactsContract_CommonDataKinds_CommonColumns with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ContactsContract_CommonDataKinds_CommonColumns with fn from_jobject(
  obj,
) {
  ContactsContract_CommonDataKinds_CommonColumns(obj)
}

///|
pub impl @JniRuntime.JavaObject for ContactsContract_CommonDataKinds_CommonColumns with fn static_class_name() {
  Some(b"android/provider/ContactsContract$CommonDataKinds$CommonColumns")
}

///|
pub impl Eq for ContactsContract_CommonDataKinds_CommonColumns with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for ContactsContract_CommonDataKinds_CommonColumns with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ContactsContract_CommonDataKinds_CommonColumns with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ContactsContract_CommonDataKinds_CommonColumns with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ContactsContract_CommonDataKinds_CommonColumns with Eq::{
  equal,
  not_equal,
}

///|
pub extend ContactsContract_CommonDataKinds_CommonColumns with Hash::{
  hash_combine,
  hash,
}

///|
pub extend ContactsContract_CommonDataKinds_CommonColumns with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for ContactsContract_CommonDataKinds_CommonColumns with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ContactsContract_CommonDataKinds_CommonColumns",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ContactsContract_CommonDataKinds_CommonColumns with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsContactsContract_CommonDataKinds_CommonColumns {
  fn as_contacts_contract_common_data_kinds_common_columns(Self) -> ContactsContract_CommonDataKinds_CommonColumns
}

///|
pub impl IsContactsContract_CommonDataKinds_CommonColumns for ContactsContract_CommonDataKinds_CommonColumns with fn as_contacts_contract_common_data_kinds_common_columns(
  self,
) {
  self
}

///|
pub extend ContactsContract_CommonDataKinds_CommonColumns with IsContactsContract_CommonDataKinds_CommonColumns::{
  as_contacts_contract_common_data_kinds_common_columns,
}

///|
pub impl IsContactsContract_CommonDataKinds_BaseTypes for ContactsContract_CommonDataKinds_CommonColumns with fn as_contacts_contract_common_data_kinds_base_types(
  self,
) {
  ContactsContract_CommonDataKinds_BaseTypes::from_jobject(self.0)
}

///|
pub extend ContactsContract_CommonDataKinds_CommonColumns with IsContactsContract_CommonDataKinds_BaseTypes::{
  as_contacts_contract_common_data_kinds_base_types,
}

///|
pub impl @JavaLang.IsObject for ContactsContract_CommonDataKinds_CommonColumns with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ContactsContract_CommonDataKinds_CommonColumns with @JavaLang.IsObject::{
  as_object,
}

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.CommonDataKinds.CommonColumns#DATA>
pub const ContactsContract_CommonDataKinds_CommonColumns_DATA : String = "data1"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.CommonDataKinds.CommonColumns#LABEL>
pub const ContactsContract_CommonDataKinds_CommonColumns_LABEL : String = "data3"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.CommonDataKinds.CommonColumns#TYPE>
pub const ContactsContract_CommonDataKinds_CommonColumns_TYPE : String = "data2"

///|
pub fn[T : @JniRuntime.JavaObject] ContactsContract_CommonDataKinds_CommonColumns::cast(
  obj : T,
) -> ContactsContract_CommonDataKinds_CommonColumns? {
  @JniRuntime.cast(obj.as_jobject())
}
