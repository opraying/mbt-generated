///|
/// Audio artist metadata columns.
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Audio.ArtistColumns>
/// java: android.provider.MediaStore$Audio$ArtistColumns
pub struct MediaStore_Audio_ArtistColumns(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MediaStore_Audio_ArtistColumns with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MediaStore_Audio_ArtistColumns with fn from_jobject(
  obj,
) {
  MediaStore_Audio_ArtistColumns(obj)
}

///|
pub impl @JniRuntime.JavaObject for MediaStore_Audio_ArtistColumns with fn static_class_name() {
  Some(b"android/provider/MediaStore$Audio$ArtistColumns")
}

///|
pub impl Eq for MediaStore_Audio_ArtistColumns with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MediaStore_Audio_ArtistColumns with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MediaStore_Audio_ArtistColumns with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MediaStore_Audio_ArtistColumns with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MediaStore_Audio_ArtistColumns with Eq::{equal, not_equal}

///|
pub extend MediaStore_Audio_ArtistColumns with Hash::{hash_combine, hash}

///|
pub extend MediaStore_Audio_ArtistColumns with Show::{output, to_string}

///|
pub impl @debug.Debug for MediaStore_Audio_ArtistColumns with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MediaStore_Audio_ArtistColumns",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MediaStore_Audio_ArtistColumns with @debug.Debug::{to_repr}

///|
pub(open) trait IsMediaStore_Audio_ArtistColumns {
  fn as_media_store_audio_artist_columns(Self) -> MediaStore_Audio_ArtistColumns
}

///|
pub impl IsMediaStore_Audio_ArtistColumns for MediaStore_Audio_ArtistColumns with fn as_media_store_audio_artist_columns(
  self,
) {
  self
}

///|
pub extend MediaStore_Audio_ArtistColumns with IsMediaStore_Audio_ArtistColumns::{
  as_media_store_audio_artist_columns,
}

///|
pub impl @JavaLang.IsObject for MediaStore_Audio_ArtistColumns with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MediaStore_Audio_ArtistColumns with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Audio.ArtistColumns#ARTIST>
pub const MediaStore_Audio_ArtistColumns_ARTIST : String = "artist"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Audio.ArtistColumns#ARTIST_KEY>
pub const MediaStore_Audio_ArtistColumns_ARTIST_KEY : String = "artist_key"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Audio.ArtistColumns#NUMBER_OF_ALBUMS>
pub const MediaStore_Audio_ArtistColumns_NUMBER_OF_ALBUMS : String = "number_of_albums"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Audio.ArtistColumns#NUMBER_OF_TRACKS>
pub const MediaStore_Audio_ArtistColumns_NUMBER_OF_TRACKS : String = "number_of_tracks"

///|
pub fn[T : @JniRuntime.JavaObject] MediaStore_Audio_ArtistColumns::cast(
  obj : T,
) -> MediaStore_Audio_ArtistColumns? {
  @JniRuntime.cast(obj.as_jobject())
}
