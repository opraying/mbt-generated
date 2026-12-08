///|
/// java: android.hardware.Camera
/// shell: name only
pub struct Camera(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Camera with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Camera with fn from_jobject(obj) {
  Camera(obj)
}

///|
pub impl @JniRuntime.JavaObject for Camera with fn static_class_name() {
  Some(b"android/hardware/Camera")
}

///|
pub impl Eq for Camera with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Camera with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Camera with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Camera with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Camera with Eq::{equal, not_equal}

///|
pub extend Camera with Hash::{hash_combine, hash}

///|
pub extend Camera with Show::{output, to_string}

///|
pub impl @debug.Debug for Camera with fn to_repr(self) {
  @debug.Repr::opaque_("Camera", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Camera with @debug.Debug::{to_repr}

///|
pub(open) trait IsCamera {
  fn as_camera(Self) -> Camera
}

///|
pub impl IsCamera for Camera with fn as_camera(self) {
  self
}

///|
pub extend Camera with IsCamera::{as_camera}
