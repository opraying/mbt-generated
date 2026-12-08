///|
/// java: androidx.core.view.accessibility.AccessibilityNodeInfoCompat
/// shell: name only
pub struct AccessibilityNodeInfoCompat(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AccessibilityNodeInfoCompat with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AccessibilityNodeInfoCompat with fn from_jobject(
  obj,
) {
  AccessibilityNodeInfoCompat(obj)
}

///|
pub impl @JniRuntime.JavaObject for AccessibilityNodeInfoCompat with fn static_class_name() {
  Some(b"androidx/core/view/accessibility/AccessibilityNodeInfoCompat")
}

///|
pub impl Eq for AccessibilityNodeInfoCompat with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AccessibilityNodeInfoCompat with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AccessibilityNodeInfoCompat with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AccessibilityNodeInfoCompat with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AccessibilityNodeInfoCompat with Eq::{equal, not_equal}

///|
pub extend AccessibilityNodeInfoCompat with Hash::{hash_combine, hash}

///|
pub extend AccessibilityNodeInfoCompat with Show::{output, to_string}

///|
pub impl @debug.Debug for AccessibilityNodeInfoCompat with fn to_repr(self) {
  @debug.Repr::opaque_(
    "AccessibilityNodeInfoCompat",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AccessibilityNodeInfoCompat with @debug.Debug::{to_repr}

///|
pub(open) trait IsAccessibilityNodeInfoCompat {
  fn as_accessibility_node_info_compat(Self) -> AccessibilityNodeInfoCompat
}

///|
pub impl IsAccessibilityNodeInfoCompat for AccessibilityNodeInfoCompat with fn as_accessibility_node_info_compat(
  self,
) {
  self
}

///|
pub extend AccessibilityNodeInfoCompat with IsAccessibilityNodeInfoCompat::{
  as_accessibility_node_info_compat,
}
