///|
/// API allowing applications to send usage information for each `Data` row to the Contacts Provider.
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.DataUsageFeedback>
/// java: android.provider.ContactsContract$DataUsageFeedback
pub struct ContactsContract_DataUsageFeedback(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ContactsContract_DataUsageFeedback with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ContactsContract_DataUsageFeedback with fn from_jobject(
  obj,
) {
  ContactsContract_DataUsageFeedback(obj)
}

///|
pub impl @JniRuntime.JavaObject for ContactsContract_DataUsageFeedback with fn static_class_name() {
  Some(b"android/provider/ContactsContract$DataUsageFeedback")
}

///|
pub impl Eq for ContactsContract_DataUsageFeedback with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ContactsContract_DataUsageFeedback with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ContactsContract_DataUsageFeedback with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ContactsContract_DataUsageFeedback with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ContactsContract_DataUsageFeedback with Eq::{equal, not_equal}

///|
pub extend ContactsContract_DataUsageFeedback with Hash::{hash_combine, hash}

///|
pub extend ContactsContract_DataUsageFeedback with Show::{output, to_string}

///|
pub impl @debug.Debug for ContactsContract_DataUsageFeedback with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ContactsContract_DataUsageFeedback",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ContactsContract_DataUsageFeedback with @debug.Debug::{to_repr}

///|
pub(open) trait IsContactsContract_DataUsageFeedback {
  fn as_contacts_contract_data_usage_feedback(Self) -> ContactsContract_DataUsageFeedback
}

///|
pub impl IsContactsContract_DataUsageFeedback for ContactsContract_DataUsageFeedback with fn as_contacts_contract_data_usage_feedback(
  self,
) {
  self
}

///|
pub extend ContactsContract_DataUsageFeedback with IsContactsContract_DataUsageFeedback::{
  as_contacts_contract_data_usage_feedback,
}

///|
pub impl @JavaLang.IsObject for ContactsContract_DataUsageFeedback with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ContactsContract_DataUsageFeedback with @JavaLang.IsObject::{
  as_object,
}

///|
let f_contacts_contract_data_usage_feedback__delete_usage_uri : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/provider/ContactsContract$DataUsageFeedback", b"DELETE_USAGE_URI", b"Landroid/net/Uri;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.DataUsageFeedback#DELETE_USAGE_URI>
pub fn ContactsContract_DataUsageFeedback::get_delete_usage_uri() -> @AndroidNet.Uri? {
  match
    f_contacts_contract_data_usage_feedback__delete_usage_uri.get_static_obj() {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
let f_contacts_contract_data_usage_feedback__feedback_uri : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/provider/ContactsContract$DataUsageFeedback", b"FEEDBACK_URI", b"Landroid/net/Uri;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.DataUsageFeedback#FEEDBACK_URI>
pub fn ContactsContract_DataUsageFeedback::get_feedback_uri() -> @AndroidNet.Uri? {
  match f_contacts_contract_data_usage_feedback__feedback_uri.get_static_obj() {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.DataUsageFeedback#USAGE_TYPE>
pub const ContactsContract_DataUsageFeedback_USAGE_TYPE : String = "type"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.DataUsageFeedback#USAGE_TYPE_CALL>
pub const ContactsContract_DataUsageFeedback_USAGE_TYPE_CALL : String = "call"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.DataUsageFeedback#USAGE_TYPE_LONG_TEXT>
pub const ContactsContract_DataUsageFeedback_USAGE_TYPE_LONG_TEXT : String = "long_text"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.DataUsageFeedback#USAGE_TYPE_SHORT_TEXT>
pub const ContactsContract_DataUsageFeedback_USAGE_TYPE_SHORT_TEXT : String = "short_text"

///|
let m_contacts_contract_data_usage_feedback__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/ContactsContract$DataUsageFeedback", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.DataUsageFeedback#DataUsageFeedback()>
pub fn ContactsContract_DataUsageFeedback::new() -> ContactsContract_DataUsageFeedback {
  let made = m_contacts_contract_data_usage_feedback__new.invoke_new_0()
  match made {
    Some(obj) => ContactsContract_DataUsageFeedback::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ContactsContract_DataUsageFeedback::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ContactsContract_DataUsageFeedback::cast(
  obj : T,
) -> ContactsContract_DataUsageFeedback? {
  @JniRuntime.cast(obj.as_jobject())
}
