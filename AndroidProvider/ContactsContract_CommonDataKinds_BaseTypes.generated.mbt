///|
/// The base types that all "Typed" data kinds support.
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.CommonDataKinds.BaseTypes>
/// java: android.provider.ContactsContract$CommonDataKinds$BaseTypes
pub struct ContactsContract_CommonDataKinds_BaseTypes(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ContactsContract_CommonDataKinds_BaseTypes with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ContactsContract_CommonDataKinds_BaseTypes with fn from_jobject(
  obj,
) {
  ContactsContract_CommonDataKinds_BaseTypes(obj)
}

///|
pub impl @JniRuntime.JavaObject for ContactsContract_CommonDataKinds_BaseTypes with fn static_class_name() {
  Some(b"android/provider/ContactsContract$CommonDataKinds$BaseTypes")
}

///|
pub impl Eq for ContactsContract_CommonDataKinds_BaseTypes with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for ContactsContract_CommonDataKinds_BaseTypes with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ContactsContract_CommonDataKinds_BaseTypes with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ContactsContract_CommonDataKinds_BaseTypes with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ContactsContract_CommonDataKinds_BaseTypes with Eq::{
  equal,
  not_equal,
}

///|
pub extend ContactsContract_CommonDataKinds_BaseTypes with Hash::{
  hash_combine,
  hash,
}

///|
pub extend ContactsContract_CommonDataKinds_BaseTypes with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for ContactsContract_CommonDataKinds_BaseTypes with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ContactsContract_CommonDataKinds_BaseTypes",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ContactsContract_CommonDataKinds_BaseTypes with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsContactsContract_CommonDataKinds_BaseTypes {
  fn as_contacts_contract_common_data_kinds_base_types(Self) -> ContactsContract_CommonDataKinds_BaseTypes
}

///|
pub impl IsContactsContract_CommonDataKinds_BaseTypes for ContactsContract_CommonDataKinds_BaseTypes with fn as_contacts_contract_common_data_kinds_base_types(
  self,
) {
  self
}

///|
pub extend ContactsContract_CommonDataKinds_BaseTypes with IsContactsContract_CommonDataKinds_BaseTypes::{
  as_contacts_contract_common_data_kinds_base_types,
}

///|
pub impl @JavaLang.IsObject for ContactsContract_CommonDataKinds_BaseTypes with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ContactsContract_CommonDataKinds_BaseTypes with @JavaLang.IsObject::{
  as_object,
}

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.CommonDataKinds.BaseTypes#TYPE_CUSTOM>
pub const ContactsContract_CommonDataKinds_BaseTypes_TYPE_CUSTOM : Int32 = 0

///|
pub fn[T : @JniRuntime.JavaObject] ContactsContract_CommonDataKinds_BaseTypes::cast(
  obj : T,
) -> ContactsContract_CommonDataKinds_BaseTypes? {
  @JniRuntime.cast(obj.as_jobject())
}
