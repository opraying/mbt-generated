///|
/// A status update is linked to a `ContactsContract.Data` row and captures the user's latest status update via the corresponding source, e.g.
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.StatusUpdates>
/// java: android.provider.ContactsContract$StatusUpdates
pub struct ContactsContract_StatusUpdates(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ContactsContract_StatusUpdates with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ContactsContract_StatusUpdates with fn from_jobject(
  obj,
) {
  ContactsContract_StatusUpdates(obj)
}

///|
pub impl @JniRuntime.JavaObject for ContactsContract_StatusUpdates with fn static_class_name() {
  Some(b"android/provider/ContactsContract$StatusUpdates")
}

///|
pub impl Eq for ContactsContract_StatusUpdates with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ContactsContract_StatusUpdates with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ContactsContract_StatusUpdates with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ContactsContract_StatusUpdates with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ContactsContract_StatusUpdates with Eq::{equal, not_equal}

///|
pub extend ContactsContract_StatusUpdates with Hash::{hash_combine, hash}

///|
pub extend ContactsContract_StatusUpdates with Show::{output, to_string}

///|
pub impl @debug.Debug for ContactsContract_StatusUpdates with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ContactsContract_StatusUpdates",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ContactsContract_StatusUpdates with @debug.Debug::{to_repr}

///|
pub(open) trait IsContactsContract_StatusUpdates {
  fn as_contacts_contract_status_updates(Self) -> ContactsContract_StatusUpdates
}

///|
pub impl IsContactsContract_StatusUpdates for ContactsContract_StatusUpdates with fn as_contacts_contract_status_updates(
  self,
) {
  self
}

///|
pub extend ContactsContract_StatusUpdates with IsContactsContract_StatusUpdates::{
  as_contacts_contract_status_updates,
}

///|
pub impl IsContactsContract_PresenceColumns for ContactsContract_StatusUpdates with fn as_contacts_contract_presence_columns(
  self,
) {
  ContactsContract_PresenceColumns::from_jobject(self.0)
}

///|
pub extend ContactsContract_StatusUpdates with IsContactsContract_PresenceColumns::{
  as_contacts_contract_presence_columns,
}

///|
pub impl IsContactsContract_StatusColumns for ContactsContract_StatusUpdates with fn as_contacts_contract_status_columns(
  self,
) {
  ContactsContract_StatusColumns::from_jobject(self.0)
}

///|
pub extend ContactsContract_StatusUpdates with IsContactsContract_StatusColumns::{
  as_contacts_contract_status_columns,
}

///|
pub impl @JavaLang.IsObject for ContactsContract_StatusUpdates with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ContactsContract_StatusUpdates with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.StatusUpdates#CONTENT_ITEM_TYPE>
pub const ContactsContract_StatusUpdates_CONTENT_ITEM_TYPE : String = "vnd.android.cursor.item/status-update"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.StatusUpdates#CONTENT_TYPE>
pub const ContactsContract_StatusUpdates_CONTENT_TYPE : String = "vnd.android.cursor.dir/status-update"

///|
let f_contacts_contract_status_updates__content_uri : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/provider/ContactsContract$StatusUpdates", b"CONTENT_URI", b"Landroid/net/Uri;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.StatusUpdates#CONTENT_URI>
pub fn ContactsContract_StatusUpdates::get_content_uri() -> @AndroidNet.Uri? {
  match f_contacts_contract_status_updates__content_uri.get_static_obj() {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
let f_contacts_contract_status_updates__profile_content_uri : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/provider/ContactsContract$StatusUpdates", b"PROFILE_CONTENT_URI", b"Landroid/net/Uri;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.StatusUpdates#PROFILE_CONTENT_URI>
pub fn ContactsContract_StatusUpdates::get_profile_content_uri() -> @AndroidNet.Uri? {
  match
    f_contacts_contract_status_updates__profile_content_uri.get_static_obj() {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
let m_contacts_contract_status_updates__get_presence_icon_resource_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/ContactsContract$StatusUpdates", b"getPresenceIconResourceId",
  b"(I)I", true,
)

///|
/// Gets the resource ID for the proper presence icon.
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.StatusUpdates#getPresenceIconResourceId(int)>
pub fn ContactsContract_StatusUpdates::get_presence_icon_resource_id(
  status : Int32,
) -> Int32 {
  let args = m_contacts_contract_status_updates__get_presence_icon_resource_id.borrow_args(
    1,
  )
  args.set_i32(0, status)
  let value = m_contacts_contract_status_updates__get_presence_icon_resource_id.invoke_static_i32(
    args,
  )
  m_contacts_contract_status_updates__get_presence_icon_resource_id.release_args()
  value
}

///|
let m_contacts_contract_status_updates__get_presence_precedence : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/ContactsContract$StatusUpdates", b"getPresencePrecedence", b"(I)I",
  true,
)

///|
/// Returns the precedence of the status code the higher number being the higher precedence.
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.StatusUpdates#getPresencePrecedence(int)>
pub fn ContactsContract_StatusUpdates::get_presence_precedence(
  status : Int32,
) -> Int32 {
  let args = m_contacts_contract_status_updates__get_presence_precedence.borrow_args(
    1,
  )
  args.set_i32(0, status)
  let value = m_contacts_contract_status_updates__get_presence_precedence.invoke_static_i32(
    args,
  )
  m_contacts_contract_status_updates__get_presence_precedence.release_args()
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] ContactsContract_StatusUpdates::cast(
  obj : T,
) -> ContactsContract_StatusUpdates? {
  @JniRuntime.cast(obj.as_jobject())
}
