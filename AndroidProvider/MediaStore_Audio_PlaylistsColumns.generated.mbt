///|
/// Audio playlist metadata columns.
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Audio.PlaylistsColumns>
/// java: android.provider.MediaStore$Audio$PlaylistsColumns
pub struct MediaStore_Audio_PlaylistsColumns(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MediaStore_Audio_PlaylistsColumns with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MediaStore_Audio_PlaylistsColumns with fn from_jobject(
  obj,
) {
  MediaStore_Audio_PlaylistsColumns(obj)
}

///|
pub impl @JniRuntime.JavaObject for MediaStore_Audio_PlaylistsColumns with fn static_class_name() {
  Some(b"android/provider/MediaStore$Audio$PlaylistsColumns")
}

///|
pub impl Eq for MediaStore_Audio_PlaylistsColumns with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MediaStore_Audio_PlaylistsColumns with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MediaStore_Audio_PlaylistsColumns with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MediaStore_Audio_PlaylistsColumns with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MediaStore_Audio_PlaylistsColumns with Eq::{equal, not_equal}

///|
pub extend MediaStore_Audio_PlaylistsColumns with Hash::{hash_combine, hash}

///|
pub extend MediaStore_Audio_PlaylistsColumns with Show::{output, to_string}

///|
pub impl @debug.Debug for MediaStore_Audio_PlaylistsColumns with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "MediaStore_Audio_PlaylistsColumns",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MediaStore_Audio_PlaylistsColumns with @debug.Debug::{to_repr}

///|
pub(open) trait IsMediaStore_Audio_PlaylistsColumns {
  fn as_media_store_audio_playlists_columns(Self) -> MediaStore_Audio_PlaylistsColumns
}

///|
pub impl IsMediaStore_Audio_PlaylistsColumns for MediaStore_Audio_PlaylistsColumns with fn as_media_store_audio_playlists_columns(
  self,
) {
  self
}

///|
pub extend MediaStore_Audio_PlaylistsColumns with IsMediaStore_Audio_PlaylistsColumns::{
  as_media_store_audio_playlists_columns,
}

///|
pub impl IsBaseColumns for MediaStore_Audio_PlaylistsColumns with fn as_base_columns(
  self,
) {
  BaseColumns::from_jobject(self.0)
}

///|
pub extend MediaStore_Audio_PlaylistsColumns with IsBaseColumns::{
  as_base_columns,
}

///|
pub impl IsMediaStore_MediaColumns for MediaStore_Audio_PlaylistsColumns with fn as_media_store_media_columns(
  self,
) {
  MediaStore_MediaColumns::from_jobject(self.0)
}

///|
pub extend MediaStore_Audio_PlaylistsColumns with IsMediaStore_MediaColumns::{
  as_media_store_media_columns,
}

///|
pub impl @JavaLang.IsObject for MediaStore_Audio_PlaylistsColumns with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MediaStore_Audio_PlaylistsColumns with @JavaLang.IsObject::{
  as_object,
}

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Audio.PlaylistsColumns#DATA>
pub const MediaStore_Audio_PlaylistsColumns_DATA : String = "_data"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Audio.PlaylistsColumns#DATE_ADDED>
pub const MediaStore_Audio_PlaylistsColumns_DATE_ADDED : String = "date_added"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Audio.PlaylistsColumns#DATE_MODIFIED>
pub const MediaStore_Audio_PlaylistsColumns_DATE_MODIFIED : String = "date_modified"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Audio.PlaylistsColumns#NAME>
pub const MediaStore_Audio_PlaylistsColumns_NAME : String = "name"

///|
pub fn[T : @JniRuntime.JavaObject] MediaStore_Audio_PlaylistsColumns::cast(
  obj : T,
) -> MediaStore_Audio_PlaylistsColumns? {
  @JniRuntime.cast(obj.as_jobject())
}
