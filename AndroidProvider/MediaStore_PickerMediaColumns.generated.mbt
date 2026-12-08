///|
/// Photo picker metadata columns.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.PickerMediaColumns>
/// java: android.provider.MediaStore$PickerMediaColumns
pub struct MediaStore_PickerMediaColumns(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MediaStore_PickerMediaColumns with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MediaStore_PickerMediaColumns with fn from_jobject(
  obj,
) {
  MediaStore_PickerMediaColumns(obj)
}

///|
pub impl @JniRuntime.JavaObject for MediaStore_PickerMediaColumns with fn static_class_name() {
  Some(b"android/provider/MediaStore$PickerMediaColumns")
}

///|
pub impl Eq for MediaStore_PickerMediaColumns with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MediaStore_PickerMediaColumns with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MediaStore_PickerMediaColumns with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MediaStore_PickerMediaColumns with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MediaStore_PickerMediaColumns with Eq::{equal, not_equal}

///|
pub extend MediaStore_PickerMediaColumns with Hash::{hash_combine, hash}

///|
pub extend MediaStore_PickerMediaColumns with Show::{output, to_string}

///|
pub impl @debug.Debug for MediaStore_PickerMediaColumns with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MediaStore_PickerMediaColumns",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MediaStore_PickerMediaColumns with @debug.Debug::{to_repr}

///|
pub(open) trait IsMediaStore_PickerMediaColumns {
  fn as_media_store_picker_media_columns(Self) -> MediaStore_PickerMediaColumns
}

///|
pub impl IsMediaStore_PickerMediaColumns for MediaStore_PickerMediaColumns with fn as_media_store_picker_media_columns(
  self,
) {
  self
}

///|
pub extend MediaStore_PickerMediaColumns with IsMediaStore_PickerMediaColumns::{
  as_media_store_picker_media_columns,
}

///|
pub impl @JavaLang.IsObject for MediaStore_PickerMediaColumns with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MediaStore_PickerMediaColumns with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.PickerMediaColumns#DATA>
pub const MediaStore_PickerMediaColumns_DATA : String = "_data"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.PickerMediaColumns#DATE_TAKEN>
pub const MediaStore_PickerMediaColumns_DATE_TAKEN : String = "datetaken"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.PickerMediaColumns#DISPLAY_NAME>
pub const MediaStore_PickerMediaColumns_DISPLAY_NAME : String = "_display_name"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.PickerMediaColumns#DURATION_MILLIS>
pub const MediaStore_PickerMediaColumns_DURATION_MILLIS : String = "duration"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.PickerMediaColumns#HEIGHT>
pub const MediaStore_PickerMediaColumns_HEIGHT : String = "height"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.PickerMediaColumns#MIME_TYPE>
pub const MediaStore_PickerMediaColumns_MIME_TYPE : String = "mime_type"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.PickerMediaColumns#ORIENTATION>
pub const MediaStore_PickerMediaColumns_ORIENTATION : String = "orientation"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.PickerMediaColumns#SIZE>
pub const MediaStore_PickerMediaColumns_SIZE : String = "_size"

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.PickerMediaColumns#WIDTH>
pub const MediaStore_PickerMediaColumns_WIDTH : String = "width"

///|
pub fn[T : @JniRuntime.JavaObject] MediaStore_PickerMediaColumns::cast(
  obj : T,
) -> MediaStore_PickerMediaColumns? {
  @JniRuntime.cast(obj.as_jobject())
}
