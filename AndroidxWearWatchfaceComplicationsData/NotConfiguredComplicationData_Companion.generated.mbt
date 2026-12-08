///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/NotConfiguredComplicationData.Companion>
/// java: androidx.wear.watchface.complications.data.NotConfiguredComplicationData$Companion
pub struct NotConfiguredComplicationData_Companion(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for NotConfiguredComplicationData_Companion with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for NotConfiguredComplicationData_Companion with fn from_jobject(
  obj,
) {
  NotConfiguredComplicationData_Companion(obj)
}

///|
pub impl @JniRuntime.JavaObject for NotConfiguredComplicationData_Companion with fn static_class_name() {
  Some(
    b"androidx/wear/watchface/complications/data/NotConfiguredComplicationData$Companion",
  )
}

///|
pub impl Eq for NotConfiguredComplicationData_Companion with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for NotConfiguredComplicationData_Companion with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for NotConfiguredComplicationData_Companion with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend NotConfiguredComplicationData_Companion with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend NotConfiguredComplicationData_Companion with Eq::{equal, not_equal}

///|
pub extend NotConfiguredComplicationData_Companion with Hash::{
  hash_combine,
  hash,
}

///|
pub extend NotConfiguredComplicationData_Companion with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for NotConfiguredComplicationData_Companion with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "NotConfiguredComplicationData_Companion",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend NotConfiguredComplicationData_Companion with @debug.Debug::{to_repr}

///|
pub(open) trait IsNotConfiguredComplicationData_Companion {
  fn as_not_configured_complication_data_companion(Self) -> NotConfiguredComplicationData_Companion
}

///|
pub impl IsNotConfiguredComplicationData_Companion for NotConfiguredComplicationData_Companion with fn as_not_configured_complication_data_companion(
  self,
) {
  self
}

///|
pub extend NotConfiguredComplicationData_Companion with IsNotConfiguredComplicationData_Companion::{
  as_not_configured_complication_data_companion,
}

///|
pub impl @JavaLang.IsObject for NotConfiguredComplicationData_Companion with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend NotConfiguredComplicationData_Companion with @JavaLang.IsObject::{
  as_object,
}

///|
pub fn[T : @JniRuntime.JavaObject] NotConfiguredComplicationData_Companion::cast(
  obj : T,
) -> NotConfiguredComplicationData_Companion? {
  @JniRuntime.cast(obj.as_jobject())
}
