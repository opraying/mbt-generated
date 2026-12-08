///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationText.Companion>
/// java: androidx.wear.watchface.complications.data.ComplicationText$Companion
pub struct ComplicationText_Companion(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ComplicationText_Companion with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ComplicationText_Companion with fn from_jobject(
  obj,
) {
  ComplicationText_Companion(obj)
}

///|
pub impl @JniRuntime.JavaObject for ComplicationText_Companion with fn static_class_name() {
  Some(b"androidx/wear/watchface/complications/data/ComplicationText$Companion")
}

///|
pub impl Eq for ComplicationText_Companion with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ComplicationText_Companion with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ComplicationText_Companion with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ComplicationText_Companion with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ComplicationText_Companion with Eq::{equal, not_equal}

///|
pub extend ComplicationText_Companion with Hash::{hash_combine, hash}

///|
pub extend ComplicationText_Companion with Show::{output, to_string}

///|
pub impl @debug.Debug for ComplicationText_Companion with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ComplicationText_Companion",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ComplicationText_Companion with @debug.Debug::{to_repr}

///|
pub(open) trait IsComplicationText_Companion {
  fn as_complication_text_companion(Self) -> ComplicationText_Companion
}

///|
pub impl IsComplicationText_Companion for ComplicationText_Companion with fn as_complication_text_companion(
  self,
) {
  self
}

///|
pub extend ComplicationText_Companion with IsComplicationText_Companion::{
  as_complication_text_companion,
}

///|
pub impl @JavaLang.IsObject for ComplicationText_Companion with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ComplicationText_Companion with @JavaLang.IsObject::{as_object}

///|
pub fn[T : @JniRuntime.JavaObject] ComplicationText_Companion::cast(
  obj : T,
) -> ComplicationText_Companion? {
  @JniRuntime.cast(obj.as_jobject())
}
