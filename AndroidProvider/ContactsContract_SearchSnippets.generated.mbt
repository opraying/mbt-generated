///|
/// Additional column returned by `ContactsContract.Contacts#CONTENT_FILTER_URI Contacts.CONTENT_FILTER_URI` explaining why the filter matched the contact.
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.SearchSnippets>
/// java: android.provider.ContactsContract$SearchSnippets
pub struct ContactsContract_SearchSnippets(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ContactsContract_SearchSnippets with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ContactsContract_SearchSnippets with fn from_jobject(
  obj,
) {
  ContactsContract_SearchSnippets(obj)
}

///|
pub impl @JniRuntime.JavaObject for ContactsContract_SearchSnippets with fn static_class_name() {
  Some(b"android/provider/ContactsContract$SearchSnippets")
}

///|
pub impl Eq for ContactsContract_SearchSnippets with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ContactsContract_SearchSnippets with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ContactsContract_SearchSnippets with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ContactsContract_SearchSnippets with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ContactsContract_SearchSnippets with Eq::{equal, not_equal}

///|
pub extend ContactsContract_SearchSnippets with Hash::{hash_combine, hash}

///|
pub extend ContactsContract_SearchSnippets with Show::{output, to_string}

///|
pub impl @debug.Debug for ContactsContract_SearchSnippets with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ContactsContract_SearchSnippets",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ContactsContract_SearchSnippets with @debug.Debug::{to_repr}

///|
pub(open) trait IsContactsContract_SearchSnippets {
  fn as_contacts_contract_search_snippets(Self) -> ContactsContract_SearchSnippets
}

///|
pub impl IsContactsContract_SearchSnippets for ContactsContract_SearchSnippets with fn as_contacts_contract_search_snippets(
  self,
) {
  self
}

///|
pub extend ContactsContract_SearchSnippets with IsContactsContract_SearchSnippets::{
  as_contacts_contract_search_snippets,
}

///|
pub impl @JavaLang.IsObject for ContactsContract_SearchSnippets with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ContactsContract_SearchSnippets with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.SearchSnippets#DEFERRED_SNIPPETING_KEY>
pub const ContactsContract_SearchSnippets_DEFERRED_SNIPPETING_KEY : String = "deferred_snippeting"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.SearchSnippets#SNIPPET>
pub const ContactsContract_SearchSnippets_SNIPPET : String = "snippet"

///|
let m_contacts_contract_search_snippets__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/ContactsContract$SearchSnippets", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.SearchSnippets#SearchSnippets()>
pub fn ContactsContract_SearchSnippets::new() -> ContactsContract_SearchSnippets {
  let made = m_contacts_contract_search_snippets__new.invoke_new_0()
  match made {
    Some(obj) => ContactsContract_SearchSnippets::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ContactsContract_SearchSnippets::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ContactsContract_SearchSnippets::cast(
  obj : T,
) -> ContactsContract_SearchSnippets? {
  @JniRuntime.cast(obj.as_jobject())
}
