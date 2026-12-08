///|
/// The HardwarePropertiesManager class provides a mechanism of accessing hardware state of a device: CPU, GPU and battery temperatures, CPU usage per core, fan speed, etc.
/// Docs: <https://developer.android.com/reference/android/os/HardwarePropertiesManager>
/// java: android.os.HardwarePropertiesManager
pub struct HardwarePropertiesManager(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for HardwarePropertiesManager with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for HardwarePropertiesManager with fn from_jobject(
  obj,
) {
  HardwarePropertiesManager(obj)
}

///|
pub impl @JniRuntime.JavaObject for HardwarePropertiesManager with fn static_class_name() {
  Some(b"android/os/HardwarePropertiesManager")
}

///|
pub impl Eq for HardwarePropertiesManager with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for HardwarePropertiesManager with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for HardwarePropertiesManager with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend HardwarePropertiesManager with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend HardwarePropertiesManager with Eq::{equal, not_equal}

///|
pub extend HardwarePropertiesManager with Hash::{hash_combine, hash}

///|
pub extend HardwarePropertiesManager with Show::{output, to_string}

///|
pub impl @debug.Debug for HardwarePropertiesManager with fn to_repr(self) {
  @debug.Repr::opaque_(
    "HardwarePropertiesManager",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend HardwarePropertiesManager with @debug.Debug::{to_repr}

///|
pub(open) trait IsHardwarePropertiesManager {
  fn as_hardware_properties_manager(Self) -> HardwarePropertiesManager
}

///|
pub impl IsHardwarePropertiesManager for HardwarePropertiesManager with fn as_hardware_properties_manager(
  self,
) {
  self
}

///|
pub extend HardwarePropertiesManager with IsHardwarePropertiesManager::{
  as_hardware_properties_manager,
}

///|
pub impl @JavaLang.IsObject for HardwarePropertiesManager with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend HardwarePropertiesManager with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/os/HardwarePropertiesManager#DEVICE_TEMPERATURE_BATTERY>
pub const HardwarePropertiesManager_DEVICE_TEMPERATURE_BATTERY : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/os/HardwarePropertiesManager#DEVICE_TEMPERATURE_CPU>
pub const HardwarePropertiesManager_DEVICE_TEMPERATURE_CPU : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/os/HardwarePropertiesManager#DEVICE_TEMPERATURE_GPU>
pub const HardwarePropertiesManager_DEVICE_TEMPERATURE_GPU : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/os/HardwarePropertiesManager#DEVICE_TEMPERATURE_SKIN>
pub const HardwarePropertiesManager_DEVICE_TEMPERATURE_SKIN : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/os/HardwarePropertiesManager#TEMPERATURE_CURRENT>
pub const HardwarePropertiesManager_TEMPERATURE_CURRENT : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/os/HardwarePropertiesManager#TEMPERATURE_SHUTDOWN>
pub const HardwarePropertiesManager_TEMPERATURE_SHUTDOWN : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/os/HardwarePropertiesManager#TEMPERATURE_THROTTLING>
pub const HardwarePropertiesManager_TEMPERATURE_THROTTLING : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/os/HardwarePropertiesManager#TEMPERATURE_THROTTLING_BELOW_VR_MIN>
pub const HardwarePropertiesManager_TEMPERATURE_THROTTLING_BELOW_VR_MIN : Int32 = 3

///|
let f_hardware_properties_manager__undefined_temperature : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/os/HardwarePropertiesManager", b"UNDEFINED_TEMPERATURE", b"F", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/os/HardwarePropertiesManager#UNDEFINED_TEMPERATURE>
pub fn HardwarePropertiesManager::get_undefined_temperature() -> Float {
  f_hardware_properties_manager__undefined_temperature.get_static_f32()
}

///|
let m_hardware_properties_manager__cpu_usages : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/HardwarePropertiesManager", b"getCpuUsages", b"()[Landroid/os/CpuUsageInfo;",
  false,
)

///|
/// Return an array of CPU usage info for each core.
/// Docs: <https://developer.android.com/reference/android/os/HardwarePropertiesManager#getCpuUsages()>
pub fn HardwarePropertiesManager::cpu_usages(
  self : HardwarePropertiesManager,
) -> @JniRuntime.JObjectArray[CpuUsageInfo] {
  let value = m_hardware_properties_manager__cpu_usages.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JObjectArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JObjectArray::from_jobject(obj)
  }
}

///|
let m_hardware_properties_manager__fan_speeds : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/HardwarePropertiesManager", b"getFanSpeeds", b"()[F", false,
)

///|
/// Return an array of fan speeds in RPM.
/// Docs: <https://developer.android.com/reference/android/os/HardwarePropertiesManager#getFanSpeeds()>
pub fn HardwarePropertiesManager::fan_speeds(
  self : HardwarePropertiesManager,
) -> @JniRuntime.JFloatArray {
  let value = m_hardware_properties_manager__fan_speeds.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JFloatArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JFloatArray::from_jobject(obj)
  }
}

///|
let m_hardware_properties_manager__get_device_temperatures : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/HardwarePropertiesManager", b"getDeviceTemperatures", b"(II)[F", false,
)

///|
/// Return an array of device temperatures in Celsius.
/// Docs: <https://developer.android.com/reference/android/os/HardwarePropertiesManager#getDeviceTemperatures(int,%20int)>
pub fn HardwarePropertiesManager::get_device_temperatures(
  self : HardwarePropertiesManager,
  type_ : Int32,
  source : Int32,
) -> @JniRuntime.JFloatArray {
  let value = m_hardware_properties_manager__get_device_temperatures.invoke_obj_i32_i32(
    self.0,
    type_,
    source,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JFloatArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JFloatArray::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] HardwarePropertiesManager::cast(
  obj : T,
) -> HardwarePropertiesManager? {
  @JniRuntime.cast(obj.as_jobject())
}
