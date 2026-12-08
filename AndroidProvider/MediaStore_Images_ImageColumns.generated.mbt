///|
/// Image metadata columns.
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Images.ImageColumns>
/// java: android.provider.MediaStore$Images$ImageColumns
pub struct MediaStore_Images_ImageColumns(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MediaStore_Images_ImageColumns with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MediaStore_Images_ImageColumns with fn from_jobject(
  obj,
) {
  MediaStore_Images_ImageColumns(obj)
}

///|
pub impl @JniRuntime.JavaObject for MediaStore_Images_ImageColumns with fn static_class_name() {
  Some(b"android/provider/MediaStore$Images$ImageColumns")
}

///|
pub impl Eq for MediaStore_Images_ImageColumns with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MediaStore_Images_ImageColumns with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MediaStore_Images_ImageColumns with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MediaStore_Images_ImageColumns with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MediaStore_Images_ImageColumns with Eq::{equal, not_equal}

///|
pub extend MediaStore_Images_ImageColumns with Hash::{hash_combine, hash}

///|
pub extend MediaStore_Images_ImageColumns with Show::{output, to_string}

///|
pub impl @debug.Debug for MediaStore_Images_ImageColumns with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MediaStore_Images_ImageColumns",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MediaStore_Images_ImageColumns with @debug.Debug::{to_repr}

///|
pub(open) trait IsMediaStore_Images_ImageColumns {
  fn as_media_store_images_image_columns(Self) -> MediaStore_Images_ImageColumns
}

///|
pub impl IsMediaStore_Images_ImageColumns for MediaStore_Images_ImageColumns with fn as_media_store_images_image_columns(
  self,
) {
  self
}

///|
pub extend MediaStore_Images_ImageColumns with IsMediaStore_Images_ImageColumns::{
  as_media_store_images_image_columns,
}

///|
pub impl IsBaseColumns for MediaStore_Images_ImageColumns with fn as_base_columns(
  self,
) {
  BaseColumns::from_jobject(self.0)
}

///|
pub extend MediaStore_Images_ImageColumns with IsBaseColumns::{as_base_columns}

///|
pub impl IsMediaStore_MediaColumns for MediaStore_Images_ImageColumns with fn as_media_store_media_columns(
  self,
) {
  MediaStore_MediaColumns::from_jobject(self.0)
}

///|
pub extend MediaStore_Images_ImageColumns with IsMediaStore_MediaColumns::{
  as_media_store_media_columns,
}

///|
pub impl @JavaLang.IsObject for MediaStore_Images_ImageColumns with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MediaStore_Images_ImageColumns with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Images.ImageColumns#DESCRIPTION>
pub const MediaStore_Images_ImageColumns_DESCRIPTION : String = "description"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Images.ImageColumns#EXPOSURE_TIME>
pub const MediaStore_Images_ImageColumns_EXPOSURE_TIME : String = "exposure_time"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Images.ImageColumns#F_NUMBER>
pub const MediaStore_Images_ImageColumns_F_NUMBER : String = "f_number"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Images.ImageColumns#ISO>
pub const MediaStore_Images_ImageColumns_ISO : String = "iso"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Images.ImageColumns#IS_PRIVATE>
pub const MediaStore_Images_ImageColumns_IS_PRIVATE : String = "isprivate"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Images.ImageColumns#LATITUDE>
pub const MediaStore_Images_ImageColumns_LATITUDE : String = "latitude"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Images.ImageColumns#LONGITUDE>
pub const MediaStore_Images_ImageColumns_LONGITUDE : String = "longitude"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Images.ImageColumns#MINI_THUMB_MAGIC>
pub const MediaStore_Images_ImageColumns_MINI_THUMB_MAGIC : String = "mini_thumb_magic"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Images.ImageColumns#PICASA_ID>
pub const MediaStore_Images_ImageColumns_PICASA_ID : String = "picasa_id"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Images.ImageColumns#SCENE_CAPTURE_TYPE>
pub const MediaStore_Images_ImageColumns_SCENE_CAPTURE_TYPE : String = "scene_capture_type"

///|
pub fn[T : @JniRuntime.JavaObject] MediaStore_Images_ImageColumns::cast(
  obj : T,
) -> MediaStore_Images_ImageColumns? {
  @JniRuntime.cast(obj.as_jobject())
}
