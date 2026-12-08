///|
/// java: android.hardware.lights.LightsManager
/// shell: name only
pub struct LightsManager(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LightsManager with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LightsManager with fn from_jobject(obj) {
  LightsManager(obj)
}

///|
pub impl @JniRuntime.JavaObject for LightsManager with fn static_class_name() {
  Some(b"android/hardware/lights/LightsManager")
}

///|
pub impl Eq for LightsManager with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LightsManager with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LightsManager with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LightsManager with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LightsManager with Eq::{equal, not_equal}

///|
pub extend LightsManager with Hash::{hash_combine, hash}

///|
pub extend LightsManager with Show::{output, to_string}

///|
pub impl @debug.Debug for LightsManager with fn to_repr(self) {
  @debug.Repr::opaque_(
    "LightsManager",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LightsManager with @debug.Debug::{to_repr}

///|
pub(open) trait IsLightsManager {
  fn as_lights_manager(Self) -> LightsManager
}

///|
pub impl IsLightsManager for LightsManager with fn as_lights_manager(self) {
  self
}

///|
pub extend LightsManager with IsLightsManager::{as_lights_manager}
