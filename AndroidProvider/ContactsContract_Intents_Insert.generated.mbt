///|
/// Convenience class that contains string constants used to create contact `android.content.Intent Intents`.
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.Intents.Insert>
/// java: android.provider.ContactsContract$Intents$Insert
pub struct ContactsContract_Intents_Insert(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ContactsContract_Intents_Insert with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ContactsContract_Intents_Insert with fn from_jobject(
  obj,
) {
  ContactsContract_Intents_Insert(obj)
}

///|
pub impl @JniRuntime.JavaObject for ContactsContract_Intents_Insert with fn static_class_name() {
  Some(b"android/provider/ContactsContract$Intents$Insert")
}

///|
pub impl Eq for ContactsContract_Intents_Insert with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ContactsContract_Intents_Insert with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ContactsContract_Intents_Insert with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ContactsContract_Intents_Insert with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ContactsContract_Intents_Insert with Eq::{equal, not_equal}

///|
pub extend ContactsContract_Intents_Insert with Hash::{hash_combine, hash}

///|
pub extend ContactsContract_Intents_Insert with Show::{output, to_string}

///|
pub impl @debug.Debug for ContactsContract_Intents_Insert with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ContactsContract_Intents_Insert",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ContactsContract_Intents_Insert with @debug.Debug::{to_repr}

///|
pub(open) trait IsContactsContract_Intents_Insert {
  fn as_contacts_contract_intents_insert(Self) -> ContactsContract_Intents_Insert
}

///|
pub impl IsContactsContract_Intents_Insert for ContactsContract_Intents_Insert with fn as_contacts_contract_intents_insert(
  self,
) {
  self
}

///|
pub extend ContactsContract_Intents_Insert with IsContactsContract_Intents_Insert::{
  as_contacts_contract_intents_insert,
}

///|
pub impl @JavaLang.IsObject for ContactsContract_Intents_Insert with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ContactsContract_Intents_Insert with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.Intents.Insert#ACTION>
pub const ContactsContract_Intents_Insert_ACTION : String = "android.intent.action.INSERT"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.Intents.Insert#COMPANY>
pub const ContactsContract_Intents_Insert_COMPANY : String = "company"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.Intents.Insert#DATA>
pub const ContactsContract_Intents_Insert_DATA : String = "data"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.Intents.Insert#EMAIL>
pub const ContactsContract_Intents_Insert_EMAIL : String = "email"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.Intents.Insert#EMAIL_ISPRIMARY>
pub const ContactsContract_Intents_Insert_EMAIL_ISPRIMARY : String = "email_isprimary"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.Intents.Insert#EMAIL_TYPE>
pub const ContactsContract_Intents_Insert_EMAIL_TYPE : String = "email_type"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.Intents.Insert#EXTRA_ACCOUNT>
pub const ContactsContract_Intents_Insert_EXTRA_ACCOUNT : String = "android.provider.extra.ACCOUNT"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.Intents.Insert#EXTRA_DATA_SET>
pub const ContactsContract_Intents_Insert_EXTRA_DATA_SET : String = "android.provider.extra.DATA_SET"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.Intents.Insert#FULL_MODE>
pub const ContactsContract_Intents_Insert_FULL_MODE : String = "full_mode"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.Intents.Insert#IM_HANDLE>
pub const ContactsContract_Intents_Insert_IM_HANDLE : String = "im_handle"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.Intents.Insert#IM_ISPRIMARY>
pub const ContactsContract_Intents_Insert_IM_ISPRIMARY : String = "im_isprimary"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.Intents.Insert#IM_PROTOCOL>
pub const ContactsContract_Intents_Insert_IM_PROTOCOL : String = "im_protocol"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.Intents.Insert#JOB_TITLE>
pub const ContactsContract_Intents_Insert_JOB_TITLE : String = "job_title"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.Intents.Insert#NAME>
pub const ContactsContract_Intents_Insert_NAME : String = "name"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.Intents.Insert#NOTES>
pub const ContactsContract_Intents_Insert_NOTES : String = "notes"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.Intents.Insert#PHONE>
pub const ContactsContract_Intents_Insert_PHONE : String = "phone"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.Intents.Insert#PHONETIC_NAME>
pub const ContactsContract_Intents_Insert_PHONETIC_NAME : String = "phonetic_name"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.Intents.Insert#PHONE_ISPRIMARY>
pub const ContactsContract_Intents_Insert_PHONE_ISPRIMARY : String = "phone_isprimary"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.Intents.Insert#PHONE_TYPE>
pub const ContactsContract_Intents_Insert_PHONE_TYPE : String = "phone_type"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.Intents.Insert#POSTAL>
pub const ContactsContract_Intents_Insert_POSTAL : String = "postal"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.Intents.Insert#POSTAL_ISPRIMARY>
pub const ContactsContract_Intents_Insert_POSTAL_ISPRIMARY : String = "postal_isprimary"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.Intents.Insert#POSTAL_TYPE>
pub const ContactsContract_Intents_Insert_POSTAL_TYPE : String = "postal_type"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.Intents.Insert#SECONDARY_EMAIL>
pub const ContactsContract_Intents_Insert_SECONDARY_EMAIL : String = "secondary_email"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.Intents.Insert#SECONDARY_EMAIL_TYPE>
pub const ContactsContract_Intents_Insert_SECONDARY_EMAIL_TYPE : String = "secondary_email_type"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.Intents.Insert#SECONDARY_PHONE>
pub const ContactsContract_Intents_Insert_SECONDARY_PHONE : String = "secondary_phone"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.Intents.Insert#SECONDARY_PHONE_TYPE>
pub const ContactsContract_Intents_Insert_SECONDARY_PHONE_TYPE : String = "secondary_phone_type"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.Intents.Insert#TERTIARY_EMAIL>
pub const ContactsContract_Intents_Insert_TERTIARY_EMAIL : String = "tertiary_email"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.Intents.Insert#TERTIARY_EMAIL_TYPE>
pub const ContactsContract_Intents_Insert_TERTIARY_EMAIL_TYPE : String = "tertiary_email_type"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.Intents.Insert#TERTIARY_PHONE>
pub const ContactsContract_Intents_Insert_TERTIARY_PHONE : String = "tertiary_phone"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.Intents.Insert#TERTIARY_PHONE_TYPE>
pub const ContactsContract_Intents_Insert_TERTIARY_PHONE_TYPE : String = "tertiary_phone_type"

///|
let m_contacts_contract_intents_insert__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/ContactsContract$Intents$Insert", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.Intents.Insert#Insert()>
pub fn ContactsContract_Intents_Insert::new() -> ContactsContract_Intents_Insert {
  let made = m_contacts_contract_intents_insert__new.invoke_new_0()
  match made {
    Some(obj) => ContactsContract_Intents_Insert::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ContactsContract_Intents_Insert::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ContactsContract_Intents_Insert::cast(
  obj : T,
) -> ContactsContract_Intents_Insert? {
  @JniRuntime.cast(obj.as_jobject())
}
