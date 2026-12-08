///|
/// A read-only sub-directory of a single contact aggregate that contains all aggregation suggestions (other contacts).
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.Contacts.AggregationSuggestions>
/// java: android.provider.ContactsContract$Contacts$AggregationSuggestions
pub struct ContactsContract_Contacts_AggregationSuggestions(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ContactsContract_Contacts_AggregationSuggestions with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ContactsContract_Contacts_AggregationSuggestions with fn from_jobject(
  obj,
) {
  ContactsContract_Contacts_AggregationSuggestions(obj)
}

///|
pub impl @JniRuntime.JavaObject for ContactsContract_Contacts_AggregationSuggestions with fn static_class_name() {
  Some(b"android/provider/ContactsContract$Contacts$AggregationSuggestions")
}

///|
pub impl Eq for ContactsContract_Contacts_AggregationSuggestions with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for ContactsContract_Contacts_AggregationSuggestions with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ContactsContract_Contacts_AggregationSuggestions with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ContactsContract_Contacts_AggregationSuggestions with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ContactsContract_Contacts_AggregationSuggestions with Eq::{
  equal,
  not_equal,
}

///|
pub extend ContactsContract_Contacts_AggregationSuggestions with Hash::{
  hash_combine,
  hash,
}

///|
pub extend ContactsContract_Contacts_AggregationSuggestions with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for ContactsContract_Contacts_AggregationSuggestions with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ContactsContract_Contacts_AggregationSuggestions",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ContactsContract_Contacts_AggregationSuggestions with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsContactsContract_Contacts_AggregationSuggestions {
  fn as_contacts_contract_contacts_aggregation_suggestions(Self) -> ContactsContract_Contacts_AggregationSuggestions
}

///|
pub impl IsContactsContract_Contacts_AggregationSuggestions for ContactsContract_Contacts_AggregationSuggestions with fn as_contacts_contract_contacts_aggregation_suggestions(
  self,
) {
  self
}

///|
pub extend ContactsContract_Contacts_AggregationSuggestions with IsContactsContract_Contacts_AggregationSuggestions::{
  as_contacts_contract_contacts_aggregation_suggestions,
}

///|
pub impl IsBaseColumns for ContactsContract_Contacts_AggregationSuggestions with fn as_base_columns(
  self,
) {
  BaseColumns::from_jobject(self.0)
}

///|
pub extend ContactsContract_Contacts_AggregationSuggestions with IsBaseColumns::{
  as_base_columns,
}

///|
pub impl IsContactsContract_ContactOptionsColumns for ContactsContract_Contacts_AggregationSuggestions with fn as_contacts_contract_contact_options_columns(
  self,
) {
  ContactsContract_ContactOptionsColumns::from_jobject(self.0)
}

///|
pub extend ContactsContract_Contacts_AggregationSuggestions with IsContactsContract_ContactOptionsColumns::{
  as_contacts_contract_contact_options_columns,
}

///|
pub impl IsContactsContract_ContactStatusColumns for ContactsContract_Contacts_AggregationSuggestions with fn as_contacts_contract_contact_status_columns(
  self,
) {
  ContactsContract_ContactStatusColumns::from_jobject(self.0)
}

///|
pub extend ContactsContract_Contacts_AggregationSuggestions with IsContactsContract_ContactStatusColumns::{
  as_contacts_contract_contact_status_columns,
}

///|
pub impl IsContactsContract_ContactsColumns for ContactsContract_Contacts_AggregationSuggestions with fn as_contacts_contract_contacts_columns(
  self,
) {
  ContactsContract_ContactsColumns::from_jobject(self.0)
}

///|
pub extend ContactsContract_Contacts_AggregationSuggestions with IsContactsContract_ContactsColumns::{
  as_contacts_contract_contacts_columns,
}

///|
pub impl @JavaLang.IsObject for ContactsContract_Contacts_AggregationSuggestions with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ContactsContract_Contacts_AggregationSuggestions with @JavaLang.IsObject::{
  as_object,
}

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.Contacts.AggregationSuggestions#CONTENT_DIRECTORY>
pub const ContactsContract_Contacts_AggregationSuggestions_CONTENT_DIRECTORY : String = "suggestions"

///|
pub fn[T : @JniRuntime.JavaObject] ContactsContract_Contacts_AggregationSuggestions::cast(
  obj : T,
) -> ContactsContract_Contacts_AggregationSuggestions? {
  @JniRuntime.cast(obj.as_jobject())
}
