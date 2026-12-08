///|
/// Download metadata columns.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.DownloadColumns>
/// java: android.provider.MediaStore$DownloadColumns
pub struct MediaStore_DownloadColumns(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MediaStore_DownloadColumns with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MediaStore_DownloadColumns with fn from_jobject(
  obj,
) {
  MediaStore_DownloadColumns(obj)
}

///|
pub impl @JniRuntime.JavaObject for MediaStore_DownloadColumns with fn static_class_name() {
  Some(b"android/provider/MediaStore$DownloadColumns")
}

///|
pub impl Eq for MediaStore_DownloadColumns with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MediaStore_DownloadColumns with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MediaStore_DownloadColumns with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MediaStore_DownloadColumns with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MediaStore_DownloadColumns with Eq::{equal, not_equal}

///|
pub extend MediaStore_DownloadColumns with Hash::{hash_combine, hash}

///|
pub extend MediaStore_DownloadColumns with Show::{output, to_string}

///|
pub impl @debug.Debug for MediaStore_DownloadColumns with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MediaStore_DownloadColumns",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MediaStore_DownloadColumns with @debug.Debug::{to_repr}

///|
pub(open) trait IsMediaStore_DownloadColumns {
  fn as_media_store_download_columns(Self) -> MediaStore_DownloadColumns
}

///|
pub impl IsMediaStore_DownloadColumns for MediaStore_DownloadColumns with fn as_media_store_download_columns(
  self,
) {
  self
}

///|
pub extend MediaStore_DownloadColumns with IsMediaStore_DownloadColumns::{
  as_media_store_download_columns,
}

///|
pub impl IsBaseColumns for MediaStore_DownloadColumns with fn as_base_columns(
  self,
) {
  BaseColumns::from_jobject(self.0)
}

///|
pub extend MediaStore_DownloadColumns with IsBaseColumns::{as_base_columns}

///|
pub impl IsMediaStore_MediaColumns for MediaStore_DownloadColumns with fn as_media_store_media_columns(
  self,
) {
  MediaStore_MediaColumns::from_jobject(self.0)
}

///|
pub extend MediaStore_DownloadColumns with IsMediaStore_MediaColumns::{
  as_media_store_media_columns,
}

///|
pub impl @JavaLang.IsObject for MediaStore_DownloadColumns with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MediaStore_DownloadColumns with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.DownloadColumns#DOWNLOAD_URI>
pub const MediaStore_DownloadColumns_DOWNLOAD_URI : String = "download_uri"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.DownloadColumns#REFERER_URI>
pub const MediaStore_DownloadColumns_REFERER_URI : String = "referer_uri"

///|
pub fn[T : @JniRuntime.JavaObject] MediaStore_DownloadColumns::cast(
  obj : T,
) -> MediaStore_DownloadColumns? {
  @JniRuntime.cast(obj.as_jobject())
}
