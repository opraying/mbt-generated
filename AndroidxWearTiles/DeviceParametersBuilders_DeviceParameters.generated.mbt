///|
/// Parameters describing the device requesting a tile update.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/DeviceParametersBuilders.DeviceParameters>
/// java: androidx.wear.tiles.DeviceParametersBuilders$DeviceParameters
pub struct DeviceParametersBuilders_DeviceParameters(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DeviceParametersBuilders_DeviceParameters with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DeviceParametersBuilders_DeviceParameters with fn from_jobject(
  obj,
) {
  DeviceParametersBuilders_DeviceParameters(obj)
}

///|
pub impl @JniRuntime.JavaObject for DeviceParametersBuilders_DeviceParameters with fn static_class_name() {
  Some(b"androidx/wear/tiles/DeviceParametersBuilders$DeviceParameters")
}

///|
pub impl Eq for DeviceParametersBuilders_DeviceParameters with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for DeviceParametersBuilders_DeviceParameters with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DeviceParametersBuilders_DeviceParameters with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DeviceParametersBuilders_DeviceParameters with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DeviceParametersBuilders_DeviceParameters with Eq::{equal, not_equal}

///|
pub extend DeviceParametersBuilders_DeviceParameters with Hash::{
  hash_combine,
  hash,
}

///|
pub extend DeviceParametersBuilders_DeviceParameters with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for DeviceParametersBuilders_DeviceParameters with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "DeviceParametersBuilders_DeviceParameters",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DeviceParametersBuilders_DeviceParameters with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsDeviceParametersBuilders_DeviceParameters {
  fn as_device_parameters_builders_device_parameters(Self) -> DeviceParametersBuilders_DeviceParameters
}

///|
pub impl IsDeviceParametersBuilders_DeviceParameters for DeviceParametersBuilders_DeviceParameters with fn as_device_parameters_builders_device_parameters(
  self,
) {
  self
}

///|
pub extend DeviceParametersBuilders_DeviceParameters with IsDeviceParametersBuilders_DeviceParameters::{
  as_device_parameters_builders_device_parameters,
}

///|
pub impl @JavaLang.IsObject for DeviceParametersBuilders_DeviceParameters with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DeviceParametersBuilders_DeviceParameters with @JavaLang.IsObject::{
  as_object,
}

///|
let m_device_parameters_builders_device_parameters__device_platform : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/DeviceParametersBuilders$DeviceParameters", b"getDevicePlatform",
  b"()I", false,
)

///|
/// Gets the platform of the device.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/DeviceParametersBuilders.DeviceParameters#getDevicePlatform()>
pub fn DeviceParametersBuilders_DeviceParameters::device_platform(
  self : DeviceParametersBuilders_DeviceParameters,
) -> Int32 {
  let value = m_device_parameters_builders_device_parameters__device_platform.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_device_parameters_builders_device_parameters__screen_density : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/DeviceParametersBuilders$DeviceParameters", b"getScreenDensity",
  b"()F", false,
)

///|
/// Gets density of the display.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/DeviceParametersBuilders.DeviceParameters#getScreenDensity()>
pub fn DeviceParametersBuilders_DeviceParameters::screen_density(
  self : DeviceParametersBuilders_DeviceParameters,
) -> Float {
  let value = m_device_parameters_builders_device_parameters__screen_density.invoke_f32_0(
    self.0,
  )
  value
}

///|
let m_device_parameters_builders_device_parameters__screen_height_dp : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/DeviceParametersBuilders$DeviceParameters", b"getScreenHeightDp",
  b"()I", false,
)

///|
/// Gets height of the device's screen in DP.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/DeviceParametersBuilders.DeviceParameters#getScreenHeightDp()>
pub fn DeviceParametersBuilders_DeviceParameters::screen_height_dp(
  self : DeviceParametersBuilders_DeviceParameters,
) -> Int32 {
  let value = m_device_parameters_builders_device_parameters__screen_height_dp.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_device_parameters_builders_device_parameters__screen_shape : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/DeviceParametersBuilders$DeviceParameters", b"getScreenShape",
  b"()I", false,
)

///|
/// Gets the shape of the device's screen.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/DeviceParametersBuilders.DeviceParameters#getScreenShape()>
pub fn DeviceParametersBuilders_DeviceParameters::screen_shape(
  self : DeviceParametersBuilders_DeviceParameters,
) -> Int32 {
  let value = m_device_parameters_builders_device_parameters__screen_shape.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_device_parameters_builders_device_parameters__screen_width_dp : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/DeviceParametersBuilders$DeviceParameters", b"getScreenWidthDp",
  b"()I", false,
)

///|
/// Gets width of the device's screen in DP.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/DeviceParametersBuilders.DeviceParameters#getScreenWidthDp()>
pub fn DeviceParametersBuilders_DeviceParameters::screen_width_dp(
  self : DeviceParametersBuilders_DeviceParameters,
) -> Int32 {
  let value = m_device_parameters_builders_device_parameters__screen_width_dp.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] DeviceParametersBuilders_DeviceParameters::cast(
  obj : T,
) -> DeviceParametersBuilders_DeviceParameters? {
  @JniRuntime.cast(obj.as_jobject())
}
