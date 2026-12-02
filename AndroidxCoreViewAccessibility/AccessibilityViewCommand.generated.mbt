/// java: androidx.core.view.accessibility.AccessibilityViewCommand
/// shell: name only
pub struct AccessibilityViewCommand(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for AccessibilityViewCommand with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for AccessibilityViewCommand with from_jobject(obj) {
  AccessibilityViewCommand(obj)
}

pub impl @JniRuntime.JavaObject for AccessibilityViewCommand with static_class_name() {
  Some(b"androidx/core/view/accessibility/AccessibilityViewCommand")
}

pub impl Eq for AccessibilityViewCommand with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for AccessibilityViewCommand with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for AccessibilityViewCommand with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend AccessibilityViewCommand with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend AccessibilityViewCommand with Eq::{equal, not_equal}

pub extend AccessibilityViewCommand with Hash::{hash_combine, hash}

pub extend AccessibilityViewCommand with Show::{output, to_string}

pub impl @debug.Debug for AccessibilityViewCommand with to_repr(self) {
  @debug.Repr::opaque_("AccessibilityViewCommand", @debug.Repr::literal(self.0.to_string()))
}

pub extend AccessibilityViewCommand with @debug.Debug::{to_repr}

pub(open) trait IsAccessibilityViewCommand {
  as_accessibility_view_command(Self) -> AccessibilityViewCommand
}

pub impl IsAccessibilityViewCommand for AccessibilityViewCommand with as_accessibility_view_command(self) {
  self
}

pub extend AccessibilityViewCommand with IsAccessibilityViewCommand::{as_accessibility_view_command}

