///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/MonochromaticImage.Companion>
/// java: androidx.wear.watchface.complications.data.MonochromaticImage$Companion
pub struct MonochromaticImage_Companion(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MonochromaticImage_Companion with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MonochromaticImage_Companion with fn from_jobject(
  obj,
) {
  MonochromaticImage_Companion(obj)
}

///|
pub impl @JniRuntime.JavaObject for MonochromaticImage_Companion with fn static_class_name() {
  Some(
    b"androidx/wear/watchface/complications/data/MonochromaticImage$Companion",
  )
}

///|
pub impl Eq for MonochromaticImage_Companion with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MonochromaticImage_Companion with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MonochromaticImage_Companion with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MonochromaticImage_Companion with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MonochromaticImage_Companion with Eq::{equal, not_equal}

///|
pub extend MonochromaticImage_Companion with Hash::{hash_combine, hash}

///|
pub extend MonochromaticImage_Companion with Show::{output, to_string}

///|
pub impl @debug.Debug for MonochromaticImage_Companion with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MonochromaticImage_Companion",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MonochromaticImage_Companion with @debug.Debug::{to_repr}

///|
pub(open) trait IsMonochromaticImage_Companion {
  fn as_monochromatic_image_companion(Self) -> MonochromaticImage_Companion
}

///|
pub impl IsMonochromaticImage_Companion for MonochromaticImage_Companion with fn as_monochromatic_image_companion(
  self,
) {
  self
}

///|
pub extend MonochromaticImage_Companion with IsMonochromaticImage_Companion::{
  as_monochromatic_image_companion,
}

///|
pub impl @JavaLang.IsObject for MonochromaticImage_Companion with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MonochromaticImage_Companion with @JavaLang.IsObject::{as_object}

///|
pub fn[T : @JniRuntime.JavaObject] MonochromaticImage_Companion::cast(
  obj : T,
) -> MonochromaticImage_Companion? {
  @JniRuntime.cast(obj.as_jobject())
}
