///|
/// Container for definitions of common data types stored in the `ContactsContract.Data` table.
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.CommonDataKinds>
/// java: android.provider.ContactsContract$CommonDataKinds
pub struct ContactsContract_CommonDataKinds(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ContactsContract_CommonDataKinds with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ContactsContract_CommonDataKinds with fn from_jobject(
  obj,
) {
  ContactsContract_CommonDataKinds(obj)
}

///|
pub impl @JniRuntime.JavaObject for ContactsContract_CommonDataKinds with fn static_class_name() {
  Some(b"android/provider/ContactsContract$CommonDataKinds")
}

///|
pub impl Eq for ContactsContract_CommonDataKinds with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ContactsContract_CommonDataKinds with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ContactsContract_CommonDataKinds with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ContactsContract_CommonDataKinds with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ContactsContract_CommonDataKinds with Eq::{equal, not_equal}

///|
pub extend ContactsContract_CommonDataKinds with Hash::{hash_combine, hash}

///|
pub extend ContactsContract_CommonDataKinds with Show::{output, to_string}

///|
pub impl @debug.Debug for ContactsContract_CommonDataKinds with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ContactsContract_CommonDataKinds",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ContactsContract_CommonDataKinds with @debug.Debug::{to_repr}

///|
pub(open) trait IsContactsContract_CommonDataKinds {
  fn as_contacts_contract_common_data_kinds(Self) -> ContactsContract_CommonDataKinds
}

///|
pub impl IsContactsContract_CommonDataKinds for ContactsContract_CommonDataKinds with fn as_contacts_contract_common_data_kinds(
  self,
) {
  self
}

///|
pub extend ContactsContract_CommonDataKinds with IsContactsContract_CommonDataKinds::{
  as_contacts_contract_common_data_kinds,
}

///|
pub impl @JavaLang.IsObject for ContactsContract_CommonDataKinds with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ContactsContract_CommonDataKinds with @JavaLang.IsObject::{as_object}

///|
pub fn[T : @JniRuntime.JavaObject] ContactsContract_CommonDataKinds::cast(
  obj : T,
) -> ContactsContract_CommonDataKinds? {
  @JniRuntime.cast(obj.as_jobject())
}
