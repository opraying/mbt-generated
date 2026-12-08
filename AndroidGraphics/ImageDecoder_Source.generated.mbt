///|
/// Source of encoded image data.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/ImageDecoder.Source>
/// java: android.graphics.ImageDecoder$Source
pub struct ImageDecoder_Source(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ImageDecoder_Source with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ImageDecoder_Source with fn from_jobject(
  obj,
) {
  ImageDecoder_Source(obj)
}

///|
pub impl @JniRuntime.JavaObject for ImageDecoder_Source with fn static_class_name() {
  Some(b"android/graphics/ImageDecoder$Source")
}

///|
pub impl Eq for ImageDecoder_Source with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ImageDecoder_Source with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ImageDecoder_Source with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ImageDecoder_Source with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ImageDecoder_Source with Eq::{equal, not_equal}

///|
pub extend ImageDecoder_Source with Hash::{hash_combine, hash}

///|
pub extend ImageDecoder_Source with Show::{output, to_string}

///|
pub impl @debug.Debug for ImageDecoder_Source with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ImageDecoder_Source",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ImageDecoder_Source with @debug.Debug::{to_repr}

///|
pub(open) trait IsImageDecoder_Source {
  fn as_image_decoder_source(Self) -> ImageDecoder_Source
}

///|
pub impl IsImageDecoder_Source for ImageDecoder_Source with fn as_image_decoder_source(
  self,
) {
  self
}

///|
pub extend ImageDecoder_Source with IsImageDecoder_Source::{
  as_image_decoder_source,
}

///|
pub impl @JavaLang.IsObject for ImageDecoder_Source with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ImageDecoder_Source with @JavaLang.IsObject::{as_object}

///|
pub fn[T : @JniRuntime.JavaObject] ImageDecoder_Source::cast(
  obj : T,
) -> ImageDecoder_Source? {
  @JniRuntime.cast(obj.as_jobject())
}
