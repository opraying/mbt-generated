///|
/// Contains helper classes used to create or manage `android.content.Intent Intents` that involve contacts.
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.Intents>
/// java: android.provider.ContactsContract$Intents
pub struct ContactsContract_Intents(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ContactsContract_Intents with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ContactsContract_Intents with fn from_jobject(
  obj,
) {
  ContactsContract_Intents(obj)
}

///|
pub impl @JniRuntime.JavaObject for ContactsContract_Intents with fn static_class_name() {
  Some(b"android/provider/ContactsContract$Intents")
}

///|
pub impl Eq for ContactsContract_Intents with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ContactsContract_Intents with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ContactsContract_Intents with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ContactsContract_Intents with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ContactsContract_Intents with Eq::{equal, not_equal}

///|
pub extend ContactsContract_Intents with Hash::{hash_combine, hash}

///|
pub extend ContactsContract_Intents with Show::{output, to_string}

///|
pub impl @debug.Debug for ContactsContract_Intents with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ContactsContract_Intents",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ContactsContract_Intents with @debug.Debug::{to_repr}

///|
pub(open) trait IsContactsContract_Intents {
  fn as_contacts_contract_intents(Self) -> ContactsContract_Intents
}

///|
pub impl IsContactsContract_Intents for ContactsContract_Intents with fn as_contacts_contract_intents(
  self,
) {
  self
}

///|
pub extend ContactsContract_Intents with IsContactsContract_Intents::{
  as_contacts_contract_intents,
}

///|
pub impl @JavaLang.IsObject for ContactsContract_Intents with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ContactsContract_Intents with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.Intents#ACTION_VOICE_SEND_MESSAGE_TO_CONTACTS>
pub const ContactsContract_Intents_ACTION_VOICE_SEND_MESSAGE_TO_CONTACTS : String = "android.provider.action.VOICE_SEND_MESSAGE_TO_CONTACTS"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.Intents#ATTACH_IMAGE>
pub const ContactsContract_Intents_ATTACH_IMAGE : String = "com.android.contacts.action.ATTACH_IMAGE"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.Intents#CONTACTS_DATABASE_CREATED>
pub const ContactsContract_Intents_CONTACTS_DATABASE_CREATED : String = "android.provider.Contacts.DATABASE_CREATED"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.Intents#EXTRA_CREATE_DESCRIPTION>
pub const ContactsContract_Intents_EXTRA_CREATE_DESCRIPTION : String = "com.android.contacts.action.CREATE_DESCRIPTION"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.Intents#EXTRA_FORCE_CREATE>
pub const ContactsContract_Intents_EXTRA_FORCE_CREATE : String = "com.android.contacts.action.FORCE_CREATE"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.Intents#EXTRA_RECIPIENT_CONTACT_CHAT_ID>
pub const ContactsContract_Intents_EXTRA_RECIPIENT_CONTACT_CHAT_ID : String = "android.provider.extra.RECIPIENT_CONTACT_CHAT_ID"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.Intents#EXTRA_RECIPIENT_CONTACT_NAME>
pub const ContactsContract_Intents_EXTRA_RECIPIENT_CONTACT_NAME : String = "android.provider.extra.RECIPIENT_CONTACT_NAME"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.Intents#EXTRA_RECIPIENT_CONTACT_URI>
pub const ContactsContract_Intents_EXTRA_RECIPIENT_CONTACT_URI : String = "android.provider.extra.RECIPIENT_CONTACT_URI"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.Intents#INVITE_CONTACT>
pub const ContactsContract_Intents_INVITE_CONTACT : String = "com.android.contacts.action.INVITE_CONTACT"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.Intents#METADATA_ACCOUNT_TYPE>
pub const ContactsContract_Intents_METADATA_ACCOUNT_TYPE : String = "android.provider.account_type"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.Intents#METADATA_MIMETYPE>
pub const ContactsContract_Intents_METADATA_MIMETYPE : String = "android.provider.mimetype"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.Intents#SEARCH_SUGGESTION_CLICKED>
pub const ContactsContract_Intents_SEARCH_SUGGESTION_CLICKED : String = "android.provider.Contacts.SEARCH_SUGGESTION_CLICKED"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.Intents#SEARCH_SUGGESTION_CREATE_CONTACT_CLICKED>
pub const ContactsContract_Intents_SEARCH_SUGGESTION_CREATE_CONTACT_CLICKED : String = "android.provider.Contacts.SEARCH_SUGGESTION_CREATE_CONTACT_CLICKED"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.Intents#SEARCH_SUGGESTION_DIAL_NUMBER_CLICKED>
pub const ContactsContract_Intents_SEARCH_SUGGESTION_DIAL_NUMBER_CLICKED : String = "android.provider.Contacts.SEARCH_SUGGESTION_DIAL_NUMBER_CLICKED"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.Intents#SHOW_OR_CREATE_CONTACT>
pub const ContactsContract_Intents_SHOW_OR_CREATE_CONTACT : String = "com.android.contacts.action.SHOW_OR_CREATE_CONTACT"

///|
let m_contacts_contract_intents__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/ContactsContract$Intents", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.Intents#Intents()>
pub fn ContactsContract_Intents::new() -> ContactsContract_Intents {
  let made = m_contacts_contract_intents__new.invoke_new_0()
  match made {
    Some(obj) => ContactsContract_Intents::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ContactsContract_Intents::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ContactsContract_Intents::cast(
  obj : T,
) -> ContactsContract_Intents? {
  @JniRuntime.cast(obj.as_jobject())
}
