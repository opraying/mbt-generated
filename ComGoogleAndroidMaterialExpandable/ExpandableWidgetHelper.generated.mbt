///|
/// java: com.google.android.material.expandable.ExpandableWidgetHelper
/// shell: name only
pub struct ExpandableWidgetHelper(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ExpandableWidgetHelper with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ExpandableWidgetHelper with fn from_jobject(
  obj,
) {
  ExpandableWidgetHelper(obj)
}

///|
pub impl @JniRuntime.JavaObject for ExpandableWidgetHelper with fn static_class_name() {
  Some(b"com/google/android/material/expandable/ExpandableWidgetHelper")
}

///|
pub impl Eq for ExpandableWidgetHelper with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ExpandableWidgetHelper with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ExpandableWidgetHelper with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ExpandableWidgetHelper with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ExpandableWidgetHelper with Eq::{equal, not_equal}

///|
pub extend ExpandableWidgetHelper with Hash::{hash_combine, hash}

///|
pub extend ExpandableWidgetHelper with Show::{output, to_string}

///|
pub impl @debug.Debug for ExpandableWidgetHelper with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ExpandableWidgetHelper",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ExpandableWidgetHelper with @debug.Debug::{to_repr}

///|
pub(open) trait IsExpandableWidgetHelper {
  fn as_expandable_widget_helper(Self) -> ExpandableWidgetHelper
}

///|
pub impl IsExpandableWidgetHelper for ExpandableWidgetHelper with fn as_expandable_widget_helper(
  self,
) {
  self
}

///|
pub extend ExpandableWidgetHelper with IsExpandableWidgetHelper::{
  as_expandable_widget_helper,
}
