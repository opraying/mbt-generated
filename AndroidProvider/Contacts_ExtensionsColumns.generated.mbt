///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.ExtensionsColumns>
/// java: android.provider.Contacts$ExtensionsColumns
pub struct Contacts_ExtensionsColumns(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Contacts_ExtensionsColumns with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Contacts_ExtensionsColumns with fn from_jobject(
  obj,
) {
  Contacts_ExtensionsColumns(obj)
}

///|
pub impl @JniRuntime.JavaObject for Contacts_ExtensionsColumns with fn static_class_name() {
  Some(b"android/provider/Contacts$ExtensionsColumns")
}

///|
pub impl Eq for Contacts_ExtensionsColumns with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Contacts_ExtensionsColumns with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Contacts_ExtensionsColumns with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Contacts_ExtensionsColumns with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Contacts_ExtensionsColumns with Eq::{equal, not_equal}

///|
pub extend Contacts_ExtensionsColumns with Hash::{hash_combine, hash}

///|
pub extend Contacts_ExtensionsColumns with Show::{output, to_string}

///|
pub impl @debug.Debug for Contacts_ExtensionsColumns with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Contacts_ExtensionsColumns",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Contacts_ExtensionsColumns with @debug.Debug::{to_repr}

///|
pub(open) trait IsContacts_ExtensionsColumns {
  fn as_contacts_extensions_columns(Self) -> Contacts_ExtensionsColumns
}

///|
pub impl IsContacts_ExtensionsColumns for Contacts_ExtensionsColumns with fn as_contacts_extensions_columns(
  self,
) {
  self
}

///|
pub extend Contacts_ExtensionsColumns with IsContacts_ExtensionsColumns::{
  as_contacts_extensions_columns,
}

///|
pub impl @JavaLang.IsObject for Contacts_ExtensionsColumns with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Contacts_ExtensionsColumns with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.ExtensionsColumns#NAME>
pub const Contacts_ExtensionsColumns_NAME : String = "name"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.ExtensionsColumns#VALUE>
pub const Contacts_ExtensionsColumns_VALUE : String = "value"

///|
pub fn[T : @JniRuntime.JavaObject] Contacts_ExtensionsColumns::cast(
  obj : T,
) -> Contacts_ExtensionsColumns? {
  @JniRuntime.cast(obj.as_jobject())
}
