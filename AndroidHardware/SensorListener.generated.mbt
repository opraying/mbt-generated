///|
/// java: android.hardware.SensorListener
/// shell: name only
pub struct SensorListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SensorListener with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SensorListener with fn from_jobject(obj) {
  SensorListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for SensorListener with fn static_class_name() {
  Some(b"android/hardware/SensorListener")
}

///|
pub impl Eq for SensorListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SensorListener with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SensorListener with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SensorListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SensorListener with Eq::{equal, not_equal}

///|
pub extend SensorListener with Hash::{hash_combine, hash}

///|
pub extend SensorListener with Show::{output, to_string}

///|
pub impl @debug.Debug for SensorListener with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SensorListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SensorListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsSensorListener {
  fn as_sensor_listener(Self) -> SensorListener
}

///|
pub impl IsSensorListener for SensorListener with fn as_sensor_listener(self) {
  self
}

///|
pub extend SensorListener with IsSensorListener::{as_sensor_listener}
