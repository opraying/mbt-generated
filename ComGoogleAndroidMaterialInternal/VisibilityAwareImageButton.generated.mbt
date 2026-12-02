/// java: com.google.android.material.internal.VisibilityAwareImageButton
/// shell: name only
pub struct VisibilityAwareImageButton(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for VisibilityAwareImageButton with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for VisibilityAwareImageButton with from_jobject(obj) {
  VisibilityAwareImageButton(obj)
}

pub impl @JniRuntime.JavaObject for VisibilityAwareImageButton with static_class_name() {
  Some(b"com/google/android/material/internal/VisibilityAwareImageButton")
}

pub impl Eq for VisibilityAwareImageButton with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for VisibilityAwareImageButton with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for VisibilityAwareImageButton with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend VisibilityAwareImageButton with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend VisibilityAwareImageButton with Eq::{equal, not_equal}

pub extend VisibilityAwareImageButton with Hash::{hash_combine, hash}

pub extend VisibilityAwareImageButton with Show::{output, to_string}

pub impl @debug.Debug for VisibilityAwareImageButton with to_repr(self) {
  @debug.Repr::opaque_("VisibilityAwareImageButton", @debug.Repr::literal(self.0.to_string()))
}

pub extend VisibilityAwareImageButton with @debug.Debug::{to_repr}

pub(open) trait IsVisibilityAwareImageButton {
  as_visibility_aware_image_button(Self) -> VisibilityAwareImageButton
}

pub impl IsVisibilityAwareImageButton for VisibilityAwareImageButton with as_visibility_aware_image_button(self) {
  self
}

pub extend VisibilityAwareImageButton with IsVisibilityAwareImageButton::{as_visibility_aware_image_button}

