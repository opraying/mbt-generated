///|
/// API for inquiring about the general status of the provider.
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.ProviderStatus>
/// java: android.provider.ContactsContract$ProviderStatus
pub struct ContactsContract_ProviderStatus(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ContactsContract_ProviderStatus with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ContactsContract_ProviderStatus with fn from_jobject(
  obj,
) {
  ContactsContract_ProviderStatus(obj)
}

///|
pub impl @JniRuntime.JavaObject for ContactsContract_ProviderStatus with fn static_class_name() {
  Some(b"android/provider/ContactsContract$ProviderStatus")
}

///|
pub impl Eq for ContactsContract_ProviderStatus with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ContactsContract_ProviderStatus with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ContactsContract_ProviderStatus with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ContactsContract_ProviderStatus with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ContactsContract_ProviderStatus with Eq::{equal, not_equal}

///|
pub extend ContactsContract_ProviderStatus with Hash::{hash_combine, hash}

///|
pub extend ContactsContract_ProviderStatus with Show::{output, to_string}

///|
pub impl @debug.Debug for ContactsContract_ProviderStatus with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ContactsContract_ProviderStatus",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ContactsContract_ProviderStatus with @debug.Debug::{to_repr}

///|
pub(open) trait IsContactsContract_ProviderStatus {
  fn as_contacts_contract_provider_status(Self) -> ContactsContract_ProviderStatus
}

///|
pub impl IsContactsContract_ProviderStatus for ContactsContract_ProviderStatus with fn as_contacts_contract_provider_status(
  self,
) {
  self
}

///|
pub extend ContactsContract_ProviderStatus with IsContactsContract_ProviderStatus::{
  as_contacts_contract_provider_status,
}

///|
pub impl @JavaLang.IsObject for ContactsContract_ProviderStatus with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ContactsContract_ProviderStatus with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.ProviderStatus#CONTENT_TYPE>
pub const ContactsContract_ProviderStatus_CONTENT_TYPE : String = "vnd.android.cursor.dir/provider_status"

///|
let f_contacts_contract_provider_status__content_uri : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/provider/ContactsContract$ProviderStatus", b"CONTENT_URI", b"Landroid/net/Uri;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.ProviderStatus#CONTENT_URI>
pub fn ContactsContract_ProviderStatus::get_content_uri() -> @AndroidNet.Uri? {
  match f_contacts_contract_provider_status__content_uri.get_static_obj() {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.ProviderStatus#DATABASE_CREATION_TIMESTAMP>
pub const ContactsContract_ProviderStatus_DATABASE_CREATION_TIMESTAMP : String = "database_creation_timestamp"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.ProviderStatus#STATUS>
pub const ContactsContract_ProviderStatus_STATUS : String = "status"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.ProviderStatus#STATUS_BUSY>
pub const ContactsContract_ProviderStatus_STATUS_BUSY : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.ProviderStatus#STATUS_EMPTY>
pub const ContactsContract_ProviderStatus_STATUS_EMPTY : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.ProviderStatus#STATUS_NORMAL>
pub const ContactsContract_ProviderStatus_STATUS_NORMAL : Int32 = 0

///|
pub fn[T : @JniRuntime.JavaObject] ContactsContract_ProviderStatus::cast(
  obj : T,
) -> ContactsContract_ProviderStatus? {
  @JniRuntime.cast(obj.as_jobject())
}
