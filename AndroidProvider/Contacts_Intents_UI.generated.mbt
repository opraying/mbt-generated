///|
/// Intents related to the Contacts app UI.
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.Intents.UI>
/// java: android.provider.Contacts$Intents$UI
pub struct Contacts_Intents_UI(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Contacts_Intents_UI with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Contacts_Intents_UI with fn from_jobject(
  obj,
) {
  Contacts_Intents_UI(obj)
}

///|
pub impl @JniRuntime.JavaObject for Contacts_Intents_UI with fn static_class_name() {
  Some(b"android/provider/Contacts$Intents$UI")
}

///|
pub impl Eq for Contacts_Intents_UI with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Contacts_Intents_UI with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Contacts_Intents_UI with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Contacts_Intents_UI with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Contacts_Intents_UI with Eq::{equal, not_equal}

///|
pub extend Contacts_Intents_UI with Hash::{hash_combine, hash}

///|
pub extend Contacts_Intents_UI with Show::{output, to_string}

///|
pub impl @debug.Debug for Contacts_Intents_UI with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Contacts_Intents_UI",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Contacts_Intents_UI with @debug.Debug::{to_repr}

///|
pub(open) trait IsContacts_Intents_UI {
  fn as_contacts_intents_ui(Self) -> Contacts_Intents_UI
}

///|
pub impl IsContacts_Intents_UI for Contacts_Intents_UI with fn as_contacts_intents_ui(
  self,
) {
  self
}

///|
pub extend Contacts_Intents_UI with IsContacts_Intents_UI::{
  as_contacts_intents_ui,
}

///|
pub impl @JavaLang.IsObject for Contacts_Intents_UI with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Contacts_Intents_UI with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.Intents.UI#FILTER_CONTACTS_ACTION>
pub const Contacts_Intents_UI_FILTER_CONTACTS_ACTION : String = "com.android.contacts.action.FILTER_CONTACTS"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.Intents.UI#FILTER_TEXT_EXTRA_KEY>
pub const Contacts_Intents_UI_FILTER_TEXT_EXTRA_KEY : String = "com.android.contacts.extra.FILTER_TEXT"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.Intents.UI#GROUP_NAME_EXTRA_KEY>
pub const Contacts_Intents_UI_GROUP_NAME_EXTRA_KEY : String = "com.android.contacts.extra.GROUP"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.Intents.UI#LIST_ALL_CONTACTS_ACTION>
pub const Contacts_Intents_UI_LIST_ALL_CONTACTS_ACTION : String = "com.android.contacts.action.LIST_ALL_CONTACTS"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.Intents.UI#LIST_CONTACTS_WITH_PHONES_ACTION>
pub const Contacts_Intents_UI_LIST_CONTACTS_WITH_PHONES_ACTION : String = "com.android.contacts.action.LIST_CONTACTS_WITH_PHONES"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.Intents.UI#LIST_DEFAULT>
pub const Contacts_Intents_UI_LIST_DEFAULT : String = "com.android.contacts.action.LIST_DEFAULT"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.Intents.UI#LIST_FREQUENT_ACTION>
pub const Contacts_Intents_UI_LIST_FREQUENT_ACTION : String = "com.android.contacts.action.LIST_FREQUENT"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.Intents.UI#LIST_GROUP_ACTION>
pub const Contacts_Intents_UI_LIST_GROUP_ACTION : String = "com.android.contacts.action.LIST_GROUP"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.Intents.UI#LIST_STARRED_ACTION>
pub const Contacts_Intents_UI_LIST_STARRED_ACTION : String = "com.android.contacts.action.LIST_STARRED"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.Intents.UI#LIST_STREQUENT_ACTION>
pub const Contacts_Intents_UI_LIST_STREQUENT_ACTION : String = "com.android.contacts.action.LIST_STREQUENT"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.Intents.UI#TITLE_EXTRA_KEY>
pub const Contacts_Intents_UI_TITLE_EXTRA_KEY : String = "com.android.contacts.extra.TITLE_EXTRA"

///|
let m_contacts_intents_ui__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/Contacts$Intents$UI", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.Intents.UI#UI()>
pub fn Contacts_Intents_UI::new() -> Contacts_Intents_UI {
  let made = m_contacts_intents_ui__new.invoke_new_0()
  match made {
    Some(obj) => Contacts_Intents_UI::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Contacts_Intents_UI::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] Contacts_Intents_UI::cast(
  obj : T,
) -> Contacts_Intents_UI? {
  @JniRuntime.cast(obj.as_jobject())
}
