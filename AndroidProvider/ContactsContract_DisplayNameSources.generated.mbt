/// Types of data used to produce the display name for a contact.
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.DisplayNameSources>
/// java: android.provider.ContactsContract$DisplayNameSources
pub struct ContactsContract_DisplayNameSources(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for ContactsContract_DisplayNameSources with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for ContactsContract_DisplayNameSources with from_jobject(obj) {
  ContactsContract_DisplayNameSources(obj)
}

pub impl @JniRuntime.JavaObject for ContactsContract_DisplayNameSources with static_class_name() {
  Some(b"android/provider/ContactsContract$DisplayNameSources")
}

pub impl Eq for ContactsContract_DisplayNameSources with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for ContactsContract_DisplayNameSources with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for ContactsContract_DisplayNameSources with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend ContactsContract_DisplayNameSources with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend ContactsContract_DisplayNameSources with Eq::{equal, not_equal}

pub extend ContactsContract_DisplayNameSources with Hash::{hash_combine, hash}

pub extend ContactsContract_DisplayNameSources with Show::{output, to_string}

pub impl @debug.Debug for ContactsContract_DisplayNameSources with to_repr(self) {
  @debug.Repr::opaque_("ContactsContract_DisplayNameSources", @debug.Repr::literal(self.0.to_string()))
}

pub extend ContactsContract_DisplayNameSources with @debug.Debug::{to_repr}

pub(open) trait IsContactsContract_DisplayNameSources {
  as_contacts_contract_display_name_sources(Self) -> ContactsContract_DisplayNameSources
}

pub impl IsContactsContract_DisplayNameSources for ContactsContract_DisplayNameSources with as_contacts_contract_display_name_sources(self) {
  self
}

pub extend ContactsContract_DisplayNameSources with IsContactsContract_DisplayNameSources::{as_contacts_contract_display_name_sources}

pub impl @JavaLang.IsObject for ContactsContract_DisplayNameSources with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend ContactsContract_DisplayNameSources with @JavaLang.IsObject::{as_object}

/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.DisplayNameSources#EMAIL>
pub const ContactsContract_DisplayNameSources_EMAIL : Int = 10

/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.DisplayNameSources#NICKNAME>
pub const ContactsContract_DisplayNameSources_NICKNAME : Int = 35

/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.DisplayNameSources#ORGANIZATION>
pub const ContactsContract_DisplayNameSources_ORGANIZATION : Int = 30

/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.DisplayNameSources#PHONE>
pub const ContactsContract_DisplayNameSources_PHONE : Int = 20

/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.DisplayNameSources#STRUCTURED_NAME>
pub const ContactsContract_DisplayNameSources_STRUCTURED_NAME : Int = 40

/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.DisplayNameSources#STRUCTURED_PHONETIC_NAME>
pub const ContactsContract_DisplayNameSources_STRUCTURED_PHONETIC_NAME : Int = 37

/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.DisplayNameSources#UNDEFINED>
pub const ContactsContract_DisplayNameSources_UNDEFINED : Int = 0

pub fn[T : @JniRuntime.JavaObject] ContactsContract_DisplayNameSources::cast(obj : T) -> ContactsContract_DisplayNameSources? {
  @JniRuntime.cast(obj.as_jobject())
}

