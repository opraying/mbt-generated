///|
/// Contains helper classes used to create or manage `android.content.Intent Intents` that involve contacts.
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.Intents>
/// java: android.provider.Contacts$Intents
pub struct Contacts_Intents(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Contacts_Intents with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Contacts_Intents with fn from_jobject(obj) {
  Contacts_Intents(obj)
}

///|
pub impl @JniRuntime.JavaObject for Contacts_Intents with fn static_class_name() {
  Some(b"android/provider/Contacts$Intents")
}

///|
pub impl Eq for Contacts_Intents with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Contacts_Intents with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Contacts_Intents with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Contacts_Intents with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Contacts_Intents with Eq::{equal, not_equal}

///|
pub extend Contacts_Intents with Hash::{hash_combine, hash}

///|
pub extend Contacts_Intents with Show::{output, to_string}

///|
pub impl @debug.Debug for Contacts_Intents with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Contacts_Intents",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Contacts_Intents with @debug.Debug::{to_repr}

///|
pub(open) trait IsContacts_Intents {
  fn as_contacts_intents(Self) -> Contacts_Intents
}

///|
pub impl IsContacts_Intents for Contacts_Intents with fn as_contacts_intents(
  self,
) {
  self
}

///|
pub extend Contacts_Intents with IsContacts_Intents::{as_contacts_intents}

///|
pub impl @JavaLang.IsObject for Contacts_Intents with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Contacts_Intents with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.Intents#ATTACH_IMAGE>
pub const Contacts_Intents_ATTACH_IMAGE : String = "com.android.contacts.action.ATTACH_IMAGE"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.Intents#EXTRA_CREATE_DESCRIPTION>
pub const Contacts_Intents_EXTRA_CREATE_DESCRIPTION : String = "com.android.contacts.action.CREATE_DESCRIPTION"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.Intents#EXTRA_FORCE_CREATE>
pub const Contacts_Intents_EXTRA_FORCE_CREATE : String = "com.android.contacts.action.FORCE_CREATE"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.Intents#SEARCH_SUGGESTION_CLICKED>
pub const Contacts_Intents_SEARCH_SUGGESTION_CLICKED : String = "android.provider.Contacts.SEARCH_SUGGESTION_CLICKED"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.Intents#SEARCH_SUGGESTION_CREATE_CONTACT_CLICKED>
pub const Contacts_Intents_SEARCH_SUGGESTION_CREATE_CONTACT_CLICKED : String = "android.provider.Contacts.SEARCH_SUGGESTION_CREATE_CONTACT_CLICKED"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.Intents#SEARCH_SUGGESTION_DIAL_NUMBER_CLICKED>
pub const Contacts_Intents_SEARCH_SUGGESTION_DIAL_NUMBER_CLICKED : String = "android.provider.Contacts.SEARCH_SUGGESTION_DIAL_NUMBER_CLICKED"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.Intents#SHOW_OR_CREATE_CONTACT>
pub const Contacts_Intents_SHOW_OR_CREATE_CONTACT : String = "com.android.contacts.action.SHOW_OR_CREATE_CONTACT"

///|
let m_contacts_intents__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/Contacts$Intents", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.Intents#Intents()>
pub fn Contacts_Intents::new() -> Contacts_Intents {
  let made = m_contacts_intents__new.invoke_new_0()
  match made {
    Some(obj) => Contacts_Intents::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Contacts_Intents::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] Contacts_Intents::cast(
  obj : T,
) -> Contacts_Intents? {
  @JniRuntime.cast(obj.as_jobject())
}
