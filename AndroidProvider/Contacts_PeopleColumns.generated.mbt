///|
/// Columns from the People table that other tables join into themselves.
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.PeopleColumns>
/// java: android.provider.Contacts$PeopleColumns
pub struct Contacts_PeopleColumns(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Contacts_PeopleColumns with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Contacts_PeopleColumns with fn from_jobject(
  obj,
) {
  Contacts_PeopleColumns(obj)
}

///|
pub impl @JniRuntime.JavaObject for Contacts_PeopleColumns with fn static_class_name() {
  Some(b"android/provider/Contacts$PeopleColumns")
}

///|
pub impl Eq for Contacts_PeopleColumns with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Contacts_PeopleColumns with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Contacts_PeopleColumns with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Contacts_PeopleColumns with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Contacts_PeopleColumns with Eq::{equal, not_equal}

///|
pub extend Contacts_PeopleColumns with Hash::{hash_combine, hash}

///|
pub extend Contacts_PeopleColumns with Show::{output, to_string}

///|
pub impl @debug.Debug for Contacts_PeopleColumns with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Contacts_PeopleColumns",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Contacts_PeopleColumns with @debug.Debug::{to_repr}

///|
pub(open) trait IsContacts_PeopleColumns {
  fn as_contacts_people_columns(Self) -> Contacts_PeopleColumns
}

///|
pub impl IsContacts_PeopleColumns for Contacts_PeopleColumns with fn as_contacts_people_columns(
  self,
) {
  self
}

///|
pub extend Contacts_PeopleColumns with IsContacts_PeopleColumns::{
  as_contacts_people_columns,
}

///|
pub impl @JavaLang.IsObject for Contacts_PeopleColumns with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Contacts_PeopleColumns with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.PeopleColumns#CUSTOM_RINGTONE>
pub const Contacts_PeopleColumns_CUSTOM_RINGTONE : String = "custom_ringtone"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.PeopleColumns#DISPLAY_NAME>
pub const Contacts_PeopleColumns_DISPLAY_NAME : String = "display_name"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.PeopleColumns#LAST_TIME_CONTACTED>
pub const Contacts_PeopleColumns_LAST_TIME_CONTACTED : String = "last_time_contacted"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.PeopleColumns#NAME>
pub const Contacts_PeopleColumns_NAME : String = "name"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.PeopleColumns#NOTES>
pub const Contacts_PeopleColumns_NOTES : String = "notes"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.PeopleColumns#PHONETIC_NAME>
pub const Contacts_PeopleColumns_PHONETIC_NAME : String = "phonetic_name"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.PeopleColumns#PHOTO_VERSION>
pub const Contacts_PeopleColumns_PHOTO_VERSION : String = "photo_version"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.PeopleColumns#SEND_TO_VOICEMAIL>
pub const Contacts_PeopleColumns_SEND_TO_VOICEMAIL : String = "send_to_voicemail"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.PeopleColumns#STARRED>
pub const Contacts_PeopleColumns_STARRED : String = "starred"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.PeopleColumns#TIMES_CONTACTED>
pub const Contacts_PeopleColumns_TIMES_CONTACTED : String = "times_contacted"

///|
pub fn[T : @JniRuntime.JavaObject] Contacts_PeopleColumns::cast(
  obj : T,
) -> Contacts_PeopleColumns? {
  @JniRuntime.cast(obj.as_jobject())
}
