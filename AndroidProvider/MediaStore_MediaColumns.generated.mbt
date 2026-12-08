///|
/// Common media metadata columns.
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.MediaColumns>
/// java: android.provider.MediaStore$MediaColumns
pub struct MediaStore_MediaColumns(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MediaStore_MediaColumns with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MediaStore_MediaColumns with fn from_jobject(
  obj,
) {
  MediaStore_MediaColumns(obj)
}

///|
pub impl @JniRuntime.JavaObject for MediaStore_MediaColumns with fn static_class_name() {
  Some(b"android/provider/MediaStore$MediaColumns")
}

///|
pub impl Eq for MediaStore_MediaColumns with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MediaStore_MediaColumns with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MediaStore_MediaColumns with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MediaStore_MediaColumns with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MediaStore_MediaColumns with Eq::{equal, not_equal}

///|
pub extend MediaStore_MediaColumns with Hash::{hash_combine, hash}

///|
pub extend MediaStore_MediaColumns with Show::{output, to_string}

///|
pub impl @debug.Debug for MediaStore_MediaColumns with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MediaStore_MediaColumns",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MediaStore_MediaColumns with @debug.Debug::{to_repr}

///|
pub(open) trait IsMediaStore_MediaColumns {
  fn as_media_store_media_columns(Self) -> MediaStore_MediaColumns
}

///|
pub impl IsMediaStore_MediaColumns for MediaStore_MediaColumns with fn as_media_store_media_columns(
  self,
) {
  self
}

///|
pub extend MediaStore_MediaColumns with IsMediaStore_MediaColumns::{
  as_media_store_media_columns,
}

///|
pub impl IsBaseColumns for MediaStore_MediaColumns with fn as_base_columns(self) {
  BaseColumns::from_jobject(self.0)
}

///|
pub extend MediaStore_MediaColumns with IsBaseColumns::{as_base_columns}

///|
pub impl @JavaLang.IsObject for MediaStore_MediaColumns with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MediaStore_MediaColumns with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.MediaColumns#ALBUM>
pub const MediaStore_MediaColumns_ALBUM : String = "album"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.MediaColumns#ALBUM_ARTIST>
pub const MediaStore_MediaColumns_ALBUM_ARTIST : String = "album_artist"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.MediaColumns#ARTIST>
pub const MediaStore_MediaColumns_ARTIST : String = "artist"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.MediaColumns#AUTHOR>
pub const MediaStore_MediaColumns_AUTHOR : String = "author"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.MediaColumns#BITRATE>
pub const MediaStore_MediaColumns_BITRATE : String = "bitrate"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.MediaColumns#BUCKET_DISPLAY_NAME>
pub const MediaStore_MediaColumns_BUCKET_DISPLAY_NAME : String = "bucket_display_name"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.MediaColumns#BUCKET_ID>
pub const MediaStore_MediaColumns_BUCKET_ID : String = "bucket_id"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.MediaColumns#CAPTURE_FRAMERATE>
pub const MediaStore_MediaColumns_CAPTURE_FRAMERATE : String = "capture_framerate"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.MediaColumns#CD_TRACK_NUMBER>
pub const MediaStore_MediaColumns_CD_TRACK_NUMBER : String = "cd_track_number"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.MediaColumns#COMPILATION>
pub const MediaStore_MediaColumns_COMPILATION : String = "compilation"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.MediaColumns#COMPOSER>
pub const MediaStore_MediaColumns_COMPOSER : String = "composer"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.MediaColumns#DATA>
pub const MediaStore_MediaColumns_DATA : String = "_data"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.MediaColumns#DATE_ADDED>
pub const MediaStore_MediaColumns_DATE_ADDED : String = "date_added"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.MediaColumns#DATE_EXPIRES>
pub const MediaStore_MediaColumns_DATE_EXPIRES : String = "date_expires"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.MediaColumns#DATE_MODIFIED>
pub const MediaStore_MediaColumns_DATE_MODIFIED : String = "date_modified"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.MediaColumns#DATE_TAKEN>
pub const MediaStore_MediaColumns_DATE_TAKEN : String = "datetaken"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.MediaColumns#DISC_NUMBER>
pub const MediaStore_MediaColumns_DISC_NUMBER : String = "disc_number"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.MediaColumns#DISPLAY_NAME>
pub const MediaStore_MediaColumns_DISPLAY_NAME : String = "_display_name"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.MediaColumns#DOCUMENT_ID>
pub const MediaStore_MediaColumns_DOCUMENT_ID : String = "document_id"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.MediaColumns#DURATION>
pub const MediaStore_MediaColumns_DURATION : String = "duration"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.MediaColumns#GENERATION_ADDED>
pub const MediaStore_MediaColumns_GENERATION_ADDED : String = "generation_added"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.MediaColumns#GENERATION_MODIFIED>
pub const MediaStore_MediaColumns_GENERATION_MODIFIED : String = "generation_modified"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.MediaColumns#GENRE>
pub const MediaStore_MediaColumns_GENRE : String = "genre"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.MediaColumns#HEIGHT>
pub const MediaStore_MediaColumns_HEIGHT : String = "height"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.MediaColumns#INSTANCE_ID>
pub const MediaStore_MediaColumns_INSTANCE_ID : String = "instance_id"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.MediaColumns#IS_DOWNLOAD>
pub const MediaStore_MediaColumns_IS_DOWNLOAD : String = "is_download"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.MediaColumns#IS_DRM>
pub const MediaStore_MediaColumns_IS_DRM : String = "is_drm"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.MediaColumns#IS_FAVORITE>
pub const MediaStore_MediaColumns_IS_FAVORITE : String = "is_favorite"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.MediaColumns#IS_PENDING>
pub const MediaStore_MediaColumns_IS_PENDING : String = "is_pending"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.MediaColumns#IS_TRASHED>
pub const MediaStore_MediaColumns_IS_TRASHED : String = "is_trashed"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.MediaColumns#MIME_TYPE>
pub const MediaStore_MediaColumns_MIME_TYPE : String = "mime_type"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.MediaColumns#NUM_TRACKS>
pub const MediaStore_MediaColumns_NUM_TRACKS : String = "num_tracks"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.MediaColumns#ORIENTATION>
pub const MediaStore_MediaColumns_ORIENTATION : String = "orientation"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.MediaColumns#ORIGINAL_DOCUMENT_ID>
pub const MediaStore_MediaColumns_ORIGINAL_DOCUMENT_ID : String = "original_document_id"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.MediaColumns#OWNER_PACKAGE_NAME>
pub const MediaStore_MediaColumns_OWNER_PACKAGE_NAME : String = "owner_package_name"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.MediaColumns#RELATIVE_PATH>
pub const MediaStore_MediaColumns_RELATIVE_PATH : String = "relative_path"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.MediaColumns#RESOLUTION>
pub const MediaStore_MediaColumns_RESOLUTION : String = "resolution"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.MediaColumns#SIZE>
pub const MediaStore_MediaColumns_SIZE : String = "_size"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.MediaColumns#TITLE>
pub const MediaStore_MediaColumns_TITLE : String = "title"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.MediaColumns#VOLUME_NAME>
pub const MediaStore_MediaColumns_VOLUME_NAME : String = "volume_name"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.MediaColumns#WIDTH>
pub const MediaStore_MediaColumns_WIDTH : String = "width"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.MediaColumns#WRITER>
pub const MediaStore_MediaColumns_WRITER : String = "writer"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.MediaColumns#XMP>
pub const MediaStore_MediaColumns_XMP : String = "xmp"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.MediaColumns#YEAR>
pub const MediaStore_MediaColumns_YEAR : String = "year"

///|
pub fn[T : @JniRuntime.JavaObject] MediaStore_MediaColumns::cast(
  obj : T,
) -> MediaStore_MediaColumns? {
  @JniRuntime.cast(obj.as_jobject())
}
