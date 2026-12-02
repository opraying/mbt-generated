/// java: android.hardware.Camera
/// shell: name only
pub struct Camera(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for Camera with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for Camera with from_jobject(obj) {
  Camera(obj)
}

pub impl @JniRuntime.JavaObject for Camera with static_class_name() {
  Some(b"android/hardware/Camera")
}

pub impl Eq for Camera with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for Camera with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for Camera with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend Camera with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend Camera with Eq::{equal, not_equal}

pub extend Camera with Hash::{hash_combine, hash}

pub extend Camera with Show::{output, to_string}

pub impl @debug.Debug for Camera with to_repr(self) {
  @debug.Repr::opaque_("Camera", @debug.Repr::literal(self.0.to_string()))
}

pub extend Camera with @debug.Debug::{to_repr}

pub(open) trait IsCamera {
  as_camera(Self) -> Camera
}

pub impl IsCamera for Camera with as_camera(self) {
  self
}

pub extend Camera with IsCamera::{as_camera}

