///|
/// Since: Android 32 (API 32) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/DeviceStateSensorOrientationMap>
/// java: android.hardware.camera2.params.DeviceStateSensorOrientationMap
pub struct DeviceStateSensorOrientationMap(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DeviceStateSensorOrientationMap with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DeviceStateSensorOrientationMap with fn from_jobject(
  obj,
) {
  DeviceStateSensorOrientationMap(obj)
}

///|
pub impl @JniRuntime.JavaObject for DeviceStateSensorOrientationMap with fn static_class_name() {
  Some(b"android/hardware/camera2/params/DeviceStateSensorOrientationMap")
}

///|
pub impl Eq for DeviceStateSensorOrientationMap with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DeviceStateSensorOrientationMap with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DeviceStateSensorOrientationMap with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DeviceStateSensorOrientationMap with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DeviceStateSensorOrientationMap with Eq::{equal, not_equal}

///|
pub extend DeviceStateSensorOrientationMap with Hash::{hash_combine, hash}

///|
pub extend DeviceStateSensorOrientationMap with Show::{output, to_string}

///|
pub impl @debug.Debug for DeviceStateSensorOrientationMap with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DeviceStateSensorOrientationMap",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DeviceStateSensorOrientationMap with @debug.Debug::{to_repr}

///|
pub(open) trait IsDeviceStateSensorOrientationMap {
  fn as_device_state_sensor_orientation_map(Self) -> DeviceStateSensorOrientationMap
}

///|
pub impl IsDeviceStateSensorOrientationMap for DeviceStateSensorOrientationMap with fn as_device_state_sensor_orientation_map(
  self,
) {
  self
}

///|
pub extend DeviceStateSensorOrientationMap with IsDeviceStateSensorOrientationMap::{
  as_device_state_sensor_orientation_map,
}

///|
pub impl @JavaLang.IsObject for DeviceStateSensorOrientationMap with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DeviceStateSensorOrientationMap with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/DeviceStateSensorOrientationMap#FOLDED>
pub const DeviceStateSensorOrientationMap_FOLDED : Int64 = 4L

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/DeviceStateSensorOrientationMap#NORMAL>
pub const DeviceStateSensorOrientationMap_NORMAL : Int64 = 0L

///|
let m_device_state_sensor_orientation_map__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/DeviceStateSensorOrientationMap", b"equals",
  b"(Ljava/lang/Object;)Z", false,
)

///|
/// Since: Android 32 (API 32) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/DeviceStateSensorOrientationMap#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] DeviceStateSensorOrientationMap::equals(
  self : DeviceStateSensorOrientationMap,
  obj : T,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(32)
  let value = m_device_state_sensor_orientation_map__equals.invoke_bool_obj(
    self.0,
    obj.as_object().as_jobject(),
  )
  value
}

///|
pub fn DeviceStateSensorOrientationMap::equals_available() -> Bool {
  @JniRuntime.api_available(32)
}

///|
let m_device_state_sensor_orientation_map__get_sensor_orientation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/DeviceStateSensorOrientationMap", b"getSensorOrientation",
  b"(J)I", false,
)

///|
/// Since: Android 32 (API 32) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/DeviceStateSensorOrientationMap#getSensorOrientation(long)>
pub fn DeviceStateSensorOrientationMap::get_sensor_orientation(
  self : DeviceStateSensorOrientationMap,
  device_state : Int64,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(32)
  let args = m_device_state_sensor_orientation_map__get_sensor_orientation.borrow_args(
    1,
  )
  args.set_i64(0, device_state)
  let value = m_device_state_sensor_orientation_map__get_sensor_orientation.invoke_i32(
    self.0,
    args,
  )
  m_device_state_sensor_orientation_map__get_sensor_orientation.release_args()
  value
}

///|
pub fn DeviceStateSensorOrientationMap::get_sensor_orientation_available() -> Bool {
  @JniRuntime.api_available(32)
}

///|
let m_device_state_sensor_orientation_map__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/DeviceStateSensorOrientationMap", b"hashCode",
  b"()I", false,
)

///|
/// Since: Android 32 (API 32) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/DeviceStateSensorOrientationMap#hashCode()>
pub fn DeviceStateSensorOrientationMap::hash_code(
  self : DeviceStateSensorOrientationMap,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(32)
  let value = m_device_state_sensor_orientation_map__hash_code.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn DeviceStateSensorOrientationMap::hash_code_available() -> Bool {
  @JniRuntime.api_available(32)
}

///|
pub fn[T : @JniRuntime.JavaObject] DeviceStateSensorOrientationMap::cast(
  obj : T,
) -> DeviceStateSensorOrientationMap? {
  @JniRuntime.cast(obj.as_jobject())
}
