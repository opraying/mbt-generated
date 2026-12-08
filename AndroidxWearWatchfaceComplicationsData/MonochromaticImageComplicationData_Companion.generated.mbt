///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/MonochromaticImageComplicationData.Companion>
/// java: androidx.wear.watchface.complications.data.MonochromaticImageComplicationData$Companion
pub struct MonochromaticImageComplicationData_Companion(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MonochromaticImageComplicationData_Companion with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MonochromaticImageComplicationData_Companion with fn from_jobject(
  obj,
) {
  MonochromaticImageComplicationData_Companion(obj)
}

///|
pub impl @JniRuntime.JavaObject for MonochromaticImageComplicationData_Companion with fn static_class_name() {
  Some(
    b"androidx/wear/watchface/complications/data/MonochromaticImageComplicationData$Companion",
  )
}

///|
pub impl Eq for MonochromaticImageComplicationData_Companion with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for MonochromaticImageComplicationData_Companion with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MonochromaticImageComplicationData_Companion with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MonochromaticImageComplicationData_Companion with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MonochromaticImageComplicationData_Companion with Eq::{
  equal,
  not_equal,
}

///|
pub extend MonochromaticImageComplicationData_Companion with Hash::{
  hash_combine,
  hash,
}

///|
pub extend MonochromaticImageComplicationData_Companion with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for MonochromaticImageComplicationData_Companion with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "MonochromaticImageComplicationData_Companion",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MonochromaticImageComplicationData_Companion with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsMonochromaticImageComplicationData_Companion {
  fn as_monochromatic_image_complication_data_companion(Self) -> MonochromaticImageComplicationData_Companion
}

///|
pub impl IsMonochromaticImageComplicationData_Companion for MonochromaticImageComplicationData_Companion with fn as_monochromatic_image_complication_data_companion(
  self,
) {
  self
}

///|
pub extend MonochromaticImageComplicationData_Companion with IsMonochromaticImageComplicationData_Companion::{
  as_monochromatic_image_complication_data_companion,
}

///|
pub impl @JavaLang.IsObject for MonochromaticImageComplicationData_Companion with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MonochromaticImageComplicationData_Companion with @JavaLang.IsObject::{
  as_object,
}

///|
pub fn[T : @JniRuntime.JavaObject] MonochromaticImageComplicationData_Companion::cast(
  obj : T,
) -> MonochromaticImageComplicationData_Companion? {
  @JniRuntime.cast(obj.as_jobject())
}
