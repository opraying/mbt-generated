///|
/// The photos over all of the people
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.Photos>
/// java: android.provider.Contacts$Photos
pub struct Contacts_Photos(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Contacts_Photos with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Contacts_Photos with fn from_jobject(obj) {
  Contacts_Photos(obj)
}

///|
pub impl @JniRuntime.JavaObject for Contacts_Photos with fn static_class_name() {
  Some(b"android/provider/Contacts$Photos")
}

///|
pub impl Eq for Contacts_Photos with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Contacts_Photos with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Contacts_Photos with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Contacts_Photos with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Contacts_Photos with Eq::{equal, not_equal}

///|
pub extend Contacts_Photos with Hash::{hash_combine, hash}

///|
pub extend Contacts_Photos with Show::{output, to_string}

///|
pub impl @debug.Debug for Contacts_Photos with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Contacts_Photos",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Contacts_Photos with @debug.Debug::{to_repr}

///|
pub(open) trait IsContacts_Photos {
  fn as_contacts_photos(Self) -> Contacts_Photos
}

///|
pub impl IsContacts_Photos for Contacts_Photos with fn as_contacts_photos(self) {
  self
}

///|
pub extend Contacts_Photos with IsContacts_Photos::{as_contacts_photos}

///|
pub impl IsBaseColumns for Contacts_Photos with fn as_base_columns(self) {
  BaseColumns::from_jobject(self.0)
}

///|
pub extend Contacts_Photos with IsBaseColumns::{as_base_columns}

///|
pub impl IsContacts_PhotosColumns for Contacts_Photos with fn as_contacts_photos_columns(
  self,
) {
  Contacts_PhotosColumns::from_jobject(self.0)
}

///|
pub extend Contacts_Photos with IsContacts_PhotosColumns::{
  as_contacts_photos_columns,
}

///|
pub impl @JavaLang.IsObject for Contacts_Photos with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Contacts_Photos with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.Photos#CONTENT_DIRECTORY>
pub const Contacts_Photos_CONTENT_DIRECTORY : String = "photo"

///|
let f_contacts_photos__content_uri : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/provider/Contacts$Photos", b"CONTENT_URI", b"Landroid/net/Uri;", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.Photos#CONTENT_URI>
pub fn Contacts_Photos::get_content_uri() -> @AndroidNet.Uri? {
  match f_contacts_photos__content_uri.get_static_obj() {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.Photos#DEFAULT_SORT_ORDER>
pub const Contacts_Photos_DEFAULT_SORT_ORDER : String = "person ASC"

///|
pub fn[T : @JniRuntime.JavaObject] Contacts_Photos::cast(
  obj : T,
) -> Contacts_Photos? {
  @JniRuntime.cast(obj.as_jobject())
}
