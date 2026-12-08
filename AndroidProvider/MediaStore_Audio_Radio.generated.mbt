///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Audio.Radio>
/// java: android.provider.MediaStore$Audio$Radio
pub struct MediaStore_Audio_Radio(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MediaStore_Audio_Radio with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MediaStore_Audio_Radio with fn from_jobject(
  obj,
) {
  MediaStore_Audio_Radio(obj)
}

///|
pub impl @JniRuntime.JavaObject for MediaStore_Audio_Radio with fn static_class_name() {
  Some(b"android/provider/MediaStore$Audio$Radio")
}

///|
pub impl Eq for MediaStore_Audio_Radio with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MediaStore_Audio_Radio with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MediaStore_Audio_Radio with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MediaStore_Audio_Radio with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MediaStore_Audio_Radio with Eq::{equal, not_equal}

///|
pub extend MediaStore_Audio_Radio with Hash::{hash_combine, hash}

///|
pub extend MediaStore_Audio_Radio with Show::{output, to_string}

///|
pub impl @debug.Debug for MediaStore_Audio_Radio with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MediaStore_Audio_Radio",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MediaStore_Audio_Radio with @debug.Debug::{to_repr}

///|
pub(open) trait IsMediaStore_Audio_Radio {
  fn as_media_store_audio_radio(Self) -> MediaStore_Audio_Radio
}

///|
pub impl IsMediaStore_Audio_Radio for MediaStore_Audio_Radio with fn as_media_store_audio_radio(
  self,
) {
  self
}

///|
pub extend MediaStore_Audio_Radio with IsMediaStore_Audio_Radio::{
  as_media_store_audio_radio,
}

///|
pub impl @JavaLang.IsObject for MediaStore_Audio_Radio with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MediaStore_Audio_Radio with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Audio.Radio#ENTRY_CONTENT_TYPE>
pub const MediaStore_Audio_Radio_ENTRY_CONTENT_TYPE : String = "vnd.android.cursor.item/radio"

///|
pub fn[T : @JniRuntime.JavaObject] MediaStore_Audio_Radio::cast(
  obj : T,
) -> MediaStore_Audio_Radio? {
  @JniRuntime.cast(obj.as_jobject())
}
