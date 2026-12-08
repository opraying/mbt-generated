///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ShortTextComplicationData.Companion>
/// java: androidx.wear.watchface.complications.data.ShortTextComplicationData$Companion
pub struct ShortTextComplicationData_Companion(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ShortTextComplicationData_Companion with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ShortTextComplicationData_Companion with fn from_jobject(
  obj,
) {
  ShortTextComplicationData_Companion(obj)
}

///|
pub impl @JniRuntime.JavaObject for ShortTextComplicationData_Companion with fn static_class_name() {
  Some(
    b"androidx/wear/watchface/complications/data/ShortTextComplicationData$Companion",
  )
}

///|
pub impl Eq for ShortTextComplicationData_Companion with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ShortTextComplicationData_Companion with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ShortTextComplicationData_Companion with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ShortTextComplicationData_Companion with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ShortTextComplicationData_Companion with Eq::{equal, not_equal}

///|
pub extend ShortTextComplicationData_Companion with Hash::{hash_combine, hash}

///|
pub extend ShortTextComplicationData_Companion with Show::{output, to_string}

///|
pub impl @debug.Debug for ShortTextComplicationData_Companion with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ShortTextComplicationData_Companion",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ShortTextComplicationData_Companion with @debug.Debug::{to_repr}

///|
pub(open) trait IsShortTextComplicationData_Companion {
  fn as_short_text_complication_data_companion(Self) -> ShortTextComplicationData_Companion
}

///|
pub impl IsShortTextComplicationData_Companion for ShortTextComplicationData_Companion with fn as_short_text_complication_data_companion(
  self,
) {
  self
}

///|
pub extend ShortTextComplicationData_Companion with IsShortTextComplicationData_Companion::{
  as_short_text_complication_data_companion,
}

///|
pub impl @JavaLang.IsObject for ShortTextComplicationData_Companion with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ShortTextComplicationData_Companion with @JavaLang.IsObject::{
  as_object,
}

///|
pub fn[T : @JniRuntime.JavaObject] ShortTextComplicationData_Companion::cast(
  obj : T,
) -> ShortTextComplicationData_Companion? {
  @JniRuntime.cast(obj.as_jobject())
}
