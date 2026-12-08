///|
/// Audio metadata columns.
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Audio.AudioColumns>
/// java: android.provider.MediaStore$Audio$AudioColumns
pub struct MediaStore_Audio_AudioColumns(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MediaStore_Audio_AudioColumns with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MediaStore_Audio_AudioColumns with fn from_jobject(
  obj,
) {
  MediaStore_Audio_AudioColumns(obj)
}

///|
pub impl @JniRuntime.JavaObject for MediaStore_Audio_AudioColumns with fn static_class_name() {
  Some(b"android/provider/MediaStore$Audio$AudioColumns")
}

///|
pub impl Eq for MediaStore_Audio_AudioColumns with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MediaStore_Audio_AudioColumns with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MediaStore_Audio_AudioColumns with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MediaStore_Audio_AudioColumns with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MediaStore_Audio_AudioColumns with Eq::{equal, not_equal}

///|
pub extend MediaStore_Audio_AudioColumns with Hash::{hash_combine, hash}

///|
pub extend MediaStore_Audio_AudioColumns with Show::{output, to_string}

///|
pub impl @debug.Debug for MediaStore_Audio_AudioColumns with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MediaStore_Audio_AudioColumns",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MediaStore_Audio_AudioColumns with @debug.Debug::{to_repr}

///|
pub(open) trait IsMediaStore_Audio_AudioColumns {
  fn as_media_store_audio_audio_columns(Self) -> MediaStore_Audio_AudioColumns
}

///|
pub impl IsMediaStore_Audio_AudioColumns for MediaStore_Audio_AudioColumns with fn as_media_store_audio_audio_columns(
  self,
) {
  self
}

///|
pub extend MediaStore_Audio_AudioColumns with IsMediaStore_Audio_AudioColumns::{
  as_media_store_audio_audio_columns,
}

///|
pub impl IsBaseColumns for MediaStore_Audio_AudioColumns with fn as_base_columns(
  self,
) {
  BaseColumns::from_jobject(self.0)
}

///|
pub extend MediaStore_Audio_AudioColumns with IsBaseColumns::{as_base_columns}

///|
pub impl IsMediaStore_MediaColumns for MediaStore_Audio_AudioColumns with fn as_media_store_media_columns(
  self,
) {
  MediaStore_MediaColumns::from_jobject(self.0)
}

///|
pub extend MediaStore_Audio_AudioColumns with IsMediaStore_MediaColumns::{
  as_media_store_media_columns,
}

///|
pub impl @JavaLang.IsObject for MediaStore_Audio_AudioColumns with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MediaStore_Audio_AudioColumns with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Audio.AudioColumns#ALBUM_ID>
pub const MediaStore_Audio_AudioColumns_ALBUM_ID : String = "album_id"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Audio.AudioColumns#ALBUM_KEY>
pub const MediaStore_Audio_AudioColumns_ALBUM_KEY : String = "album_key"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Audio.AudioColumns#ARTIST_ID>
pub const MediaStore_Audio_AudioColumns_ARTIST_ID : String = "artist_id"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Audio.AudioColumns#ARTIST_KEY>
pub const MediaStore_Audio_AudioColumns_ARTIST_KEY : String = "artist_key"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Audio.AudioColumns#BOOKMARK>
pub const MediaStore_Audio_AudioColumns_BOOKMARK : String = "bookmark"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Audio.AudioColumns#GENRE>
pub const MediaStore_Audio_AudioColumns_GENRE : String = "genre"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Audio.AudioColumns#GENRE_ID>
pub const MediaStore_Audio_AudioColumns_GENRE_ID : String = "genre_id"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Audio.AudioColumns#GENRE_KEY>
pub const MediaStore_Audio_AudioColumns_GENRE_KEY : String = "genre_key"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Audio.AudioColumns#IS_ALARM>
pub const MediaStore_Audio_AudioColumns_IS_ALARM : String = "is_alarm"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Audio.AudioColumns#IS_AUDIOBOOK>
pub const MediaStore_Audio_AudioColumns_IS_AUDIOBOOK : String = "is_audiobook"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Audio.AudioColumns#IS_MUSIC>
pub const MediaStore_Audio_AudioColumns_IS_MUSIC : String = "is_music"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Audio.AudioColumns#IS_NOTIFICATION>
pub const MediaStore_Audio_AudioColumns_IS_NOTIFICATION : String = "is_notification"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Audio.AudioColumns#IS_PODCAST>
pub const MediaStore_Audio_AudioColumns_IS_PODCAST : String = "is_podcast"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Audio.AudioColumns#IS_RECORDING>
pub const MediaStore_Audio_AudioColumns_IS_RECORDING : String = "is_recording"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Audio.AudioColumns#IS_RINGTONE>
pub const MediaStore_Audio_AudioColumns_IS_RINGTONE : String = "is_ringtone"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Audio.AudioColumns#TITLE_KEY>
pub const MediaStore_Audio_AudioColumns_TITLE_KEY : String = "title_key"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Audio.AudioColumns#TITLE_RESOURCE_URI>
pub const MediaStore_Audio_AudioColumns_TITLE_RESOURCE_URI : String = "title_resource_uri"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Audio.AudioColumns#TRACK>
pub const MediaStore_Audio_AudioColumns_TRACK : String = "track"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Audio.AudioColumns#YEAR>
pub const MediaStore_Audio_AudioColumns_YEAR : String = "year"

///|
pub fn[T : @JniRuntime.JavaObject] MediaStore_Audio_AudioColumns::cast(
  obj : T,
) -> MediaStore_Audio_AudioColumns? {
  @JniRuntime.cast(obj.as_jobject())
}
