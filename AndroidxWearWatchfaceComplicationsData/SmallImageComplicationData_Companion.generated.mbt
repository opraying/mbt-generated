///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/SmallImageComplicationData.Companion>
/// java: androidx.wear.watchface.complications.data.SmallImageComplicationData$Companion
pub struct SmallImageComplicationData_Companion(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SmallImageComplicationData_Companion with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SmallImageComplicationData_Companion with fn from_jobject(
  obj,
) {
  SmallImageComplicationData_Companion(obj)
}

///|
pub impl @JniRuntime.JavaObject for SmallImageComplicationData_Companion with fn static_class_name() {
  Some(
    b"androidx/wear/watchface/complications/data/SmallImageComplicationData$Companion",
  )
}

///|
pub impl Eq for SmallImageComplicationData_Companion with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SmallImageComplicationData_Companion with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SmallImageComplicationData_Companion with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SmallImageComplicationData_Companion with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SmallImageComplicationData_Companion with Eq::{equal, not_equal}

///|
pub extend SmallImageComplicationData_Companion with Hash::{hash_combine, hash}

///|
pub extend SmallImageComplicationData_Companion with Show::{output, to_string}

///|
pub impl @debug.Debug for SmallImageComplicationData_Companion with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "SmallImageComplicationData_Companion",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SmallImageComplicationData_Companion with @debug.Debug::{to_repr}

///|
pub(open) trait IsSmallImageComplicationData_Companion {
  fn as_small_image_complication_data_companion(Self) -> SmallImageComplicationData_Companion
}

///|
pub impl IsSmallImageComplicationData_Companion for SmallImageComplicationData_Companion with fn as_small_image_complication_data_companion(
  self,
) {
  self
}

///|
pub extend SmallImageComplicationData_Companion with IsSmallImageComplicationData_Companion::{
  as_small_image_complication_data_companion,
}

///|
pub impl @JavaLang.IsObject for SmallImageComplicationData_Companion with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SmallImageComplicationData_Companion with @JavaLang.IsObject::{
  as_object,
}

///|
pub fn[T : @JniRuntime.JavaObject] SmallImageComplicationData_Companion::cast(
  obj : T,
) -> SmallImageComplicationData_Companion? {
  @JniRuntime.cast(obj.as_jobject())
}
