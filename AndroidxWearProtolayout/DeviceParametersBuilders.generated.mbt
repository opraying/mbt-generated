///|
/// Builders for request messages used to fetch layouts and resources.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/DeviceParametersBuilders>
/// java: androidx.wear.protolayout.DeviceParametersBuilders
pub struct DeviceParametersBuilders(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DeviceParametersBuilders with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DeviceParametersBuilders with fn from_jobject(
  obj,
) {
  DeviceParametersBuilders(obj)
}

///|
pub impl @JniRuntime.JavaObject for DeviceParametersBuilders with fn static_class_name() {
  Some(b"androidx/wear/protolayout/DeviceParametersBuilders")
}

///|
pub impl Eq for DeviceParametersBuilders with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DeviceParametersBuilders with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DeviceParametersBuilders with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DeviceParametersBuilders with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DeviceParametersBuilders with Eq::{equal, not_equal}

///|
pub extend DeviceParametersBuilders with Hash::{hash_combine, hash}

///|
pub extend DeviceParametersBuilders with Show::{output, to_string}

///|
pub impl @debug.Debug for DeviceParametersBuilders with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DeviceParametersBuilders",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DeviceParametersBuilders with @debug.Debug::{to_repr}

///|
pub(open) trait IsDeviceParametersBuilders {
  fn as_device_parameters_builders(Self) -> DeviceParametersBuilders
}

///|
pub impl IsDeviceParametersBuilders for DeviceParametersBuilders with fn as_device_parameters_builders(
  self,
) {
  self
}

///|
pub extend DeviceParametersBuilders with IsDeviceParametersBuilders::{
  as_device_parameters_builders,
}

///|
pub impl @JavaLang.IsObject for DeviceParametersBuilders with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DeviceParametersBuilders with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/DeviceParametersBuilders#DEVICE_PLATFORM_UNDEFINED>
pub const DeviceParametersBuilders_DEVICE_PLATFORM_UNDEFINED : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/DeviceParametersBuilders#DEVICE_PLATFORM_WEAR_OS>
pub const DeviceParametersBuilders_DEVICE_PLATFORM_WEAR_OS : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/DeviceParametersBuilders#SCREEN_SHAPE_RECT>
pub const DeviceParametersBuilders_SCREEN_SHAPE_RECT : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/DeviceParametersBuilders#SCREEN_SHAPE_ROUND>
pub const DeviceParametersBuilders_SCREEN_SHAPE_ROUND : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/DeviceParametersBuilders#SCREEN_SHAPE_UNDEFINED>
pub const DeviceParametersBuilders_SCREEN_SHAPE_UNDEFINED : Int32 = 0

///|
pub fn[T : @JniRuntime.JavaObject] DeviceParametersBuilders::cast(
  obj : T,
) -> DeviceParametersBuilders? {
  @JniRuntime.cast(obj.as_jobject())
}
