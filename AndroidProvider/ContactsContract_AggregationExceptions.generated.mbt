///|
/// Constants for the contact aggregation exceptions table, which contains aggregation rules overriding those used by automatic aggregation.
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.AggregationExceptions>
/// java: android.provider.ContactsContract$AggregationExceptions
pub struct ContactsContract_AggregationExceptions(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ContactsContract_AggregationExceptions with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ContactsContract_AggregationExceptions with fn from_jobject(
  obj,
) {
  ContactsContract_AggregationExceptions(obj)
}

///|
pub impl @JniRuntime.JavaObject for ContactsContract_AggregationExceptions with fn static_class_name() {
  Some(b"android/provider/ContactsContract$AggregationExceptions")
}

///|
pub impl Eq for ContactsContract_AggregationExceptions with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for ContactsContract_AggregationExceptions with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ContactsContract_AggregationExceptions with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ContactsContract_AggregationExceptions with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ContactsContract_AggregationExceptions with Eq::{equal, not_equal}

///|
pub extend ContactsContract_AggregationExceptions with Hash::{
  hash_combine,
  hash,
}

///|
pub extend ContactsContract_AggregationExceptions with Show::{output, to_string}

///|
pub impl @debug.Debug for ContactsContract_AggregationExceptions with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ContactsContract_AggregationExceptions",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ContactsContract_AggregationExceptions with @debug.Debug::{to_repr}

///|
pub(open) trait IsContactsContract_AggregationExceptions {
  fn as_contacts_contract_aggregation_exceptions(Self) -> ContactsContract_AggregationExceptions
}

///|
pub impl IsContactsContract_AggregationExceptions for ContactsContract_AggregationExceptions with fn as_contacts_contract_aggregation_exceptions(
  self,
) {
  self
}

///|
pub extend ContactsContract_AggregationExceptions with IsContactsContract_AggregationExceptions::{
  as_contacts_contract_aggregation_exceptions,
}

///|
pub impl IsBaseColumns for ContactsContract_AggregationExceptions with fn as_base_columns(
  self,
) {
  BaseColumns::from_jobject(self.0)
}

///|
pub extend ContactsContract_AggregationExceptions with IsBaseColumns::{
  as_base_columns,
}

///|
pub impl @JavaLang.IsObject for ContactsContract_AggregationExceptions with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ContactsContract_AggregationExceptions with @JavaLang.IsObject::{
  as_object,
}

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.AggregationExceptions#CONTENT_ITEM_TYPE>
pub const ContactsContract_AggregationExceptions_CONTENT_ITEM_TYPE : String = "vnd.android.cursor.item/aggregation_exception"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.AggregationExceptions#CONTENT_TYPE>
pub const ContactsContract_AggregationExceptions_CONTENT_TYPE : String = "vnd.android.cursor.dir/aggregation_exception"

///|
let f_contacts_contract_aggregation_exceptions__content_uri : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/provider/ContactsContract$AggregationExceptions", b"CONTENT_URI", b"Landroid/net/Uri;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.AggregationExceptions#CONTENT_URI>
pub fn ContactsContract_AggregationExceptions::get_content_uri() -> @AndroidNet.Uri? {
  match
    f_contacts_contract_aggregation_exceptions__content_uri.get_static_obj() {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.AggregationExceptions#RAW_CONTACT_ID1>
pub const ContactsContract_AggregationExceptions_RAW_CONTACT_ID1 : String = "raw_contact_id1"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.AggregationExceptions#RAW_CONTACT_ID2>
pub const ContactsContract_AggregationExceptions_RAW_CONTACT_ID2 : String = "raw_contact_id2"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.AggregationExceptions#TYPE>
pub const ContactsContract_AggregationExceptions_TYPE : String = "type"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.AggregationExceptions#TYPE_AUTOMATIC>
pub const ContactsContract_AggregationExceptions_TYPE_AUTOMATIC : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.AggregationExceptions#TYPE_KEEP_SEPARATE>
pub const ContactsContract_AggregationExceptions_TYPE_KEEP_SEPARATE : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.AggregationExceptions#TYPE_KEEP_TOGETHER>
pub const ContactsContract_AggregationExceptions_TYPE_KEEP_TOGETHER : Int32 = 1

///|
pub fn[T : @JniRuntime.JavaObject] ContactsContract_AggregationExceptions::cast(
  obj : T,
) -> ContactsContract_AggregationExceptions? {
  @JniRuntime.cast(obj.as_jobject())
}
