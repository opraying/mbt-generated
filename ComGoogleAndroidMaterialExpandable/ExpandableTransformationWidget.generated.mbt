///|
/// java: com.google.android.material.expandable.ExpandableTransformationWidget
/// shell: name only
pub struct ExpandableTransformationWidget(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ExpandableTransformationWidget with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ExpandableTransformationWidget with fn from_jobject(
  obj,
) {
  ExpandableTransformationWidget(obj)
}

///|
pub impl @JniRuntime.JavaObject for ExpandableTransformationWidget with fn static_class_name() {
  Some(b"com/google/android/material/expandable/ExpandableTransformationWidget")
}

///|
pub impl Eq for ExpandableTransformationWidget with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ExpandableTransformationWidget with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ExpandableTransformationWidget with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ExpandableTransformationWidget with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ExpandableTransformationWidget with Eq::{equal, not_equal}

///|
pub extend ExpandableTransformationWidget with Hash::{hash_combine, hash}

///|
pub extend ExpandableTransformationWidget with Show::{output, to_string}

///|
pub impl @debug.Debug for ExpandableTransformationWidget with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ExpandableTransformationWidget",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ExpandableTransformationWidget with @debug.Debug::{to_repr}

///|
pub(open) trait IsExpandableTransformationWidget {
  fn as_expandable_transformation_widget(Self) -> ExpandableTransformationWidget
}

///|
pub impl IsExpandableTransformationWidget for ExpandableTransformationWidget with fn as_expandable_transformation_widget(
  self,
) {
  self
}

///|
pub extend ExpandableTransformationWidget with IsExpandableTransformationWidget::{
  as_expandable_transformation_widget,
}

///|
pub impl IsExpandableWidget for ExpandableTransformationWidget with fn as_expandable_widget(
  self,
) {
  ExpandableWidget::from_jobject(self.0)
}

///|
pub extend ExpandableTransformationWidget with IsExpandableWidget::{
  as_expandable_widget,
}
