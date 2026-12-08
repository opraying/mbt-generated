///|
/// Video metadata columns.
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Video.VideoColumns>
/// java: android.provider.MediaStore$Video$VideoColumns
pub struct MediaStore_Video_VideoColumns(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MediaStore_Video_VideoColumns with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MediaStore_Video_VideoColumns with fn from_jobject(
  obj,
) {
  MediaStore_Video_VideoColumns(obj)
}

///|
pub impl @JniRuntime.JavaObject for MediaStore_Video_VideoColumns with fn static_class_name() {
  Some(b"android/provider/MediaStore$Video$VideoColumns")
}

///|
pub impl Eq for MediaStore_Video_VideoColumns with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MediaStore_Video_VideoColumns with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MediaStore_Video_VideoColumns with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MediaStore_Video_VideoColumns with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MediaStore_Video_VideoColumns with Eq::{equal, not_equal}

///|
pub extend MediaStore_Video_VideoColumns with Hash::{hash_combine, hash}

///|
pub extend MediaStore_Video_VideoColumns with Show::{output, to_string}

///|
pub impl @debug.Debug for MediaStore_Video_VideoColumns with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MediaStore_Video_VideoColumns",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MediaStore_Video_VideoColumns with @debug.Debug::{to_repr}

///|
pub(open) trait IsMediaStore_Video_VideoColumns {
  fn as_media_store_video_video_columns(Self) -> MediaStore_Video_VideoColumns
}

///|
pub impl IsMediaStore_Video_VideoColumns for MediaStore_Video_VideoColumns with fn as_media_store_video_video_columns(
  self,
) {
  self
}

///|
pub extend MediaStore_Video_VideoColumns with IsMediaStore_Video_VideoColumns::{
  as_media_store_video_video_columns,
}

///|
pub impl IsBaseColumns for MediaStore_Video_VideoColumns with fn as_base_columns(
  self,
) {
  BaseColumns::from_jobject(self.0)
}

///|
pub extend MediaStore_Video_VideoColumns with IsBaseColumns::{as_base_columns}

///|
pub impl IsMediaStore_MediaColumns for MediaStore_Video_VideoColumns with fn as_media_store_media_columns(
  self,
) {
  MediaStore_MediaColumns::from_jobject(self.0)
}

///|
pub extend MediaStore_Video_VideoColumns with IsMediaStore_MediaColumns::{
  as_media_store_media_columns,
}

///|
pub impl @JavaLang.IsObject for MediaStore_Video_VideoColumns with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MediaStore_Video_VideoColumns with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Video.VideoColumns#BOOKMARK>
pub const MediaStore_Video_VideoColumns_BOOKMARK : String = "bookmark"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Video.VideoColumns#CATEGORY>
pub const MediaStore_Video_VideoColumns_CATEGORY : String = "category"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Video.VideoColumns#COLOR_RANGE>
pub const MediaStore_Video_VideoColumns_COLOR_RANGE : String = "color_range"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Video.VideoColumns#COLOR_STANDARD>
pub const MediaStore_Video_VideoColumns_COLOR_STANDARD : String = "color_standard"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Video.VideoColumns#COLOR_TRANSFER>
pub const MediaStore_Video_VideoColumns_COLOR_TRANSFER : String = "color_transfer"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Video.VideoColumns#DESCRIPTION>
pub const MediaStore_Video_VideoColumns_DESCRIPTION : String = "description"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Video.VideoColumns#IS_PRIVATE>
pub const MediaStore_Video_VideoColumns_IS_PRIVATE : String = "isprivate"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Video.VideoColumns#LANGUAGE>
pub const MediaStore_Video_VideoColumns_LANGUAGE : String = "language"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Video.VideoColumns#LATITUDE>
pub const MediaStore_Video_VideoColumns_LATITUDE : String = "latitude"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Video.VideoColumns#LONGITUDE>
pub const MediaStore_Video_VideoColumns_LONGITUDE : String = "longitude"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Video.VideoColumns#MINI_THUMB_MAGIC>
pub const MediaStore_Video_VideoColumns_MINI_THUMB_MAGIC : String = "mini_thumb_magic"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Video.VideoColumns#TAGS>
pub const MediaStore_Video_VideoColumns_TAGS : String = "tags"

///|
pub fn[T : @JniRuntime.JavaObject] MediaStore_Video_VideoColumns::cast(
  obj : T,
) -> MediaStore_Video_VideoColumns? {
  @JniRuntime.cast(obj.as_jobject())
}
