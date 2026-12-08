///|
/// The contract between the contacts provider and applications.
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract>
/// java: android.provider.ContactsContract
pub struct ContactsContract(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ContactsContract with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ContactsContract with fn from_jobject(obj) {
  ContactsContract(obj)
}

///|
pub impl @JniRuntime.JavaObject for ContactsContract with fn static_class_name() {
  Some(b"android/provider/ContactsContract")
}

///|
pub impl Eq for ContactsContract with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ContactsContract with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ContactsContract with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ContactsContract with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ContactsContract with Eq::{equal, not_equal}

///|
pub extend ContactsContract with Hash::{hash_combine, hash}

///|
pub extend ContactsContract with Show::{output, to_string}

///|
pub impl @debug.Debug for ContactsContract with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ContactsContract",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ContactsContract with @debug.Debug::{to_repr}

///|
pub(open) trait IsContactsContract {
  fn as_contacts_contract(Self) -> ContactsContract
}

///|
pub impl IsContactsContract for ContactsContract with fn as_contacts_contract(
  self,
) {
  self
}

///|
pub extend ContactsContract with IsContactsContract::{as_contacts_contract}

///|
pub impl @JavaLang.IsObject for ContactsContract with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ContactsContract with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract#AUTHORITY>
pub const ContactsContract_AUTHORITY : String = "com.android.contacts"

///|
let f_contacts_contract__authority_uri : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/provider/ContactsContract", b"AUTHORITY_URI", b"Landroid/net/Uri;", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract#AUTHORITY_URI>
pub fn ContactsContract::get_authority_uri() -> @AndroidNet.Uri? {
  match f_contacts_contract__authority_uri.get_static_obj() {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract#CALLER_IS_SYNCADAPTER>
pub const ContactsContract_CALLER_IS_SYNCADAPTER : String = "caller_is_syncadapter"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract#DEFERRED_SNIPPETING>
pub const ContactsContract_DEFERRED_SNIPPETING : String = "deferred_snippeting"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract#DEFERRED_SNIPPETING_QUERY>
pub const ContactsContract_DEFERRED_SNIPPETING_QUERY : String = "deferred_snippeting_query"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract#DIRECTORY_PARAM_KEY>
pub const ContactsContract_DIRECTORY_PARAM_KEY : String = "directory"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract#LIMIT_PARAM_KEY>
pub const ContactsContract_LIMIT_PARAM_KEY : String = "limit"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract#PRIMARY_ACCOUNT_NAME>
pub const ContactsContract_PRIMARY_ACCOUNT_NAME : String = "name_for_primary_account"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract#PRIMARY_ACCOUNT_TYPE>
pub const ContactsContract_PRIMARY_ACCOUNT_TYPE : String = "type_for_primary_account"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract#REMOVE_DUPLICATE_ENTRIES>
pub const ContactsContract_REMOVE_DUPLICATE_ENTRIES : String = "remove_duplicate_entries"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract#STREQUENT_PHONE_ONLY>
pub const ContactsContract_STREQUENT_PHONE_ONLY : String = "strequent_phone_only"

///|
let m_contacts_contract__is_profile_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/ContactsContract", b"isProfileId", b"(J)Z", true,
)

///|
/// This method can be used to identify whether the given ID is associated with profile data.
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract#isProfileId(long)>
pub fn ContactsContract::is_profile_id(id : Int64) -> Bool {
  let args = m_contacts_contract__is_profile_id.borrow_args(1)
  args.set_i64(0, id)
  let value = m_contacts_contract__is_profile_id.invoke_static_bool(args)
  m_contacts_contract__is_profile_id.release_args()
  value
}

///|
let m_contacts_contract__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/ContactsContract", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract#ContactsContract()>
pub fn ContactsContract::new() -> ContactsContract {
  let made = m_contacts_contract__new.invoke_new_0()
  match made {
    Some(obj) => ContactsContract::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ContactsContract::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ContactsContract::cast(
  obj : T,
) -> ContactsContract? {
  @JniRuntime.cast(obj.as_jobject())
}
