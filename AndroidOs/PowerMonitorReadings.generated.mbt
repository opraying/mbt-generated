///|
/// A collection of energy measurements from Power Monitors.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/PowerMonitorReadings>
/// java: android.os.PowerMonitorReadings
pub struct PowerMonitorReadings(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PowerMonitorReadings with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PowerMonitorReadings with fn from_jobject(
  obj,
) {
  PowerMonitorReadings(obj)
}

///|
pub impl @JniRuntime.JavaObject for PowerMonitorReadings with fn static_class_name() {
  Some(b"android/os/PowerMonitorReadings")
}

///|
pub impl Eq for PowerMonitorReadings with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PowerMonitorReadings with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PowerMonitorReadings with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PowerMonitorReadings with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PowerMonitorReadings with Eq::{equal, not_equal}

///|
pub extend PowerMonitorReadings with Hash::{hash_combine, hash}

///|
pub extend PowerMonitorReadings with Show::{output, to_string}

///|
pub impl @debug.Debug for PowerMonitorReadings with fn to_repr(self) {
  @debug.Repr::opaque_(
    "PowerMonitorReadings",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PowerMonitorReadings with @debug.Debug::{to_repr}

///|
pub(open) trait IsPowerMonitorReadings {
  fn as_power_monitor_readings(Self) -> PowerMonitorReadings
}

///|
pub impl IsPowerMonitorReadings for PowerMonitorReadings with fn as_power_monitor_readings(
  self,
) {
  self
}

///|
pub extend PowerMonitorReadings with IsPowerMonitorReadings::{
  as_power_monitor_readings,
}

///|
pub impl @JavaLang.IsObject for PowerMonitorReadings with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PowerMonitorReadings with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/os/PowerMonitorReadings#ENERGY_UNAVAILABLE>
pub const PowerMonitorReadings_ENERGY_UNAVAILABLE : Int32 = -1

///|
let m_power_monitor_readings__get_consumed_energy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/PowerMonitorReadings", b"getConsumedEnergy", b"(Landroid/os/PowerMonitor;)J",
  false,
)

///|
/// Returns energy consumed by the specified power monitor since boot in microwatt-seconds.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/PowerMonitorReadings#getConsumedEnergy(android.os.PowerMonitor)>
pub fn[T : IsPowerMonitor] PowerMonitorReadings::get_consumed_energy(
  self : PowerMonitorReadings,
  power_monitor : T,
) -> Int64 raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_power_monitor_readings__get_consumed_energy.invoke_i64_obj(
    self.0,
    power_monitor.as_power_monitor().as_jobject(),
  )
  value
}

///|
pub fn PowerMonitorReadings::get_consumed_energy_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_power_monitor_readings__get_timestamp_millis : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/PowerMonitorReadings", b"getTimestampMillis", b"(Landroid/os/PowerMonitor;)J",
  false,
)

///|
/// Elapsed realtime, in milliseconds, when the snapshot was taken.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/PowerMonitorReadings#getTimestampMillis(android.os.PowerMonitor)>
pub fn[T : IsPowerMonitor] PowerMonitorReadings::get_timestamp_millis(
  self : PowerMonitorReadings,
  power_monitor : T,
) -> Int64 raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_power_monitor_readings__get_timestamp_millis.invoke_i64_obj(
    self.0,
    power_monitor.as_power_monitor().as_jobject(),
  )
  value
}

///|
pub fn PowerMonitorReadings::get_timestamp_millis_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_power_monitor_readings__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/PowerMonitorReadings", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/PowerMonitorReadings#toString()>
pub fn PowerMonitorReadings::to_string_(
  self : PowerMonitorReadings,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_power_monitor_readings__to_string_.invoke_string_0(self.0)
  value
}

///|
pub fn PowerMonitorReadings::to_string__available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
pub fn[T : @JniRuntime.JavaObject] PowerMonitorReadings::cast(
  obj : T,
) -> PowerMonitorReadings? {
  @JniRuntime.cast(obj.as_jobject())
}
