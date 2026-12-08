///|
/// Columns in the Data table.
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.DataColumns>
/// java: android.provider.ContactsContract$DataColumns
pub struct ContactsContract_DataColumns(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ContactsContract_DataColumns with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ContactsContract_DataColumns with fn from_jobject(
  obj,
) {
  ContactsContract_DataColumns(obj)
}

///|
pub impl @JniRuntime.JavaObject for ContactsContract_DataColumns with fn static_class_name() {
  Some(b"android/provider/ContactsContract$DataColumns")
}

///|
pub impl Eq for ContactsContract_DataColumns with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ContactsContract_DataColumns with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ContactsContract_DataColumns with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ContactsContract_DataColumns with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ContactsContract_DataColumns with Eq::{equal, not_equal}

///|
pub extend ContactsContract_DataColumns with Hash::{hash_combine, hash}

///|
pub extend ContactsContract_DataColumns with Show::{output, to_string}

///|
pub impl @debug.Debug for ContactsContract_DataColumns with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ContactsContract_DataColumns",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ContactsContract_DataColumns with @debug.Debug::{to_repr}

///|
pub(open) trait IsContactsContract_DataColumns {
  fn as_contacts_contract_data_columns(Self) -> ContactsContract_DataColumns
}

///|
pub impl IsContactsContract_DataColumns for ContactsContract_DataColumns with fn as_contacts_contract_data_columns(
  self,
) {
  self
}

///|
pub extend ContactsContract_DataColumns with IsContactsContract_DataColumns::{
  as_contacts_contract_data_columns,
}

///|
pub impl @JavaLang.IsObject for ContactsContract_DataColumns with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ContactsContract_DataColumns with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.DataColumns#CARRIER_PRESENCE>
pub const ContactsContract_DataColumns_CARRIER_PRESENCE : String = "carrier_presence"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.DataColumns#CARRIER_PRESENCE_VT_CAPABLE>
pub const ContactsContract_DataColumns_CARRIER_PRESENCE_VT_CAPABLE : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.DataColumns#DATA1>
pub const ContactsContract_DataColumns_DATA1 : String = "data1"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.DataColumns#DATA10>
pub const ContactsContract_DataColumns_DATA10 : String = "data10"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.DataColumns#DATA11>
pub const ContactsContract_DataColumns_DATA11 : String = "data11"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.DataColumns#DATA12>
pub const ContactsContract_DataColumns_DATA12 : String = "data12"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.DataColumns#DATA13>
pub const ContactsContract_DataColumns_DATA13 : String = "data13"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.DataColumns#DATA14>
pub const ContactsContract_DataColumns_DATA14 : String = "data14"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.DataColumns#DATA15>
pub const ContactsContract_DataColumns_DATA15 : String = "data15"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.DataColumns#DATA2>
pub const ContactsContract_DataColumns_DATA2 : String = "data2"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.DataColumns#DATA3>
pub const ContactsContract_DataColumns_DATA3 : String = "data3"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.DataColumns#DATA4>
pub const ContactsContract_DataColumns_DATA4 : String = "data4"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.DataColumns#DATA5>
pub const ContactsContract_DataColumns_DATA5 : String = "data5"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.DataColumns#DATA6>
pub const ContactsContract_DataColumns_DATA6 : String = "data6"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.DataColumns#DATA7>
pub const ContactsContract_DataColumns_DATA7 : String = "data7"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.DataColumns#DATA8>
pub const ContactsContract_DataColumns_DATA8 : String = "data8"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.DataColumns#DATA9>
pub const ContactsContract_DataColumns_DATA9 : String = "data9"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.DataColumns#DATA_VERSION>
pub const ContactsContract_DataColumns_DATA_VERSION : String = "data_version"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.DataColumns#IS_PRIMARY>
pub const ContactsContract_DataColumns_IS_PRIMARY : String = "is_primary"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.DataColumns#IS_READ_ONLY>
pub const ContactsContract_DataColumns_IS_READ_ONLY : String = "is_read_only"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.DataColumns#IS_SUPER_PRIMARY>
pub const ContactsContract_DataColumns_IS_SUPER_PRIMARY : String = "is_super_primary"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.DataColumns#MIMETYPE>
pub const ContactsContract_DataColumns_MIMETYPE : String = "mimetype"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.DataColumns#PREFERRED_PHONE_ACCOUNT_COMPONENT_NAME>
pub const ContactsContract_DataColumns_PREFERRED_PHONE_ACCOUNT_COMPONENT_NAME : String = "preferred_phone_account_component_name"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.DataColumns#PREFERRED_PHONE_ACCOUNT_ID>
pub const ContactsContract_DataColumns_PREFERRED_PHONE_ACCOUNT_ID : String = "preferred_phone_account_id"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.DataColumns#RAW_CONTACT_ID>
pub const ContactsContract_DataColumns_RAW_CONTACT_ID : String = "raw_contact_id"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.DataColumns#RES_PACKAGE>
pub const ContactsContract_DataColumns_RES_PACKAGE : String = "res_package"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.DataColumns#SYNC1>
pub const ContactsContract_DataColumns_SYNC1 : String = "data_sync1"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.DataColumns#SYNC2>
pub const ContactsContract_DataColumns_SYNC2 : String = "data_sync2"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.DataColumns#SYNC3>
pub const ContactsContract_DataColumns_SYNC3 : String = "data_sync3"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.DataColumns#SYNC4>
pub const ContactsContract_DataColumns_SYNC4 : String = "data_sync4"

///|
pub fn[T : @JniRuntime.JavaObject] ContactsContract_DataColumns::cast(
  obj : T,
) -> ContactsContract_DataColumns? {
  @JniRuntime.cast(obj.as_jobject())
}
