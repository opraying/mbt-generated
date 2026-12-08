///|
/// java: androidx.core.view.accessibility.AccessibilityNodeInfoCompat$AccessibilityActionCompat
/// shell: name only
pub struct AccessibilityNodeInfoCompat_AccessibilityActionCompat(
  @JniRuntime.JObject,
)

///|
pub impl @JniRuntime.JavaObject for AccessibilityNodeInfoCompat_AccessibilityActionCompat with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AccessibilityNodeInfoCompat_AccessibilityActionCompat with fn from_jobject(
  obj,
) {
  AccessibilityNodeInfoCompat_AccessibilityActionCompat(obj)
}

///|
pub impl @JniRuntime.JavaObject for AccessibilityNodeInfoCompat_AccessibilityActionCompat with fn static_class_name() {
  Some(
    b"androidx/core/view/accessibility/AccessibilityNodeInfoCompat$AccessibilityActionCompat",
  )
}

///|
pub impl Eq for AccessibilityNodeInfoCompat_AccessibilityActionCompat with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for AccessibilityNodeInfoCompat_AccessibilityActionCompat with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AccessibilityNodeInfoCompat_AccessibilityActionCompat with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AccessibilityNodeInfoCompat_AccessibilityActionCompat with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AccessibilityNodeInfoCompat_AccessibilityActionCompat with Eq::{
  equal,
  not_equal,
}

///|
pub extend AccessibilityNodeInfoCompat_AccessibilityActionCompat with Hash::{
  hash_combine,
  hash,
}

///|
pub extend AccessibilityNodeInfoCompat_AccessibilityActionCompat with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for AccessibilityNodeInfoCompat_AccessibilityActionCompat with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "AccessibilityNodeInfoCompat_AccessibilityActionCompat",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AccessibilityNodeInfoCompat_AccessibilityActionCompat with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsAccessibilityNodeInfoCompat_AccessibilityActionCompat {
  fn as_accessibility_node_info_compat_accessibility_action_compat(Self) -> AccessibilityNodeInfoCompat_AccessibilityActionCompat
}

///|
pub impl IsAccessibilityNodeInfoCompat_AccessibilityActionCompat for AccessibilityNodeInfoCompat_AccessibilityActionCompat with fn as_accessibility_node_info_compat_accessibility_action_compat(
  self,
) {
  self
}

///|
pub extend AccessibilityNodeInfoCompat_AccessibilityActionCompat with IsAccessibilityNodeInfoCompat_AccessibilityActionCompat::{
  as_accessibility_node_info_compat_accessibility_action_compat,
}
