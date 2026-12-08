///|
/// This class lets you query and request control of aspects of the device's power state.
/// Docs: <https://developer.android.com/reference/android/os/PowerManager>
/// java: android.os.PowerManager
pub struct PowerManager(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PowerManager with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PowerManager with fn from_jobject(obj) {
  PowerManager(obj)
}

///|
pub impl @JniRuntime.JavaObject for PowerManager with fn static_class_name() {
  Some(b"android/os/PowerManager")
}

///|
pub impl Eq for PowerManager with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PowerManager with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PowerManager with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PowerManager with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PowerManager with Eq::{equal, not_equal}

///|
pub extend PowerManager with Hash::{hash_combine, hash}

///|
pub extend PowerManager with Show::{output, to_string}

///|
pub impl @debug.Debug for PowerManager with fn to_repr(self) {
  @debug.Repr::opaque_("PowerManager", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend PowerManager with @debug.Debug::{to_repr}

///|
pub(open) trait IsPowerManager {
  fn as_power_manager(Self) -> PowerManager
}

///|
pub impl IsPowerManager for PowerManager with fn as_power_manager(self) {
  self
}

///|
pub extend PowerManager with IsPowerManager::{as_power_manager}

///|
pub impl @JavaLang.IsObject for PowerManager with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PowerManager with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/os/PowerManager#ACQUIRE_CAUSES_WAKEUP>
pub const PowerManager_ACQUIRE_CAUSES_WAKEUP : Int32 = 268435456

///|
/// Docs: <https://developer.android.com/reference/android/os/PowerManager#ACTION_DEVICE_IDLE_MODE_CHANGED>
pub const PowerManager_ACTION_DEVICE_IDLE_MODE_CHANGED : String = "android.os.action.DEVICE_IDLE_MODE_CHANGED"

///|
/// Docs: <https://developer.android.com/reference/android/os/PowerManager#ACTION_DEVICE_LIGHT_IDLE_MODE_CHANGED>
pub const PowerManager_ACTION_DEVICE_LIGHT_IDLE_MODE_CHANGED : String = "android.os.action.LIGHT_DEVICE_IDLE_MODE_CHANGED"

///|
/// Docs: <https://developer.android.com/reference/android/os/PowerManager#ACTION_LOW_POWER_STANDBY_ENABLED_CHANGED>
pub const PowerManager_ACTION_LOW_POWER_STANDBY_ENABLED_CHANGED : String = "android.os.action.LOW_POWER_STANDBY_ENABLED_CHANGED"

///|
/// Docs: <https://developer.android.com/reference/android/os/PowerManager#ACTION_LOW_POWER_STANDBY_POLICY_CHANGED>
pub const PowerManager_ACTION_LOW_POWER_STANDBY_POLICY_CHANGED : String = "android.os.action.LOW_POWER_STANDBY_POLICY_CHANGED"

///|
/// Docs: <https://developer.android.com/reference/android/os/PowerManager#ACTION_POWER_SAVE_MODE_CHANGED>
pub const PowerManager_ACTION_POWER_SAVE_MODE_CHANGED : String = "android.os.action.POWER_SAVE_MODE_CHANGED"

///|
/// Docs: <https://developer.android.com/reference/android/os/PowerManager#FEATURE_WAKE_ON_LAN_IN_LOW_POWER_STANDBY>
pub const PowerManager_FEATURE_WAKE_ON_LAN_IN_LOW_POWER_STANDBY : String = "com.android.lowpowerstandby.WAKE_ON_LAN"

///|
/// Docs: <https://developer.android.com/reference/android/os/PowerManager#FULL_WAKE_LOCK>
pub const PowerManager_FULL_WAKE_LOCK : Int32 = 26

///|
/// Docs: <https://developer.android.com/reference/android/os/PowerManager#LOCATION_MODE_ALL_DISABLED_WHEN_SCREEN_OFF>
pub const PowerManager_LOCATION_MODE_ALL_DISABLED_WHEN_SCREEN_OFF : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/os/PowerManager#LOCATION_MODE_FOREGROUND_ONLY>
pub const PowerManager_LOCATION_MODE_FOREGROUND_ONLY : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/os/PowerManager#LOCATION_MODE_GPS_DISABLED_WHEN_SCREEN_OFF>
pub const PowerManager_LOCATION_MODE_GPS_DISABLED_WHEN_SCREEN_OFF : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/os/PowerManager#LOCATION_MODE_NO_CHANGE>
pub const PowerManager_LOCATION_MODE_NO_CHANGE : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/os/PowerManager#LOCATION_MODE_THROTTLE_REQUESTS_WHEN_SCREEN_OFF>
pub const PowerManager_LOCATION_MODE_THROTTLE_REQUESTS_WHEN_SCREEN_OFF : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/os/PowerManager#LOW_POWER_STANDBY_ALLOWED_REASON_ONGOING_CALL>
pub const PowerManager_LOW_POWER_STANDBY_ALLOWED_REASON_ONGOING_CALL : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/os/PowerManager#LOW_POWER_STANDBY_ALLOWED_REASON_TEMP_POWER_SAVE_ALLOWLIST>
pub const PowerManager_LOW_POWER_STANDBY_ALLOWED_REASON_TEMP_POWER_SAVE_ALLOWLIST : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/os/PowerManager#LOW_POWER_STANDBY_ALLOWED_REASON_VOICE_INTERACTION>
pub const PowerManager_LOW_POWER_STANDBY_ALLOWED_REASON_VOICE_INTERACTION : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/os/PowerManager#ON_AFTER_RELEASE>
pub const PowerManager_ON_AFTER_RELEASE : Int32 = 536870912

///|
/// Docs: <https://developer.android.com/reference/android/os/PowerManager#PARTIAL_WAKE_LOCK>
pub const PowerManager_PARTIAL_WAKE_LOCK : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/os/PowerManager#PROXIMITY_SCREEN_OFF_WAKE_LOCK>
pub const PowerManager_PROXIMITY_SCREEN_OFF_WAKE_LOCK : Int32 = 32

///|
/// Docs: <https://developer.android.com/reference/android/os/PowerManager#RELEASE_FLAG_WAIT_FOR_NO_PROXIMITY>
pub const PowerManager_RELEASE_FLAG_WAIT_FOR_NO_PROXIMITY : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/os/PowerManager#SCREEN_BRIGHT_WAKE_LOCK>
pub const PowerManager_SCREEN_BRIGHT_WAKE_LOCK : Int32 = 10

///|
/// Docs: <https://developer.android.com/reference/android/os/PowerManager#SCREEN_DIM_WAKE_LOCK>
pub const PowerManager_SCREEN_DIM_WAKE_LOCK : Int32 = 6

///|
/// Docs: <https://developer.android.com/reference/android/os/PowerManager#THERMAL_STATUS_CRITICAL>
pub const PowerManager_THERMAL_STATUS_CRITICAL : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/os/PowerManager#THERMAL_STATUS_EMERGENCY>
pub const PowerManager_THERMAL_STATUS_EMERGENCY : Int32 = 5

///|
/// Docs: <https://developer.android.com/reference/android/os/PowerManager#THERMAL_STATUS_LIGHT>
pub const PowerManager_THERMAL_STATUS_LIGHT : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/os/PowerManager#THERMAL_STATUS_MODERATE>
pub const PowerManager_THERMAL_STATUS_MODERATE : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/os/PowerManager#THERMAL_STATUS_NONE>
pub const PowerManager_THERMAL_STATUS_NONE : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/os/PowerManager#THERMAL_STATUS_SEVERE>
pub const PowerManager_THERMAL_STATUS_SEVERE : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/os/PowerManager#THERMAL_STATUS_SHUTDOWN>
pub const PowerManager_THERMAL_STATUS_SHUTDOWN : Int32 = 6

///|
let m_power_manager__add_thermal_status_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/PowerManager", b"addThermalStatusListener", b"(Landroid/os/PowerManager$OnThermalStatusChangedListener;)V",
  false,
)

///|
/// This function adds a listener for thermal status change, listen call back will be enqueued tasks on the main thread
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/PowerManager#addThermalStatusListener(android.os.PowerManager.OnThermalStatusChangedListener)>
pub fn[T : IsPowerManager_OnThermalStatusChangedListener] PowerManager::add_thermal_status_listener(
  self : PowerManager,
  listener : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_power_manager__add_thermal_status_listener.invoke_void_obj(
    self.0,
    listener.as_power_manager_on_thermal_status_changed_listener().as_jobject(),
  )
}

///|
pub fn PowerManager::add_thermal_status_listener_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_power_manager__add_thermal_status_listener_executor_on_thermal_status_changed_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/PowerManager", b"addThermalStatusListener", b"(Ljava/util/concurrent/Executor;Landroid/os/PowerManager$OnThermalStatusChangedListener;)V",
  false,
)

///|
/// This function adds a listener for thermal status change.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/PowerManager#addThermalStatusListener(java.util.concurrent.Executor,%20android.os.PowerManager.OnThermalStatusChangedListener)>
pub fn[
  T0 : @JavaUtilConcurrent.IsExecutor,
  T1 : IsPowerManager_OnThermalStatusChangedListener,
] PowerManager::add_thermal_status_listener_executor_on_thermal_status_changed_listener(
  self : PowerManager,
  executor : T0,
  listener : T1,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_power_manager__add_thermal_status_listener_executor_on_thermal_status_changed_listener.invoke_void_obj_obj(
    self.0,
    executor.as_executor().as_jobject(),
    listener.as_power_manager_on_thermal_status_changed_listener().as_jobject(),
  )
}

///|
pub fn PowerManager::add_thermal_status_listener_executor_on_thermal_status_changed_listener_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_power_manager__battery_discharge_prediction : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/PowerManager", b"getBatteryDischargePrediction", b"()Ljava/time/Duration;",
  false,
)

///|
/// Returns the current battery life remaining estimate.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/PowerManager#getBatteryDischargePrediction()>
pub fn PowerManager::battery_discharge_prediction(
  self : PowerManager,
) -> @JavaTime.Duration? raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_power_manager__battery_discharge_prediction.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaTime.Duration::from_jobject(obj))
  }
}

///|
pub fn PowerManager::battery_discharge_prediction_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_power_manager__current_thermal_status : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/PowerManager", b"getCurrentThermalStatus", b"()I", false,
)

///|
/// This function returns the current thermal status of the device.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/PowerManager#getCurrentThermalStatus()>
pub fn PowerManager::current_thermal_status(
  self : PowerManager,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_power_manager__current_thermal_status.invoke_i32_0(self.0)
  value
}

///|
pub fn PowerManager::current_thermal_status_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_power_manager__get_thermal_headroom : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/PowerManager", b"getThermalHeadroom", b"(I)F", false,
)

///|
/// Provides an estimate of how much thermal headroom the device currently has before hitting severe throttling.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/PowerManager#getThermalHeadroom(int)>
pub fn PowerManager::get_thermal_headroom(
  self : PowerManager,
  forecast_seconds : Int32,
) -> Float raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_power_manager__get_thermal_headroom.invoke_f32_i32(
    self.0,
    forecast_seconds,
  )
  value
}

///|
pub fn PowerManager::get_thermal_headroom_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_power_manager__is_allowed_in_low_power_standby : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/PowerManager", b"isAllowedInLowPowerStandby", b"(Ljava/lang/String;)Z",
  false,
)

///|
/// Returns true if Low Power Standby is disabled (so Low Power Standby does not restrict apps), or apps are allowed to use a given feature during Low Power Standby.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/PowerManager#isAllowedInLowPowerStandby(java.lang.String)>
pub fn PowerManager::is_allowed_in_low_power_standby(
  self : PowerManager,
  feature : String,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_power_manager__is_allowed_in_low_power_standby.borrow_args(1)
  args.set_string(0, feature)
  let value = m_power_manager__is_allowed_in_low_power_standby.invoke_bool(
    self.0,
    args,
  )
  args.drop_locals()
  m_power_manager__is_allowed_in_low_power_standby.release_args()
  value
}

///|
pub fn PowerManager::is_allowed_in_low_power_standby_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_power_manager__is_allowed_in_low_power_standby_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/PowerManager", b"isAllowedInLowPowerStandby", b"(I)Z", false,
)

///|
/// Returns true if Low Power Standby is disabled (so Low Power Standby does not restrict apps), or apps may be automatically exempt from Low Power Standby restrictions for the given reason.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/PowerManager#isAllowedInLowPowerStandby(int)>
pub fn PowerManager::is_allowed_in_low_power_standby_int(
  self : PowerManager,
  reason : Int32,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_power_manager__is_allowed_in_low_power_standby_int.invoke_bool_i32(
    self.0,
    reason,
  )
  value
}

///|
pub fn PowerManager::is_allowed_in_low_power_standby_int_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_power_manager__is_battery_discharge_prediction_personalized : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/PowerManager", b"isBatteryDischargePredictionPersonalized", b"()Z",
  false,
)

///|
/// Returns whether the current battery life remaining estimate is personalized based on device usage history or not.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/PowerManager#isBatteryDischargePredictionPersonalized()>
pub fn PowerManager::is_battery_discharge_prediction_personalized(
  self : PowerManager,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_power_manager__is_battery_discharge_prediction_personalized.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn PowerManager::is_battery_discharge_prediction_personalized_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_power_manager__is_device_idle_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/PowerManager", b"isDeviceIdleMode", b"()Z", false,
)

///|
/// Returns true if the device is currently in idle mode.
/// Docs: <https://developer.android.com/reference/android/os/PowerManager#isDeviceIdleMode()>
pub fn PowerManager::is_device_idle_mode(self : PowerManager) -> Bool {
  let value = m_power_manager__is_device_idle_mode.invoke_bool_0(self.0)
  value
}

///|
let m_power_manager__is_device_light_idle_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/PowerManager", b"isDeviceLightIdleMode", b"()Z", false,
)

///|
/// Returns true if the device is currently in light idle mode.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/PowerManager#isDeviceLightIdleMode()>
pub fn PowerManager::is_device_light_idle_mode(
  self : PowerManager,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_power_manager__is_device_light_idle_mode.invoke_bool_0(self.0)
  value
}

///|
pub fn PowerManager::is_device_light_idle_mode_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_power_manager__is_exempt_from_low_power_standby : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/PowerManager", b"isExemptFromLowPowerStandby", b"()Z", false,
)

///|
/// Returns true if the calling package is exempt from Low Power Standby restrictions or Low Power Standby is disabled (so Low Power Standby does not restrict apps), false otherwise.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/PowerManager#isExemptFromLowPowerStandby()>
pub fn PowerManager::is_exempt_from_low_power_standby(
  self : PowerManager,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_power_manager__is_exempt_from_low_power_standby.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn PowerManager::is_exempt_from_low_power_standby_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_power_manager__is_ignoring_battery_optimizations : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/PowerManager", b"isIgnoringBatteryOptimizations", b"(Ljava/lang/String;)Z",
  false,
)

///|
/// Return whether the given application package name is on the device's power allowlist.
/// Docs: <https://developer.android.com/reference/android/os/PowerManager#isIgnoringBatteryOptimizations(java.lang.String)>
pub fn PowerManager::is_ignoring_battery_optimizations(
  self : PowerManager,
  package_name : String,
) -> Bool {
  let args = m_power_manager__is_ignoring_battery_optimizations.borrow_args(1)
  args.set_string(0, package_name)
  let value = m_power_manager__is_ignoring_battery_optimizations.invoke_bool(
    self.0,
    args,
  )
  args.drop_locals()
  m_power_manager__is_ignoring_battery_optimizations.release_args()
  value
}

///|
let m_power_manager__is_interactive : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/PowerManager", b"isInteractive", b"()Z", false,
)

///|
/// Returns true if the device is in an interactive state.
/// Docs: <https://developer.android.com/reference/android/os/PowerManager#isInteractive()>
pub fn PowerManager::is_interactive(self : PowerManager) -> Bool {
  let value = m_power_manager__is_interactive.invoke_bool_0(self.0)
  value
}

///|
let m_power_manager__is_low_power_standby_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/PowerManager", b"isLowPowerStandbyEnabled", b"()Z", false,
)

///|
/// Returns true if Low Power Standby is enabled.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/PowerManager#isLowPowerStandbyEnabled()>
pub fn PowerManager::is_low_power_standby_enabled(
  self : PowerManager,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_power_manager__is_low_power_standby_enabled.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn PowerManager::is_low_power_standby_enabled_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_power_manager__is_power_save_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/PowerManager", b"isPowerSaveMode", b"()Z", false,
)

///|
/// Returns true if the device is currently in power save mode.
/// Docs: <https://developer.android.com/reference/android/os/PowerManager#isPowerSaveMode()>
pub fn PowerManager::is_power_save_mode(self : PowerManager) -> Bool {
  let value = m_power_manager__is_power_save_mode.invoke_bool_0(self.0)
  value
}

///|
let m_power_manager__is_rebooting_userspace_supported : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/PowerManager", b"isRebootingUserspaceSupported", b"()Z", false,
)

///|
/// Returns `true` if this device supports rebooting userspace.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/PowerManager#isRebootingUserspaceSupported()>
pub fn PowerManager::is_rebooting_userspace_supported(
  self : PowerManager,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_power_manager__is_rebooting_userspace_supported.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn PowerManager::is_rebooting_userspace_supported_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_power_manager__is_screen_on : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/PowerManager", b"isScreenOn", b"()Z", false,
)

///|
/// Returns true if the device is in an interactive state.
/// Docs: <https://developer.android.com/reference/android/os/PowerManager#isScreenOn()>
pub fn PowerManager::is_screen_on(self : PowerManager) -> Bool {
  let value = m_power_manager__is_screen_on.invoke_bool_0(self.0)
  value
}

///|
let m_power_manager__is_sustained_performance_mode_supported : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/PowerManager", b"isSustainedPerformanceModeSupported", b"()Z", false,
)

///|
/// This function checks if the device has implemented Sustained Performance Mode.
/// Docs: <https://developer.android.com/reference/android/os/PowerManager#isSustainedPerformanceModeSupported()>
pub fn PowerManager::is_sustained_performance_mode_supported(
  self : PowerManager,
) -> Bool {
  let value = m_power_manager__is_sustained_performance_mode_supported.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_power_manager__is_wake_lock_level_supported : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/PowerManager", b"isWakeLockLevelSupported", b"(I)Z", false,
)

///|
/// Returns true if the specified wake lock level is supported.
/// Docs: <https://developer.android.com/reference/android/os/PowerManager#isWakeLockLevelSupported(int)>
pub fn PowerManager::is_wake_lock_level_supported(
  self : PowerManager,
  level : Int32,
) -> Bool {
  let value = m_power_manager__is_wake_lock_level_supported.invoke_bool_i32(
    self.0,
    level,
  )
  value
}

///|
let m_power_manager__location_power_save_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/PowerManager", b"getLocationPowerSaveMode", b"()I", false,
)

///|
/// Returns how location features should behave when battery saver is on.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/PowerManager#getLocationPowerSaveMode()>
pub fn PowerManager::location_power_save_mode(
  self : PowerManager,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_power_manager__location_power_save_mode.invoke_i32_0(self.0)
  value
}

///|
pub fn PowerManager::location_power_save_mode_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_power_manager__new_wake_lock : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/PowerManager", b"newWakeLock", b"(ILjava/lang/String;)Landroid/os/PowerManager$WakeLock;",
  false,
)

///|
/// Creates a new wake lock with the specified level and flags.
/// Docs: <https://developer.android.com/reference/android/os/PowerManager#newWakeLock(int,%20java.lang.String)>
pub fn PowerManager::new_wake_lock(
  self : PowerManager,
  level_and_flags : Int32,
  tag : String,
) -> PowerManager_WakeLock? {
  let args = m_power_manager__new_wake_lock.borrow_args(2)
  args.set_i32(0, level_and_flags)
  args.set_string(1, tag)
  let value = m_power_manager__new_wake_lock.invoke_obj(self.0, args)
  args.drop_locals()
  m_power_manager__new_wake_lock.release_args()
  match value {
    None => None
    Some(obj) => Some(PowerManager_WakeLock::from_jobject(obj))
  }
}

///|
let m_power_manager__reboot : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/PowerManager", b"reboot", b"(Ljava/lang/String;)V", false,
)

///|
/// Reboot the device. Will not return if the reboot is successful.
/// Docs: <https://developer.android.com/reference/android/os/PowerManager#reboot(java.lang.String)>
pub fn PowerManager::reboot(self : PowerManager, reason : String?) -> Unit {
  let args = m_power_manager__reboot.borrow_args(1)
  args.set_string_opt(0, reason)
  m_power_manager__reboot.invoke_void(self.0, args)
  args.drop_locals()
  m_power_manager__reboot.release_args()
}

///|
let m_power_manager__remove_thermal_status_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/PowerManager", b"removeThermalStatusListener", b"(Landroid/os/PowerManager$OnThermalStatusChangedListener;)V",
  false,
)

///|
/// This function removes a listener for thermal status change
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/PowerManager#removeThermalStatusListener(android.os.PowerManager.OnThermalStatusChangedListener)>
pub fn[T : IsPowerManager_OnThermalStatusChangedListener] PowerManager::remove_thermal_status_listener(
  self : PowerManager,
  listener : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_power_manager__remove_thermal_status_listener.invoke_void_obj(
    self.0,
    listener.as_power_manager_on_thermal_status_changed_listener().as_jobject(),
  )
}

///|
pub fn PowerManager::remove_thermal_status_listener_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_power_manager__thermal_headroom_thresholds : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/PowerManager", b"getThermalHeadroomThresholds", b"()Ljava/util/Map;",
  false,
)

///|
/// Gets the thermal headroom thresholds for all available thermal throttling status above `#THERMAL_STATUS_NONE`.
/// signature: ()Ljava/util/Map<Ljava/lang/Integer;Ljava/lang/Float;>;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/PowerManager#getThermalHeadroomThresholds()>
pub fn PowerManager::thermal_headroom_thresholds(
  self : PowerManager,
) -> @JavaUtil.Map[@JavaLang.Integer, @JavaLang.JFloat] raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_power_manager__thermal_headroom_thresholds.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.Map::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.Map::from_jobject(obj)
  }
}

///|
pub fn PowerManager::thermal_headroom_thresholds_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
pub fn[T : @JniRuntime.JavaObject] PowerManager::cast(obj : T) -> PowerManager? {
  @JniRuntime.cast(obj.as_jobject())
}
