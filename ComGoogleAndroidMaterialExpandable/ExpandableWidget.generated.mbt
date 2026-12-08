///|
/// java: com.google.android.material.expandable.ExpandableWidget
/// shell: name only
pub struct ExpandableWidget(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ExpandableWidget with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ExpandableWidget with fn from_jobject(obj) {
  ExpandableWidget(obj)
}

///|
pub impl @JniRuntime.JavaObject for ExpandableWidget with fn static_class_name() {
  Some(b"com/google/android/material/expandable/ExpandableWidget")
}

///|
pub impl Eq for ExpandableWidget with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ExpandableWidget with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ExpandableWidget with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ExpandableWidget with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ExpandableWidget with Eq::{equal, not_equal}

///|
pub extend ExpandableWidget with Hash::{hash_combine, hash}

///|
pub extend ExpandableWidget with Show::{output, to_string}

///|
pub impl @debug.Debug for ExpandableWidget with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ExpandableWidget",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ExpandableWidget with @debug.Debug::{to_repr}

///|
pub(open) trait IsExpandableWidget {
  fn as_expandable_widget(Self) -> ExpandableWidget
}

///|
pub impl IsExpandableWidget for ExpandableWidget with fn as_expandable_widget(
  self,
) {
  self
}

///|
pub extend ExpandableWidget with IsExpandableWidget::{as_expandable_widget}
