///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/WeightedElementsComplicationData.Companion>
/// java: androidx.wear.watchface.complications.data.WeightedElementsComplicationData$Companion
pub struct WeightedElementsComplicationData_Companion(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WeightedElementsComplicationData_Companion with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WeightedElementsComplicationData_Companion with fn from_jobject(
  obj,
) {
  WeightedElementsComplicationData_Companion(obj)
}

///|
pub impl @JniRuntime.JavaObject for WeightedElementsComplicationData_Companion with fn static_class_name() {
  Some(
    b"androidx/wear/watchface/complications/data/WeightedElementsComplicationData$Companion",
  )
}

///|
pub impl Eq for WeightedElementsComplicationData_Companion with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for WeightedElementsComplicationData_Companion with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WeightedElementsComplicationData_Companion with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WeightedElementsComplicationData_Companion with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WeightedElementsComplicationData_Companion with Eq::{
  equal,
  not_equal,
}

///|
pub extend WeightedElementsComplicationData_Companion with Hash::{
  hash_combine,
  hash,
}

///|
pub extend WeightedElementsComplicationData_Companion with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for WeightedElementsComplicationData_Companion with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "WeightedElementsComplicationData_Companion",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend WeightedElementsComplicationData_Companion with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsWeightedElementsComplicationData_Companion {
  fn as_weighted_elements_complication_data_companion(Self) -> WeightedElementsComplicationData_Companion
}

///|
pub impl IsWeightedElementsComplicationData_Companion for WeightedElementsComplicationData_Companion with fn as_weighted_elements_complication_data_companion(
  self,
) {
  self
}

///|
pub extend WeightedElementsComplicationData_Companion with IsWeightedElementsComplicationData_Companion::{
  as_weighted_elements_complication_data_companion,
}

///|
pub impl @JavaLang.IsObject for WeightedElementsComplicationData_Companion with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WeightedElementsComplicationData_Companion with @JavaLang.IsObject::{
  as_object,
}

///|
let m_weighted_elements_complication_data_companion__max_elements : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/WeightedElementsComplicationData$Companion",
  b"getMaxElements", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/WeightedElementsComplicationData.Companion#getMaxElements()>
pub fn WeightedElementsComplicationData_Companion::max_elements(
  self : WeightedElementsComplicationData_Companion,
) -> Int32 {
  let value = m_weighted_elements_complication_data_companion__max_elements.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] WeightedElementsComplicationData_Companion::cast(
  obj : T,
) -> WeightedElementsComplicationData_Companion? {
  @JniRuntime.cast(obj.as_jobject())
}
