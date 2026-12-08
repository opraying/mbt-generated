///|
/// java: androidx.core.view.accessibility.AccessibilityNodeProviderCompat
/// shell: name only
pub struct AccessibilityNodeProviderCompat(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AccessibilityNodeProviderCompat with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AccessibilityNodeProviderCompat with fn from_jobject(
  obj,
) {
  AccessibilityNodeProviderCompat(obj)
}

///|
pub impl @JniRuntime.JavaObject for AccessibilityNodeProviderCompat with fn static_class_name() {
  Some(b"androidx/core/view/accessibility/AccessibilityNodeProviderCompat")
}

///|
pub impl Eq for AccessibilityNodeProviderCompat with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AccessibilityNodeProviderCompat with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AccessibilityNodeProviderCompat with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AccessibilityNodeProviderCompat with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AccessibilityNodeProviderCompat with Eq::{equal, not_equal}

///|
pub extend AccessibilityNodeProviderCompat with Hash::{hash_combine, hash}

///|
pub extend AccessibilityNodeProviderCompat with Show::{output, to_string}

///|
pub impl @debug.Debug for AccessibilityNodeProviderCompat with fn to_repr(self) {
  @debug.Repr::opaque_(
    "AccessibilityNodeProviderCompat",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AccessibilityNodeProviderCompat with @debug.Debug::{to_repr}

///|
pub(open) trait IsAccessibilityNodeProviderCompat {
  fn as_accessibility_node_provider_compat(Self) -> AccessibilityNodeProviderCompat
}

///|
pub impl IsAccessibilityNodeProviderCompat for AccessibilityNodeProviderCompat with fn as_accessibility_node_provider_compat(
  self,
) {
  self
}

///|
pub extend AccessibilityNodeProviderCompat with IsAccessibilityNodeProviderCompat::{
  as_accessibility_node_provider_compat,
}
