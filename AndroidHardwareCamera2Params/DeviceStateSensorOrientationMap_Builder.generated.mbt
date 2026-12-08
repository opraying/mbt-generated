///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/DeviceStateSensorOrientationMap.Builder>
/// java: android.hardware.camera2.params.DeviceStateSensorOrientationMap$Builder
pub struct DeviceStateSensorOrientationMap_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DeviceStateSensorOrientationMap_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DeviceStateSensorOrientationMap_Builder with fn from_jobject(
  obj,
) {
  DeviceStateSensorOrientationMap_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for DeviceStateSensorOrientationMap_Builder with fn static_class_name() {
  Some(
    b"android/hardware/camera2/params/DeviceStateSensorOrientationMap$Builder",
  )
}

///|
pub impl Eq for DeviceStateSensorOrientationMap_Builder with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for DeviceStateSensorOrientationMap_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DeviceStateSensorOrientationMap_Builder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DeviceStateSensorOrientationMap_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DeviceStateSensorOrientationMap_Builder with Eq::{equal, not_equal}

///|
pub extend DeviceStateSensorOrientationMap_Builder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend DeviceStateSensorOrientationMap_Builder with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for DeviceStateSensorOrientationMap_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "DeviceStateSensorOrientationMap_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DeviceStateSensorOrientationMap_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsDeviceStateSensorOrientationMap_Builder {
  fn as_device_state_sensor_orientation_map_builder(Self) -> DeviceStateSensorOrientationMap_Builder
}

///|
pub impl IsDeviceStateSensorOrientationMap_Builder for DeviceStateSensorOrientationMap_Builder with fn as_device_state_sensor_orientation_map_builder(
  self,
) {
  self
}

///|
pub extend DeviceStateSensorOrientationMap_Builder with IsDeviceStateSensorOrientationMap_Builder::{
  as_device_state_sensor_orientation_map_builder,
}

///|
pub impl @JavaLang.IsObject for DeviceStateSensorOrientationMap_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DeviceStateSensorOrientationMap_Builder with @JavaLang.IsObject::{
  as_object,
}

///|
let m_device_state_sensor_orientation_map_builder__add_orientation_for_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/DeviceStateSensorOrientationMap$Builder", b"addOrientationForState",
  b"(JJ)Landroid/hardware/camera2/params/DeviceStateSensorOrientationMap$Builder;",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/DeviceStateSensorOrientationMap.Builder#addOrientationForState(long,%20long)>
pub fn DeviceStateSensorOrientationMap_Builder::add_orientation_for_state(
  self : DeviceStateSensorOrientationMap_Builder,
  device_state : Int64,
  angle : Int64,
) -> DeviceStateSensorOrientationMap_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_device_state_sensor_orientation_map_builder__add_orientation_for_state.borrow_args(
    2,
  )
  args.set_i64(0, device_state)
  args.set_i64(1, angle)
  let value = m_device_state_sensor_orientation_map_builder__add_orientation_for_state.invoke_obj(
    self.0,
    args,
  )
  m_device_state_sensor_orientation_map_builder__add_orientation_for_state.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      DeviceStateSensorOrientationMap_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => DeviceStateSensorOrientationMap_Builder::from_jobject(obj)
  }
}

///|
pub fn DeviceStateSensorOrientationMap_Builder::add_orientation_for_state_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_device_state_sensor_orientation_map_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/DeviceStateSensorOrientationMap$Builder", b"build",
  b"()Landroid/hardware/camera2/params/DeviceStateSensorOrientationMap;", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/DeviceStateSensorOrientationMap.Builder#build()>
pub fn DeviceStateSensorOrientationMap_Builder::build(
  self : DeviceStateSensorOrientationMap_Builder,
) -> DeviceStateSensorOrientationMap raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_device_state_sensor_orientation_map_builder__build.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      DeviceStateSensorOrientationMap::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DeviceStateSensorOrientationMap::from_jobject(obj)
  }
}

///|
pub fn DeviceStateSensorOrientationMap_Builder::build_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_device_state_sensor_orientation_map_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/DeviceStateSensorOrientationMap$Builder", b"<init>",
  b"()V", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/DeviceStateSensorOrientationMap.Builder#Builder()>
pub fn DeviceStateSensorOrientationMap_Builder::new() -> DeviceStateSensorOrientationMap_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let made = m_device_state_sensor_orientation_map_builder__new.invoke_new_0()
  match made {
    Some(obj) => DeviceStateSensorOrientationMap_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      DeviceStateSensorOrientationMap_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
pub fn DeviceStateSensorOrientationMap_Builder::new_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
pub fn[T : @JniRuntime.JavaObject] DeviceStateSensorOrientationMap_Builder::cast(
  obj : T,
) -> DeviceStateSensorOrientationMap_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
