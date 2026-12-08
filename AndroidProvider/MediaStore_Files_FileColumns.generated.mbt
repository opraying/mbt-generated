///|
/// File metadata columns.
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Files.FileColumns>
/// java: android.provider.MediaStore$Files$FileColumns
pub struct MediaStore_Files_FileColumns(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MediaStore_Files_FileColumns with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MediaStore_Files_FileColumns with fn from_jobject(
  obj,
) {
  MediaStore_Files_FileColumns(obj)
}

///|
pub impl @JniRuntime.JavaObject for MediaStore_Files_FileColumns with fn static_class_name() {
  Some(b"android/provider/MediaStore$Files$FileColumns")
}

///|
pub impl Eq for MediaStore_Files_FileColumns with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MediaStore_Files_FileColumns with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MediaStore_Files_FileColumns with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MediaStore_Files_FileColumns with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MediaStore_Files_FileColumns with Eq::{equal, not_equal}

///|
pub extend MediaStore_Files_FileColumns with Hash::{hash_combine, hash}

///|
pub extend MediaStore_Files_FileColumns with Show::{output, to_string}

///|
pub impl @debug.Debug for MediaStore_Files_FileColumns with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MediaStore_Files_FileColumns",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MediaStore_Files_FileColumns with @debug.Debug::{to_repr}

///|
pub(open) trait IsMediaStore_Files_FileColumns {
  fn as_media_store_files_file_columns(Self) -> MediaStore_Files_FileColumns
}

///|
pub impl IsMediaStore_Files_FileColumns for MediaStore_Files_FileColumns with fn as_media_store_files_file_columns(
  self,
) {
  self
}

///|
pub extend MediaStore_Files_FileColumns with IsMediaStore_Files_FileColumns::{
  as_media_store_files_file_columns,
}

///|
pub impl IsBaseColumns for MediaStore_Files_FileColumns with fn as_base_columns(
  self,
) {
  BaseColumns::from_jobject(self.0)
}

///|
pub extend MediaStore_Files_FileColumns with IsBaseColumns::{as_base_columns}

///|
pub impl IsMediaStore_MediaColumns for MediaStore_Files_FileColumns with fn as_media_store_media_columns(
  self,
) {
  MediaStore_MediaColumns::from_jobject(self.0)
}

///|
pub extend MediaStore_Files_FileColumns with IsMediaStore_MediaColumns::{
  as_media_store_media_columns,
}

///|
pub impl @JavaLang.IsObject for MediaStore_Files_FileColumns with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MediaStore_Files_FileColumns with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Files.FileColumns#MEDIA_TYPE>
pub const MediaStore_Files_FileColumns_MEDIA_TYPE : String = "media_type"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Files.FileColumns#MEDIA_TYPE_AUDIO>
pub const MediaStore_Files_FileColumns_MEDIA_TYPE_AUDIO : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Files.FileColumns#MEDIA_TYPE_DOCUMENT>
pub const MediaStore_Files_FileColumns_MEDIA_TYPE_DOCUMENT : Int32 = 6

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Files.FileColumns#MEDIA_TYPE_IMAGE>
pub const MediaStore_Files_FileColumns_MEDIA_TYPE_IMAGE : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Files.FileColumns#MEDIA_TYPE_NONE>
pub const MediaStore_Files_FileColumns_MEDIA_TYPE_NONE : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Files.FileColumns#MEDIA_TYPE_PLAYLIST>
pub const MediaStore_Files_FileColumns_MEDIA_TYPE_PLAYLIST : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Files.FileColumns#MEDIA_TYPE_SUBTITLE>
pub const MediaStore_Files_FileColumns_MEDIA_TYPE_SUBTITLE : Int32 = 5

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Files.FileColumns#MEDIA_TYPE_VIDEO>
pub const MediaStore_Files_FileColumns_MEDIA_TYPE_VIDEO : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Files.FileColumns#MIME_TYPE>
pub const MediaStore_Files_FileColumns_MIME_TYPE : String = "mime_type"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Files.FileColumns#PARENT>
pub const MediaStore_Files_FileColumns_PARENT : String = "parent"

///|
pub fn[T : @JniRuntime.JavaObject] MediaStore_Files_FileColumns::cast(
  obj : T,
) -> MediaStore_Files_FileColumns? {
  @JniRuntime.cast(obj.as_jobject())
}
