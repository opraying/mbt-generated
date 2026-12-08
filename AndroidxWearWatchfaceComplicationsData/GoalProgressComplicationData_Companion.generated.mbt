///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/GoalProgressComplicationData.Companion>
/// java: androidx.wear.watchface.complications.data.GoalProgressComplicationData$Companion
pub struct GoalProgressComplicationData_Companion(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for GoalProgressComplicationData_Companion with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for GoalProgressComplicationData_Companion with fn from_jobject(
  obj,
) {
  GoalProgressComplicationData_Companion(obj)
}

///|
pub impl @JniRuntime.JavaObject for GoalProgressComplicationData_Companion with fn static_class_name() {
  Some(
    b"androidx/wear/watchface/complications/data/GoalProgressComplicationData$Companion",
  )
}

///|
pub impl Eq for GoalProgressComplicationData_Companion with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for GoalProgressComplicationData_Companion with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for GoalProgressComplicationData_Companion with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend GoalProgressComplicationData_Companion with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend GoalProgressComplicationData_Companion with Eq::{equal, not_equal}

///|
pub extend GoalProgressComplicationData_Companion with Hash::{
  hash_combine,
  hash,
}

///|
pub extend GoalProgressComplicationData_Companion with Show::{output, to_string}

///|
pub impl @debug.Debug for GoalProgressComplicationData_Companion with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "GoalProgressComplicationData_Companion",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend GoalProgressComplicationData_Companion with @debug.Debug::{to_repr}

///|
pub(open) trait IsGoalProgressComplicationData_Companion {
  fn as_goal_progress_complication_data_companion(Self) -> GoalProgressComplicationData_Companion
}

///|
pub impl IsGoalProgressComplicationData_Companion for GoalProgressComplicationData_Companion with fn as_goal_progress_complication_data_companion(
  self,
) {
  self
}

///|
pub extend GoalProgressComplicationData_Companion with IsGoalProgressComplicationData_Companion::{
  as_goal_progress_complication_data_companion,
}

///|
pub impl @JavaLang.IsObject for GoalProgressComplicationData_Companion with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend GoalProgressComplicationData_Companion with @JavaLang.IsObject::{
  as_object,
}

///|
pub fn[T : @JniRuntime.JavaObject] GoalProgressComplicationData_Companion::cast(
  obj : T,
) -> GoalProgressComplicationData_Companion? {
  @JniRuntime.cast(obj.as_jobject())
}
