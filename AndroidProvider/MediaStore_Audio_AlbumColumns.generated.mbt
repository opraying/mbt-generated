///|
/// Audio album metadata columns.
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Audio.AlbumColumns>
/// java: android.provider.MediaStore$Audio$AlbumColumns
pub struct MediaStore_Audio_AlbumColumns(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MediaStore_Audio_AlbumColumns with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MediaStore_Audio_AlbumColumns with fn from_jobject(
  obj,
) {
  MediaStore_Audio_AlbumColumns(obj)
}

///|
pub impl @JniRuntime.JavaObject for MediaStore_Audio_AlbumColumns with fn static_class_name() {
  Some(b"android/provider/MediaStore$Audio$AlbumColumns")
}

///|
pub impl Eq for MediaStore_Audio_AlbumColumns with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MediaStore_Audio_AlbumColumns with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MediaStore_Audio_AlbumColumns with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MediaStore_Audio_AlbumColumns with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MediaStore_Audio_AlbumColumns with Eq::{equal, not_equal}

///|
pub extend MediaStore_Audio_AlbumColumns with Hash::{hash_combine, hash}

///|
pub extend MediaStore_Audio_AlbumColumns with Show::{output, to_string}

///|
pub impl @debug.Debug for MediaStore_Audio_AlbumColumns with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MediaStore_Audio_AlbumColumns",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MediaStore_Audio_AlbumColumns with @debug.Debug::{to_repr}

///|
pub(open) trait IsMediaStore_Audio_AlbumColumns {
  fn as_media_store_audio_album_columns(Self) -> MediaStore_Audio_AlbumColumns
}

///|
pub impl IsMediaStore_Audio_AlbumColumns for MediaStore_Audio_AlbumColumns with fn as_media_store_audio_album_columns(
  self,
) {
  self
}

///|
pub extend MediaStore_Audio_AlbumColumns with IsMediaStore_Audio_AlbumColumns::{
  as_media_store_audio_album_columns,
}

///|
pub impl @JavaLang.IsObject for MediaStore_Audio_AlbumColumns with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MediaStore_Audio_AlbumColumns with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Audio.AlbumColumns#ALBUM>
pub const MediaStore_Audio_AlbumColumns_ALBUM : String = "album"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Audio.AlbumColumns#ALBUM_ART>
pub const MediaStore_Audio_AlbumColumns_ALBUM_ART : String = "album_art"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Audio.AlbumColumns#ALBUM_ID>
pub const MediaStore_Audio_AlbumColumns_ALBUM_ID : String = "album_id"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Audio.AlbumColumns#ALBUM_KEY>
pub const MediaStore_Audio_AlbumColumns_ALBUM_KEY : String = "album_key"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Audio.AlbumColumns#ARTIST>
pub const MediaStore_Audio_AlbumColumns_ARTIST : String = "artist"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Audio.AlbumColumns#ARTIST_ID>
pub const MediaStore_Audio_AlbumColumns_ARTIST_ID : String = "artist_id"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Audio.AlbumColumns#ARTIST_KEY>
pub const MediaStore_Audio_AlbumColumns_ARTIST_KEY : String = "artist_key"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Audio.AlbumColumns#FIRST_YEAR>
pub const MediaStore_Audio_AlbumColumns_FIRST_YEAR : String = "minyear"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Audio.AlbumColumns#LAST_YEAR>
pub const MediaStore_Audio_AlbumColumns_LAST_YEAR : String = "maxyear"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Audio.AlbumColumns#NUMBER_OF_SONGS>
pub const MediaStore_Audio_AlbumColumns_NUMBER_OF_SONGS : String = "numsongs"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Audio.AlbumColumns#NUMBER_OF_SONGS_FOR_ARTIST>
pub const MediaStore_Audio_AlbumColumns_NUMBER_OF_SONGS_FOR_ARTIST : String = "numsongs_by_artist"

///|
pub fn[T : @JniRuntime.JavaObject] MediaStore_Audio_AlbumColumns::cast(
  obj : T,
) -> MediaStore_Audio_AlbumColumns? {
  @JniRuntime.cast(obj.as_jobject())
}
