///|
/// java: android.hardware.BatteryState
/// shell: name only
pub struct BatteryState(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for BatteryState with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for BatteryState with fn from_jobject(obj) {
  BatteryState(obj)
}

///|
pub impl @JniRuntime.JavaObject for BatteryState with fn static_class_name() {
  Some(b"android/hardware/BatteryState")
}

///|
pub impl Eq for BatteryState with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for BatteryState with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for BatteryState with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend BatteryState with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend BatteryState with Eq::{equal, not_equal}

///|
pub extend BatteryState with Hash::{hash_combine, hash}

///|
pub extend BatteryState with Show::{output, to_string}

///|
pub impl @debug.Debug for BatteryState with fn to_repr(self) {
  @debug.Repr::opaque_("BatteryState", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend BatteryState with @debug.Debug::{to_repr}

///|
pub(open) trait IsBatteryState {
  fn as_battery_state(Self) -> BatteryState
}

///|
pub impl IsBatteryState for BatteryState with fn as_battery_state(self) {
  self
}

///|
pub extend BatteryState with IsBatteryState::{as_battery_state}
