///|
/// The IM presence columns with some contacts specific columns mixed in.
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.PresenceColumns>
/// java: android.provider.Contacts$PresenceColumns
pub struct Contacts_PresenceColumns(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Contacts_PresenceColumns with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Contacts_PresenceColumns with fn from_jobject(
  obj,
) {
  Contacts_PresenceColumns(obj)
}

///|
pub impl @JniRuntime.JavaObject for Contacts_PresenceColumns with fn static_class_name() {
  Some(b"android/provider/Contacts$PresenceColumns")
}

///|
pub impl Eq for Contacts_PresenceColumns with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Contacts_PresenceColumns with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Contacts_PresenceColumns with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Contacts_PresenceColumns with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Contacts_PresenceColumns with Eq::{equal, not_equal}

///|
pub extend Contacts_PresenceColumns with Hash::{hash_combine, hash}

///|
pub extend Contacts_PresenceColumns with Show::{output, to_string}

///|
pub impl @debug.Debug for Contacts_PresenceColumns with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Contacts_PresenceColumns",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Contacts_PresenceColumns with @debug.Debug::{to_repr}

///|
pub(open) trait IsContacts_PresenceColumns {
  fn as_contacts_presence_columns(Self) -> Contacts_PresenceColumns
}

///|
pub impl IsContacts_PresenceColumns for Contacts_PresenceColumns with fn as_contacts_presence_columns(
  self,
) {
  self
}

///|
pub extend Contacts_PresenceColumns with IsContacts_PresenceColumns::{
  as_contacts_presence_columns,
}

///|
pub impl @JavaLang.IsObject for Contacts_PresenceColumns with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Contacts_PresenceColumns with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.PresenceColumns#AVAILABLE>
pub const Contacts_PresenceColumns_AVAILABLE : Int32 = 5

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.PresenceColumns#AWAY>
pub const Contacts_PresenceColumns_AWAY : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.PresenceColumns#DO_NOT_DISTURB>
pub const Contacts_PresenceColumns_DO_NOT_DISTURB : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.PresenceColumns#IDLE>
pub const Contacts_PresenceColumns_IDLE : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.PresenceColumns#IM_ACCOUNT>
pub const Contacts_PresenceColumns_IM_ACCOUNT : String = "im_account"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.PresenceColumns#IM_HANDLE>
pub const Contacts_PresenceColumns_IM_HANDLE : String = "im_handle"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.PresenceColumns#IM_PROTOCOL>
pub const Contacts_PresenceColumns_IM_PROTOCOL : String = "im_protocol"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.PresenceColumns#INVISIBLE>
pub const Contacts_PresenceColumns_INVISIBLE : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.PresenceColumns#OFFLINE>
pub const Contacts_PresenceColumns_OFFLINE : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.PresenceColumns#PRESENCE_CUSTOM_STATUS>
pub const Contacts_PresenceColumns_PRESENCE_CUSTOM_STATUS : String = "status"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.PresenceColumns#PRESENCE_STATUS>
pub const Contacts_PresenceColumns_PRESENCE_STATUS : String = "mode"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.PresenceColumns#PRIORITY>
pub const Contacts_PresenceColumns_PRIORITY : String = "priority"

///|
pub fn[T : @JniRuntime.JavaObject] Contacts_PresenceColumns::cast(
  obj : T,
) -> Contacts_PresenceColumns? {
  @JniRuntime.cast(obj.as_jobject())
}
