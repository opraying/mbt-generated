///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.Presence>
/// java: android.provider.ContactsContract$Presence
pub struct ContactsContract_Presence(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ContactsContract_Presence with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ContactsContract_Presence with fn from_jobject(
  obj,
) {
  ContactsContract_Presence(obj)
}

///|
pub impl @JniRuntime.JavaObject for ContactsContract_Presence with fn static_class_name() {
  Some(b"android/provider/ContactsContract$Presence")
}

///|
pub impl Eq for ContactsContract_Presence with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ContactsContract_Presence with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ContactsContract_Presence with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ContactsContract_Presence with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ContactsContract_Presence with Eq::{equal, not_equal}

///|
pub extend ContactsContract_Presence with Hash::{hash_combine, hash}

///|
pub extend ContactsContract_Presence with Show::{output, to_string}

///|
pub impl @debug.Debug for ContactsContract_Presence with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ContactsContract_Presence",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ContactsContract_Presence with @debug.Debug::{to_repr}

///|
pub(open) trait IsContactsContract_Presence {
  fn as_contacts_contract_presence(Self) -> ContactsContract_Presence
}

///|
pub impl IsContactsContract_Presence for ContactsContract_Presence with fn as_contacts_contract_presence(
  self,
) {
  self
}

///|
pub extend ContactsContract_Presence with IsContactsContract_Presence::{
  as_contacts_contract_presence,
}

///|
pub impl IsContactsContract_PresenceColumns for ContactsContract_Presence with fn as_contacts_contract_presence_columns(
  self,
) {
  ContactsContract_PresenceColumns::from_jobject(self.0)
}

///|
pub extend ContactsContract_Presence with IsContactsContract_PresenceColumns::{
  as_contacts_contract_presence_columns,
}

///|
pub impl IsContactsContract_StatusColumns for ContactsContract_Presence with fn as_contacts_contract_status_columns(
  self,
) {
  ContactsContract_StatusColumns::from_jobject(self.0)
}

///|
pub extend ContactsContract_Presence with IsContactsContract_StatusColumns::{
  as_contacts_contract_status_columns,
}

///|
pub impl IsContactsContract_StatusUpdates for ContactsContract_Presence with fn as_contacts_contract_status_updates(
  self,
) {
  ContactsContract_StatusUpdates::from_jobject(self.0)
}

///|
pub extend ContactsContract_Presence with IsContactsContract_StatusUpdates::{
  as_contacts_contract_status_updates,
}

///|
pub impl @JavaLang.IsObject for ContactsContract_Presence with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ContactsContract_Presence with @JavaLang.IsObject::{as_object}

///|
let m_contacts_contract_presence__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/ContactsContract$Presence", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.Presence#Presence()>
pub fn ContactsContract_Presence::new() -> ContactsContract_Presence {
  let made = m_contacts_contract_presence__new.invoke_new_0()
  match made {
    Some(obj) => ContactsContract_Presence::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ContactsContract_Presence::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ContactsContract_Presence::cast(
  obj : T,
) -> ContactsContract_Presence? {
  @JniRuntime.cast(obj.as_jobject())
}
