///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/RangedValueComplicationData.Companion>
/// java: androidx.wear.watchface.complications.data.RangedValueComplicationData$Companion
pub struct RangedValueComplicationData_Companion(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for RangedValueComplicationData_Companion with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for RangedValueComplicationData_Companion with fn from_jobject(
  obj,
) {
  RangedValueComplicationData_Companion(obj)
}

///|
pub impl @JniRuntime.JavaObject for RangedValueComplicationData_Companion with fn static_class_name() {
  Some(
    b"androidx/wear/watchface/complications/data/RangedValueComplicationData$Companion",
  )
}

///|
pub impl Eq for RangedValueComplicationData_Companion with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for RangedValueComplicationData_Companion with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for RangedValueComplicationData_Companion with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend RangedValueComplicationData_Companion with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend RangedValueComplicationData_Companion with Eq::{equal, not_equal}

///|
pub extend RangedValueComplicationData_Companion with Hash::{hash_combine, hash}

///|
pub extend RangedValueComplicationData_Companion with Show::{output, to_string}

///|
pub impl @debug.Debug for RangedValueComplicationData_Companion with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "RangedValueComplicationData_Companion",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend RangedValueComplicationData_Companion with @debug.Debug::{to_repr}

///|
pub(open) trait IsRangedValueComplicationData_Companion {
  fn as_ranged_value_complication_data_companion(Self) -> RangedValueComplicationData_Companion
}

///|
pub impl IsRangedValueComplicationData_Companion for RangedValueComplicationData_Companion with fn as_ranged_value_complication_data_companion(
  self,
) {
  self
}

///|
pub extend RangedValueComplicationData_Companion with IsRangedValueComplicationData_Companion::{
  as_ranged_value_complication_data_companion,
}

///|
pub impl @JavaLang.IsObject for RangedValueComplicationData_Companion with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend RangedValueComplicationData_Companion with @JavaLang.IsObject::{
  as_object,
}

///|
pub fn[T : @JniRuntime.JavaObject] RangedValueComplicationData_Companion::cast(
  obj : T,
) -> RangedValueComplicationData_Companion? {
  @JniRuntime.cast(obj.as_jobject())
}
