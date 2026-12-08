///|
/// java: android.hardware.SensorManager
/// shell: name only
pub struct SensorManager(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SensorManager with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SensorManager with fn from_jobject(obj) {
  SensorManager(obj)
}

///|
pub impl @JniRuntime.JavaObject for SensorManager with fn static_class_name() {
  Some(b"android/hardware/SensorManager")
}

///|
pub impl Eq for SensorManager with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SensorManager with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SensorManager with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SensorManager with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SensorManager with Eq::{equal, not_equal}

///|
pub extend SensorManager with Hash::{hash_combine, hash}

///|
pub extend SensorManager with Show::{output, to_string}

///|
pub impl @debug.Debug for SensorManager with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SensorManager",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SensorManager with @debug.Debug::{to_repr}

///|
pub(open) trait IsSensorManager {
  fn as_sensor_manager(Self) -> SensorManager
}

///|
pub impl IsSensorManager for SensorManager with fn as_sensor_manager(self) {
  self
}

///|
pub extend SensorManager with IsSensorManager::{as_sensor_manager}
