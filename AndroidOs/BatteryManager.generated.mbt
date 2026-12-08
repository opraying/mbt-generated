///|
/// The BatteryManager class contains strings and constants used for values in the `android.content.Intent#ACTION_BATTERY_CHANGED` Intent, and provides a method for querying battery and
/// Docs: <https://developer.android.com/reference/android/os/BatteryManager>
/// java: android.os.BatteryManager
pub struct BatteryManager(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for BatteryManager with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for BatteryManager with fn from_jobject(obj) {
  BatteryManager(obj)
}

///|
pub impl @JniRuntime.JavaObject for BatteryManager with fn static_class_name() {
  Some(b"android/os/BatteryManager")
}

///|
pub impl Eq for BatteryManager with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for BatteryManager with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for BatteryManager with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend BatteryManager with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend BatteryManager with Eq::{equal, not_equal}

///|
pub extend BatteryManager with Hash::{hash_combine, hash}

///|
pub extend BatteryManager with Show::{output, to_string}

///|
pub impl @debug.Debug for BatteryManager with fn to_repr(self) {
  @debug.Repr::opaque_(
    "BatteryManager",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend BatteryManager with @debug.Debug::{to_repr}

///|
pub(open) trait IsBatteryManager {
  fn as_battery_manager(Self) -> BatteryManager
}

///|
pub impl IsBatteryManager for BatteryManager with fn as_battery_manager(self) {
  self
}

///|
pub extend BatteryManager with IsBatteryManager::{as_battery_manager}

///|
pub impl @JavaLang.IsObject for BatteryManager with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend BatteryManager with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/os/BatteryManager#ACTION_CHARGING>
pub const BatteryManager_ACTION_CHARGING : String = "android.os.action.CHARGING"

///|
/// Docs: <https://developer.android.com/reference/android/os/BatteryManager#ACTION_DISCHARGING>
pub const BatteryManager_ACTION_DISCHARGING : String = "android.os.action.DISCHARGING"

///|
/// Docs: <https://developer.android.com/reference/android/os/BatteryManager#BATTERY_HEALTH_COLD>
pub const BatteryManager_BATTERY_HEALTH_COLD : Int32 = 7

///|
/// Docs: <https://developer.android.com/reference/android/os/BatteryManager#BATTERY_HEALTH_DEAD>
pub const BatteryManager_BATTERY_HEALTH_DEAD : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/os/BatteryManager#BATTERY_HEALTH_GOOD>
pub const BatteryManager_BATTERY_HEALTH_GOOD : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/os/BatteryManager#BATTERY_HEALTH_OVERHEAT>
pub const BatteryManager_BATTERY_HEALTH_OVERHEAT : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/os/BatteryManager#BATTERY_HEALTH_OVER_VOLTAGE>
pub const BatteryManager_BATTERY_HEALTH_OVER_VOLTAGE : Int32 = 5

///|
/// Docs: <https://developer.android.com/reference/android/os/BatteryManager#BATTERY_HEALTH_UNKNOWN>
pub const BatteryManager_BATTERY_HEALTH_UNKNOWN : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/os/BatteryManager#BATTERY_HEALTH_UNSPECIFIED_FAILURE>
pub const BatteryManager_BATTERY_HEALTH_UNSPECIFIED_FAILURE : Int32 = 6

///|
/// Docs: <https://developer.android.com/reference/android/os/BatteryManager#BATTERY_PLUGGED_AC>
pub const BatteryManager_BATTERY_PLUGGED_AC : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/os/BatteryManager#BATTERY_PLUGGED_DOCK>
pub const BatteryManager_BATTERY_PLUGGED_DOCK : Int32 = 8

///|
/// Docs: <https://developer.android.com/reference/android/os/BatteryManager#BATTERY_PLUGGED_USB>
pub const BatteryManager_BATTERY_PLUGGED_USB : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/os/BatteryManager#BATTERY_PLUGGED_WIRELESS>
pub const BatteryManager_BATTERY_PLUGGED_WIRELESS : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/os/BatteryManager#BATTERY_PROPERTY_CAPACITY>
pub const BatteryManager_BATTERY_PROPERTY_CAPACITY : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/os/BatteryManager#BATTERY_PROPERTY_CHARGE_COUNTER>
pub const BatteryManager_BATTERY_PROPERTY_CHARGE_COUNTER : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/os/BatteryManager#BATTERY_PROPERTY_CURRENT_AVERAGE>
pub const BatteryManager_BATTERY_PROPERTY_CURRENT_AVERAGE : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/os/BatteryManager#BATTERY_PROPERTY_CURRENT_NOW>
pub const BatteryManager_BATTERY_PROPERTY_CURRENT_NOW : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/os/BatteryManager#BATTERY_PROPERTY_ENERGY_COUNTER>
pub const BatteryManager_BATTERY_PROPERTY_ENERGY_COUNTER : Int32 = 5

///|
/// Docs: <https://developer.android.com/reference/android/os/BatteryManager#BATTERY_PROPERTY_STATUS>
pub const BatteryManager_BATTERY_PROPERTY_STATUS : Int32 = 6

///|
/// Docs: <https://developer.android.com/reference/android/os/BatteryManager#BATTERY_STATUS_CHARGING>
pub const BatteryManager_BATTERY_STATUS_CHARGING : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/os/BatteryManager#BATTERY_STATUS_DISCHARGING>
pub const BatteryManager_BATTERY_STATUS_DISCHARGING : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/os/BatteryManager#BATTERY_STATUS_FULL>
pub const BatteryManager_BATTERY_STATUS_FULL : Int32 = 5

///|
/// Docs: <https://developer.android.com/reference/android/os/BatteryManager#BATTERY_STATUS_NOT_CHARGING>
pub const BatteryManager_BATTERY_STATUS_NOT_CHARGING : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/os/BatteryManager#BATTERY_STATUS_UNKNOWN>
pub const BatteryManager_BATTERY_STATUS_UNKNOWN : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/os/BatteryManager#EXTRA_BATTERY_LOW>
pub const BatteryManager_EXTRA_BATTERY_LOW : String = "battery_low"

///|
/// Docs: <https://developer.android.com/reference/android/os/BatteryManager#EXTRA_CHARGING_STATUS>
pub const BatteryManager_EXTRA_CHARGING_STATUS : String = "android.os.extra.CHARGING_STATUS"

///|
/// Docs: <https://developer.android.com/reference/android/os/BatteryManager#EXTRA_CYCLE_COUNT>
pub const BatteryManager_EXTRA_CYCLE_COUNT : String = "android.os.extra.CYCLE_COUNT"

///|
/// Docs: <https://developer.android.com/reference/android/os/BatteryManager#EXTRA_HEALTH>
pub const BatteryManager_EXTRA_HEALTH : String = "health"

///|
/// Docs: <https://developer.android.com/reference/android/os/BatteryManager#EXTRA_ICON_SMALL>
pub const BatteryManager_EXTRA_ICON_SMALL : String = "icon-small"

///|
/// Docs: <https://developer.android.com/reference/android/os/BatteryManager#EXTRA_LEVEL>
pub const BatteryManager_EXTRA_LEVEL : String = "level"

///|
/// Docs: <https://developer.android.com/reference/android/os/BatteryManager#EXTRA_PLUGGED>
pub const BatteryManager_EXTRA_PLUGGED : String = "plugged"

///|
/// Docs: <https://developer.android.com/reference/android/os/BatteryManager#EXTRA_PRESENT>
pub const BatteryManager_EXTRA_PRESENT : String = "present"

///|
/// Docs: <https://developer.android.com/reference/android/os/BatteryManager#EXTRA_SCALE>
pub const BatteryManager_EXTRA_SCALE : String = "scale"

///|
/// Docs: <https://developer.android.com/reference/android/os/BatteryManager#EXTRA_STATUS>
pub const BatteryManager_EXTRA_STATUS : String = "status"

///|
/// Docs: <https://developer.android.com/reference/android/os/BatteryManager#EXTRA_TECHNOLOGY>
pub const BatteryManager_EXTRA_TECHNOLOGY : String = "technology"

///|
/// Docs: <https://developer.android.com/reference/android/os/BatteryManager#EXTRA_TEMPERATURE>
pub const BatteryManager_EXTRA_TEMPERATURE : String = "temperature"

///|
/// Docs: <https://developer.android.com/reference/android/os/BatteryManager#EXTRA_VOLTAGE>
pub const BatteryManager_EXTRA_VOLTAGE : String = "voltage"

///|
let m_battery_manager__compute_charge_time_remaining : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/BatteryManager", b"computeChargeTimeRemaining", b"()J", false,
)

///|
/// Compute an approximation for how much time (in milliseconds) remains until the battery is fully charged.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/BatteryManager#computeChargeTimeRemaining()>
pub fn BatteryManager::compute_charge_time_remaining(
  self : BatteryManager,
) -> Int64 raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_battery_manager__compute_charge_time_remaining.invoke_i64_0(
    self.0,
  )
  value
}

///|
pub fn BatteryManager::compute_charge_time_remaining_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_battery_manager__get_int_property : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/BatteryManager", b"getIntProperty", b"(I)I", false,
)

///|
/// Return the value of a battery property of integer type.
/// Docs: <https://developer.android.com/reference/android/os/BatteryManager#getIntProperty(int)>
pub fn BatteryManager::get_int_property(
  self : BatteryManager,
  id : Int32,
) -> Int32 {
  let value = m_battery_manager__get_int_property.invoke_i32_i32(self.0, id)
  value
}

///|
let m_battery_manager__get_long_property : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/BatteryManager", b"getLongProperty", b"(I)J", false,
)

///|
/// Return the value of a battery property of long type If the platform does not provide the property queried, this value will be Long.MIN_VALUE.
/// Docs: <https://developer.android.com/reference/android/os/BatteryManager#getLongProperty(int)>
pub fn BatteryManager::get_long_property(
  self : BatteryManager,
  id : Int32,
) -> Int64 {
  let value = m_battery_manager__get_long_property.invoke_i64_i32(self.0, id)
  value
}

///|
let m_battery_manager__get_string_property : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/BatteryManager", b"getStringProperty", b"(I)Ljava/lang/String;", false,
)

///|
/// Return the value of a battery property of String type.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/BatteryManager#getStringProperty(int)>
pub fn BatteryManager::get_string_property(
  self : BatteryManager,
  id : Int32,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_battery_manager__get_string_property.invoke_string_i32(
    self.0,
    id,
  )
  value
}

///|
pub fn BatteryManager::get_string_property_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_battery_manager__is_charging : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/BatteryManager", b"isCharging", b"()Z", false,
)

///|
/// Return true if the battery is currently considered to be charging.
/// Docs: <https://developer.android.com/reference/android/os/BatteryManager#isCharging()>
pub fn BatteryManager::is_charging(self : BatteryManager) -> Bool {
  let value = m_battery_manager__is_charging.invoke_bool_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] BatteryManager::cast(
  obj : T,
) -> BatteryManager? {
  @JniRuntime.cast(obj.as_jobject())
}
