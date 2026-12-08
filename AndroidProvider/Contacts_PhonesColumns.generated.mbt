///|
/// Columns from the Phones table that other columns join into themselves.
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.PhonesColumns>
/// java: android.provider.Contacts$PhonesColumns
pub struct Contacts_PhonesColumns(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Contacts_PhonesColumns with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Contacts_PhonesColumns with fn from_jobject(
  obj,
) {
  Contacts_PhonesColumns(obj)
}

///|
pub impl @JniRuntime.JavaObject for Contacts_PhonesColumns with fn static_class_name() {
  Some(b"android/provider/Contacts$PhonesColumns")
}

///|
pub impl Eq for Contacts_PhonesColumns with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Contacts_PhonesColumns with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Contacts_PhonesColumns with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Contacts_PhonesColumns with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Contacts_PhonesColumns with Eq::{equal, not_equal}

///|
pub extend Contacts_PhonesColumns with Hash::{hash_combine, hash}

///|
pub extend Contacts_PhonesColumns with Show::{output, to_string}

///|
pub impl @debug.Debug for Contacts_PhonesColumns with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Contacts_PhonesColumns",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Contacts_PhonesColumns with @debug.Debug::{to_repr}

///|
pub(open) trait IsContacts_PhonesColumns {
  fn as_contacts_phones_columns(Self) -> Contacts_PhonesColumns
}

///|
pub impl IsContacts_PhonesColumns for Contacts_PhonesColumns with fn as_contacts_phones_columns(
  self,
) {
  self
}

///|
pub extend Contacts_PhonesColumns with IsContacts_PhonesColumns::{
  as_contacts_phones_columns,
}

///|
pub impl @JavaLang.IsObject for Contacts_PhonesColumns with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Contacts_PhonesColumns with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.PhonesColumns#ISPRIMARY>
pub const Contacts_PhonesColumns_ISPRIMARY : String = "isprimary"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.PhonesColumns#LABEL>
pub const Contacts_PhonesColumns_LABEL : String = "label"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.PhonesColumns#NUMBER>
pub const Contacts_PhonesColumns_NUMBER : String = "number"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.PhonesColumns#NUMBER_KEY>
pub const Contacts_PhonesColumns_NUMBER_KEY : String = "number_key"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.PhonesColumns#TYPE>
pub const Contacts_PhonesColumns_TYPE : String = "type"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.PhonesColumns#TYPE_CUSTOM>
pub const Contacts_PhonesColumns_TYPE_CUSTOM : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.PhonesColumns#TYPE_FAX_HOME>
pub const Contacts_PhonesColumns_TYPE_FAX_HOME : Int32 = 5

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.PhonesColumns#TYPE_FAX_WORK>
pub const Contacts_PhonesColumns_TYPE_FAX_WORK : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.PhonesColumns#TYPE_HOME>
pub const Contacts_PhonesColumns_TYPE_HOME : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.PhonesColumns#TYPE_MOBILE>
pub const Contacts_PhonesColumns_TYPE_MOBILE : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.PhonesColumns#TYPE_OTHER>
pub const Contacts_PhonesColumns_TYPE_OTHER : Int32 = 7

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.PhonesColumns#TYPE_PAGER>
pub const Contacts_PhonesColumns_TYPE_PAGER : Int32 = 6

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.PhonesColumns#TYPE_WORK>
pub const Contacts_PhonesColumns_TYPE_WORK : Int32 = 3

///|
pub fn[T : @JniRuntime.JavaObject] Contacts_PhonesColumns::cast(
  obj : T,
) -> Contacts_PhonesColumns? {
  @JniRuntime.cast(obj.as_jobject())
}
