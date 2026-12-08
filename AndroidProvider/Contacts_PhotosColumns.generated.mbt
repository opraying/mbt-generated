///|
/// Columns from the Photos table that other columns join into themselves.
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.PhotosColumns>
/// java: android.provider.Contacts$PhotosColumns
pub struct Contacts_PhotosColumns(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Contacts_PhotosColumns with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Contacts_PhotosColumns with fn from_jobject(
  obj,
) {
  Contacts_PhotosColumns(obj)
}

///|
pub impl @JniRuntime.JavaObject for Contacts_PhotosColumns with fn static_class_name() {
  Some(b"android/provider/Contacts$PhotosColumns")
}

///|
pub impl Eq for Contacts_PhotosColumns with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Contacts_PhotosColumns with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Contacts_PhotosColumns with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Contacts_PhotosColumns with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Contacts_PhotosColumns with Eq::{equal, not_equal}

///|
pub extend Contacts_PhotosColumns with Hash::{hash_combine, hash}

///|
pub extend Contacts_PhotosColumns with Show::{output, to_string}

///|
pub impl @debug.Debug for Contacts_PhotosColumns with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Contacts_PhotosColumns",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Contacts_PhotosColumns with @debug.Debug::{to_repr}

///|
pub(open) trait IsContacts_PhotosColumns {
  fn as_contacts_photos_columns(Self) -> Contacts_PhotosColumns
}

///|
pub impl IsContacts_PhotosColumns for Contacts_PhotosColumns with fn as_contacts_photos_columns(
  self,
) {
  self
}

///|
pub extend Contacts_PhotosColumns with IsContacts_PhotosColumns::{
  as_contacts_photos_columns,
}

///|
pub impl @JavaLang.IsObject for Contacts_PhotosColumns with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Contacts_PhotosColumns with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.PhotosColumns#DATA>
pub const Contacts_PhotosColumns_DATA : String = "data"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.PhotosColumns#DOWNLOAD_REQUIRED>
pub const Contacts_PhotosColumns_DOWNLOAD_REQUIRED : String = "download_required"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.PhotosColumns#EXISTS_ON_SERVER>
pub const Contacts_PhotosColumns_EXISTS_ON_SERVER : String = "exists_on_server"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.PhotosColumns#LOCAL_VERSION>
pub const Contacts_PhotosColumns_LOCAL_VERSION : String = "local_version"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.PhotosColumns#PERSON_ID>
pub const Contacts_PhotosColumns_PERSON_ID : String = "person"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.PhotosColumns#SYNC_ERROR>
pub const Contacts_PhotosColumns_SYNC_ERROR : String = "sync_error"

///|
pub fn[T : @JniRuntime.JavaObject] Contacts_PhotosColumns::cast(
  obj : T,
) -> Contacts_PhotosColumns? {
  @JniRuntime.cast(obj.as_jobject())
}
