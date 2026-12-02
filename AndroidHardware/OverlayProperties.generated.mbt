/// java: android.hardware.OverlayProperties
/// shell: name only
pub struct OverlayProperties(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for OverlayProperties with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for OverlayProperties with from_jobject(obj) {
  OverlayProperties(obj)
}

pub impl @JniRuntime.JavaObject for OverlayProperties with static_class_name() {
  Some(b"android/hardware/OverlayProperties")
}

pub impl Eq for OverlayProperties with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for OverlayProperties with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for OverlayProperties with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend OverlayProperties with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend OverlayProperties with Eq::{equal, not_equal}

pub extend OverlayProperties with Hash::{hash_combine, hash}

pub extend OverlayProperties with Show::{output, to_string}

pub impl @debug.Debug for OverlayProperties with to_repr(self) {
  @debug.Repr::opaque_("OverlayProperties", @debug.Repr::literal(self.0.to_string()))
}

pub extend OverlayProperties with @debug.Debug::{to_repr}

pub(open) trait IsOverlayProperties {
  as_overlay_properties(Self) -> OverlayProperties
}

pub impl IsOverlayProperties for OverlayProperties with as_overlay_properties(self) {
  self
}

pub extend OverlayProperties with IsOverlayProperties::{as_overlay_properties}

