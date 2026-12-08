///|
/// Helper class for accessing full-size photos by photo file ID.
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.DisplayPhoto>
/// java: android.provider.ContactsContract$DisplayPhoto
pub struct ContactsContract_DisplayPhoto(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ContactsContract_DisplayPhoto with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ContactsContract_DisplayPhoto with fn from_jobject(
  obj,
) {
  ContactsContract_DisplayPhoto(obj)
}

///|
pub impl @JniRuntime.JavaObject for ContactsContract_DisplayPhoto with fn static_class_name() {
  Some(b"android/provider/ContactsContract$DisplayPhoto")
}

///|
pub impl Eq for ContactsContract_DisplayPhoto with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ContactsContract_DisplayPhoto with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ContactsContract_DisplayPhoto with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ContactsContract_DisplayPhoto with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ContactsContract_DisplayPhoto with Eq::{equal, not_equal}

///|
pub extend ContactsContract_DisplayPhoto with Hash::{hash_combine, hash}

///|
pub extend ContactsContract_DisplayPhoto with Show::{output, to_string}

///|
pub impl @debug.Debug for ContactsContract_DisplayPhoto with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ContactsContract_DisplayPhoto",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ContactsContract_DisplayPhoto with @debug.Debug::{to_repr}

///|
pub(open) trait IsContactsContract_DisplayPhoto {
  fn as_contacts_contract_display_photo(Self) -> ContactsContract_DisplayPhoto
}

///|
pub impl IsContactsContract_DisplayPhoto for ContactsContract_DisplayPhoto with fn as_contacts_contract_display_photo(
  self,
) {
  self
}

///|
pub extend ContactsContract_DisplayPhoto with IsContactsContract_DisplayPhoto::{
  as_contacts_contract_display_photo,
}

///|
pub impl @JavaLang.IsObject for ContactsContract_DisplayPhoto with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ContactsContract_DisplayPhoto with @JavaLang.IsObject::{as_object}

///|
let f_contacts_contract_display_photo__content_max_dimensions_uri : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/provider/ContactsContract$DisplayPhoto", b"CONTENT_MAX_DIMENSIONS_URI",
  b"Landroid/net/Uri;", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.DisplayPhoto#CONTENT_MAX_DIMENSIONS_URI>
pub fn ContactsContract_DisplayPhoto::get_content_max_dimensions_uri() -> @AndroidNet.Uri? {
  match
    f_contacts_contract_display_photo__content_max_dimensions_uri.get_static_obj() {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
let f_contacts_contract_display_photo__content_uri : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/provider/ContactsContract$DisplayPhoto", b"CONTENT_URI", b"Landroid/net/Uri;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.DisplayPhoto#CONTENT_URI>
pub fn ContactsContract_DisplayPhoto::get_content_uri() -> @AndroidNet.Uri? {
  match f_contacts_contract_display_photo__content_uri.get_static_obj() {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.DisplayPhoto#DISPLAY_MAX_DIM>
pub const ContactsContract_DisplayPhoto_DISPLAY_MAX_DIM : String = "display_max_dim"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.DisplayPhoto#THUMBNAIL_MAX_DIM>
pub const ContactsContract_DisplayPhoto_THUMBNAIL_MAX_DIM : String = "thumbnail_max_dim"

///|
pub fn[T : @JniRuntime.JavaObject] ContactsContract_DisplayPhoto::cast(
  obj : T,
) -> ContactsContract_DisplayPhoto? {
  @JniRuntime.cast(obj.as_jobject())
}
