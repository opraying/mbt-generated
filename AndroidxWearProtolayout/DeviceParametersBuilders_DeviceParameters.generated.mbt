///|
/// Parameters describing the device requesting a layout update.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/DeviceParametersBuilders.DeviceParameters>
/// java: androidx.wear.protolayout.DeviceParametersBuilders$DeviceParameters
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
  Some(b"androidx/wear/protolayout/DeviceParametersBuilders$DeviceParameters")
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
let m_device_parameters_builders_device_parameters__capabilities : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/DeviceParametersBuilders$DeviceParameters", b"getCapabilities",
  b"()Landroidx/wear/protolayout/DeviceParametersBuilders$Capabilities;", false,
)

///|
/// Gets renderer supported `Capabilities`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/DeviceParametersBuilders.DeviceParameters#getCapabilities()>
pub fn DeviceParametersBuilders_DeviceParameters::capabilities(
  self : DeviceParametersBuilders_DeviceParameters,
) -> DeviceParametersBuilders_Capabilities? {
  let value = m_device_parameters_builders_device_parameters__capabilities.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(DeviceParametersBuilders_Capabilities::from_jobject(obj))
  }
}

///|
let m_device_parameters_builders_device_parameters__device_platform : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/DeviceParametersBuilders$DeviceParameters", b"getDevicePlatform",
  b"()I", false,
)

///|
/// Gets the platform of the device.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/DeviceParametersBuilders.DeviceParameters#getDevicePlatform()>
pub fn DeviceParametersBuilders_DeviceParameters::device_platform(
  self : DeviceParametersBuilders_DeviceParameters,
) -> Int32 {
  let value = m_device_parameters_builders_device_parameters__device_platform.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_device_parameters_builders_device_parameters__font_scale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/DeviceParametersBuilders$DeviceParameters", b"getFontScale",
  b"()F", false,
)

///|
/// Gets current user preference for the scaling factor for fonts displayed on the display.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/DeviceParametersBuilders.DeviceParameters#getFontScale()>
pub fn DeviceParametersBuilders_DeviceParameters::font_scale(
  self : DeviceParametersBuilders_DeviceParameters,
) -> Float {
  let value = m_device_parameters_builders_device_parameters__font_scale.invoke_f32_0(
    self.0,
  )
  value
}

///|
let m_device_parameters_builders_device_parameters__from_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/DeviceParametersBuilders$DeviceParameters", b"fromProto",
  b"(Landroidx/wear/protolayout/proto/DeviceParametersProto$DeviceParameters;)Landroidx/wear/protolayout/DeviceParametersBuilders$DeviceParameters;",
  true,
)

///|
/// Creates a new wrapper instance from the proto.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/DeviceParametersBuilders.DeviceParameters#fromProto(androidx.wear.protolayout.proto.DeviceParametersProto.DeviceParameters)>
pub fn[
  T : @AndroidxWearProtolayoutProto.IsDeviceParametersProto_DeviceParameters,
] DeviceParametersBuilders_DeviceParameters::from_proto(
  proto : T,
) -> DeviceParametersBuilders_DeviceParameters {
  let value = m_device_parameters_builders_device_parameters__from_proto.invoke_static_obj_obj(
    proto.as_device_parameters_proto_device_parameters().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      DeviceParametersBuilders_DeviceParameters::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => DeviceParametersBuilders_DeviceParameters::from_jobject(obj)
  }
}

///|
let m_device_parameters_builders_device_parameters__renderer_schema_version : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/DeviceParametersBuilders$DeviceParameters", b"getRendererSchemaVersion",
  b"()Landroidx/wear/protolayout/expression/VersionBuilders$VersionInfo;", false,
)

///|
/// Gets the maximum schema version supported by the current renderer.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/DeviceParametersBuilders.DeviceParameters#getRendererSchemaVersion()>
pub fn DeviceParametersBuilders_DeviceParameters::renderer_schema_version(
  self : DeviceParametersBuilders_DeviceParameters,
) -> @AndroidxWearProtolayoutExpression.VersionBuilders_VersionInfo {
  let value = m_device_parameters_builders_device_parameters__renderer_schema_version.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxWearProtolayoutExpression.VersionBuilders_VersionInfo::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @AndroidxWearProtolayoutExpression.VersionBuilders_VersionInfo::from_jobject(
        obj,
      )
  }
}

///|
let m_device_parameters_builders_device_parameters__screen_density : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/DeviceParametersBuilders$DeviceParameters", b"getScreenDensity",
  b"()F", false,
)

///|
/// Gets density of the display.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/DeviceParametersBuilders.DeviceParameters#getScreenDensity()>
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
  b"androidx/wear/protolayout/DeviceParametersBuilders$DeviceParameters", b"getScreenHeightDp",
  b"()I", false,
)

///|
/// Gets height of the device's screen in DP.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/DeviceParametersBuilders.DeviceParameters#getScreenHeightDp()>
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
  b"androidx/wear/protolayout/DeviceParametersBuilders$DeviceParameters", b"getScreenShape",
  b"()I", false,
)

///|
/// Gets the shape of the device's screen.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/DeviceParametersBuilders.DeviceParameters#getScreenShape()>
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
  b"androidx/wear/protolayout/DeviceParametersBuilders$DeviceParameters", b"getScreenWidthDp",
  b"()I", false,
)

///|
/// Gets width of the device's screen in DP.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/DeviceParametersBuilders.DeviceParameters#getScreenWidthDp()>
pub fn DeviceParametersBuilders_DeviceParameters::screen_width_dp(
  self : DeviceParametersBuilders_DeviceParameters,
) -> Int32 {
  let value = m_device_parameters_builders_device_parameters__screen_width_dp.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_device_parameters_builders_device_parameters__to_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/DeviceParametersBuilders$DeviceParameters", b"toProto",
  b"()Landroidx/wear/protolayout/proto/DeviceParametersProto$DeviceParameters;",
  false,
)

///|
/// Returns the internal proto instance.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/DeviceParametersBuilders.DeviceParameters#toProto()>
pub fn DeviceParametersBuilders_DeviceParameters::to_proto(
  self : DeviceParametersBuilders_DeviceParameters,
) -> @AndroidxWearProtolayoutProto.DeviceParametersProto_DeviceParameters {
  let value = m_device_parameters_builders_device_parameters__to_proto.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxWearProtolayoutProto.DeviceParametersProto_DeviceParameters::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @AndroidxWearProtolayoutProto.DeviceParametersProto_DeviceParameters::from_jobject(
        obj,
      )
  }
}

///|
let m_device_parameters_builders_device_parameters__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/DeviceParametersBuilders$DeviceParameters", b"toString",
  b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/DeviceParametersBuilders.DeviceParameters#toString()>
pub fn DeviceParametersBuilders_DeviceParameters::to_string_(
  self : DeviceParametersBuilders_DeviceParameters,
) -> String {
  let value = m_device_parameters_builders_device_parameters__to_string_.invoke_string_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] DeviceParametersBuilders_DeviceParameters::cast(
  obj : T,
) -> DeviceParametersBuilders_DeviceParameters? {
  @JniRuntime.cast(obj.as_jobject())
}
