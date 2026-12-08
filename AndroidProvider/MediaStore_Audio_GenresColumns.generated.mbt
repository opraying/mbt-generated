///|
/// Audio genre metadata columns.
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Audio.GenresColumns>
/// java: android.provider.MediaStore$Audio$GenresColumns
pub struct MediaStore_Audio_GenresColumns(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MediaStore_Audio_GenresColumns with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MediaStore_Audio_GenresColumns with fn from_jobject(
  obj,
) {
  MediaStore_Audio_GenresColumns(obj)
}

///|
pub impl @JniRuntime.JavaObject for MediaStore_Audio_GenresColumns with fn static_class_name() {
  Some(b"android/provider/MediaStore$Audio$GenresColumns")
}

///|
pub impl Eq for MediaStore_Audio_GenresColumns with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MediaStore_Audio_GenresColumns with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MediaStore_Audio_GenresColumns with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MediaStore_Audio_GenresColumns with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MediaStore_Audio_GenresColumns with Eq::{equal, not_equal}

///|
pub extend MediaStore_Audio_GenresColumns with Hash::{hash_combine, hash}

///|
pub extend MediaStore_Audio_GenresColumns with Show::{output, to_string}

///|
pub impl @debug.Debug for MediaStore_Audio_GenresColumns with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MediaStore_Audio_GenresColumns",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MediaStore_Audio_GenresColumns with @debug.Debug::{to_repr}

///|
pub(open) trait IsMediaStore_Audio_GenresColumns {
  fn as_media_store_audio_genres_columns(Self) -> MediaStore_Audio_GenresColumns
}

///|
pub impl IsMediaStore_Audio_GenresColumns for MediaStore_Audio_GenresColumns with fn as_media_store_audio_genres_columns(
  self,
) {
  self
}

///|
pub extend MediaStore_Audio_GenresColumns with IsMediaStore_Audio_GenresColumns::{
  as_media_store_audio_genres_columns,
}

///|
pub impl @JavaLang.IsObject for MediaStore_Audio_GenresColumns with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MediaStore_Audio_GenresColumns with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Audio.GenresColumns#NAME>
pub const MediaStore_Audio_GenresColumns_NAME : String = "name"

///|
pub fn[T : @JniRuntime.JavaObject] MediaStore_Audio_GenresColumns::cast(
  obj : T,
) -> MediaStore_Audio_GenresColumns? {
  @JniRuntime.cast(obj.as_jobject())
}
