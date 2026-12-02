/// java: android.accessibilityservice.AccessibilityServiceInfo
/// shell: name only
pub struct AccessibilityServiceInfo(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for AccessibilityServiceInfo with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for AccessibilityServiceInfo with from_jobject(obj) {
  AccessibilityServiceInfo(obj)
}

pub impl @JniRuntime.JavaObject for AccessibilityServiceInfo with static_class_name() {
  Some(b"android/accessibilityservice/AccessibilityServiceInfo")
}

pub impl Eq for AccessibilityServiceInfo with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for AccessibilityServiceInfo with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for AccessibilityServiceInfo with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend AccessibilityServiceInfo with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend AccessibilityServiceInfo with Eq::{equal, not_equal}

pub extend AccessibilityServiceInfo with Hash::{hash_combine, hash}

pub extend AccessibilityServiceInfo with Show::{output, to_string}

pub impl @debug.Debug for AccessibilityServiceInfo with to_repr(self) {
  @debug.Repr::opaque_("AccessibilityServiceInfo", @debug.Repr::literal(self.0.to_string()))
}

pub extend AccessibilityServiceInfo with @debug.Debug::{to_repr}

pub(open) trait IsAccessibilityServiceInfo {
  as_accessibility_service_info(Self) -> AccessibilityServiceInfo
}

pub impl IsAccessibilityServiceInfo for AccessibilityServiceInfo with as_accessibility_service_info(self) {
  self
}

pub extend AccessibilityServiceInfo with IsAccessibilityServiceInfo::{as_accessibility_service_info}

